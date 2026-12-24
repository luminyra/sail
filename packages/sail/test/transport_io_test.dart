@TestOn('vm')
library;

import 'package:sail/sail.dart';
import 'package:test/test.dart';

import 'support/fake_gateway.dart';
import 'support/fake_lark.dart';
import 'support/fake_pier.dart';

void main() {
  late FakeLark lark;
  late FakePier pier;

  setUp(() {
    lark = FakeLark();
    pier = FakePier(lark)..tokens['tok'] = 'ada';
  });

  Future<void> roundTrip(Uri uri) async {
    final conn = PierConnection(
      uri: uri,
      token: () async => AccessToken('tok', DateTime.now().add(const Duration(minutes: 15))),
    );
    await conn.open();
    final c = lark.createDirect('ada', 'bob');
    final push = conn.pushes.first;
    final res = SendMessageResponse.fromBuffer(
      await conn.request(
        0x00010001,
        SendMessageRequest(conversationId: c, clientMsgId: 'x', text: '你好' * 3000).writeToBuffer(),
      ),
    );
    expect(res.message.seq.toInt(), 1);
    lark.post(c, 'bob', 'back', push: true);
    expect(MessagePush.fromBuffer((await push).payload).message.text, 'back');
    await conn.close();
  }

  test('over TCP', () async {
    final server = await pier.listenTcp();
    await roundTrip(Uri.parse('tcp://127.0.0.1:${server.port}'));
    await server.close();
  });

  test('over WebSocket', () async {
    final server = await pier.listenWs();
    await roundTrip(Uri.parse('ws://127.0.0.1:${server.port}/'));
    await server.close(force: true);
  });

  test('a refused handshake has its status', () async {
    final server = await fakeGateway(pier);
    final old = Uri.parse('ws://127.0.0.1:${server.port}/pier?client_version=1.0.0');
    await expectLater(
      connectTransport(old),
      throwsA(isA<HandshakeRefused>().having((e) => e.status, 'status', 426)),
    );
    await server.close(force: true);
  });

  test('through a gateway that knows versions', () async {
    final server = await fakeGateway(pier);
    PierConnection at(String version, Upgrades upgrades) => PierConnection(
      uri: Uri.parse('ws://127.0.0.1:${server.port}/pier'),
      token: () async => AccessToken('tok', DateTime.now().add(const Duration(minutes: 15))),
      client: ClientInfo(platform: 'macos', version: version),
      upgrades: upgrades,
    );
    final upgrades = Upgrades();
    final old = at('1.9.0', upgrades);
    await expectLater(old.open(), throwsA(isA<UpgradeRequiredException>()));
    expect((old.state as Outdated).upgrade.minimumVersion, '2.0.0');
    final notice = upgrades.notices.first;
    final aging = at('2.1.0', upgrades);
    await aging.open();
    expect(await notice, isA<UpgradeRecommended>());
    await aging.close();
    await server.close(force: true);
  });

  test('unknown schemes are refused', () {
    expect(() => connectTransport(Uri.parse('http://x')), throwsArgumentError);
  });

  test('Sail ties it together', () async {
    final server = await pier.listenTcp();
    final c = lark.createDirect('ada', 'bob');
    lark.post(c, 'bob', 'earlier');
    // ward that signs ada in with a token pier knows.
    final sail = Sail(
      SailConfig(
        ward: Uri.parse('https://ward.test'),
        appId: 'app-1',
        pier: Uri.parse('tcp://127.0.0.1:${server.port}'),
        lark: Uri.parse('https://lark.test'),
        device: const Device(deviceId: 'd1', platform: 'macos'),
      ),
      httpClient: lark.httpClient(pier.tokens),
    );
    await sail.session.start(
      Tokens(
        accessToken: _jwt,
        accessTokenExpires: DateTime.now().add(const Duration(minutes: 15)),
        refreshToken: 'rt',
      ),
    );
    pier.tokens[_jwt] = 'ada';
    expect(sail.userId, 'ada');
    await sail.start();
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect((await sail.store.messages(c)).single.text, 'earlier');
    await sail.sync.sendText(c, 'now');
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect([for (final m in await sail.store.messages(c)) m.text], ['earlier', 'now']);
    await sail.connection.close();
    await server.close();
  });
}

// {"alg":"none"}.{"sub":"ada"}.
const _jwt = 'eyJhbGciOiJub25lIn0.eyJzdWIiOiJhZGEifQ.x';
