@TestOn('browser')
library;

import 'package:sail/sail.dart';
import 'package:test/test.dart';

void main() {
  test('64-bit fields survive JavaScript numbers', () {
    final w = Welcome(
      idleTimeout: const Duration(seconds: 90),
      serverTime: DateTime.fromMillisecondsSinceEpoch(1765700000123, isUtc: true),
      session: '会话',
    );
    final back = Welcome.parse(w.encode());
    expect(back.serverTime.millisecondsSinceEpoch, 1765700000123);
    expect(back.session, '会话');
    final e = DateTime.fromMillisecondsSinceEpoch(1765700900000, isUtc: true);
    expect(parseExpiry(encodeExpiry(e)), e);
    final f = Frame(FrameKind.response, flags: flagError, command: 0xffffffff, id: 0xfffffffe);
    final g = Frame.parse(f.encode());
    expect(g.command, 0xffffffff);
    expect(g.id, 0xfffffffe);
  });

  test('the browser transport talks to pier', () async {
    final channel = spawnHybridUri('support/hybrid_pier.dart');
    final info = (await channel.stream.first)! as Map<Object?, Object?>;
    final conv = Int64.parseInt(info['conv']! as String);
    final conn = PierConnection(
      uri: Uri.parse('ws://127.0.0.1:${info['port']}/'),
      token: () async => AccessToken('tok', DateTime.now().add(const Duration(minutes: 15))),
    );
    await conn.open();
    final res = SendMessageResponse.fromBuffer(
      await conn.request(
        0x00010001,
        SendMessageRequest(
          conversationId: conv,
          clientMsgId: 'w',
          text: 'from the browser',
        ).writeToBuffer(),
      ),
    );
    expect(res.message.seq, Int64.ONE);
    final push = conn.pushes.first;
    channel.sink.add('push');
    expect(MessagePush.fromBuffer((await push).payload).message.text, 'from the VM');
    await conn.close();
  });

  test('a browser session refreshes and resumes with ward\'s cookie', () async {
    final channel = spawnHybridUri('support/hybrid_ward.dart');
    final port = (await channel.stream.first)! as int;
    WardClient ward() => WardClient(baseUrl: Uri.parse('http://localhost:$port'), appId: 'app-1');
    final s = Session(ward());
    await s.login('ada', 'pw');
    expect(s.tokens!.refreshToken, isEmpty);
    final first = s.tokens!.accessToken;
    final next = await s.refresh();
    expect(next.accessToken, isNot(first));

    // A new page: no saved tokens, but the cookie is still there.
    final reloaded = Session(ward());
    expect(await reloaded.resume(), isTrue);
    await reloaded.logout();
    expect(await Session(ward()).resume(), isFalse);
  });
}
