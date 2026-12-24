@TestOn('browser')
library;

import 'dart:async';
import 'dart:js_interop';
import 'dart:typed_data';

import 'package:sail/sail.dart';
import 'package:test/test.dart';
import 'package:web/web.dart' as web;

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

  test('a page learns from the gateway why pier\'s handshake failed', () async {
    final channel = spawnHybridUri('support/hybrid_pier.dart');
    final info = (await channel.stream.first)! as Map<Object?, Object?>;
    PierConnection at(String version, Upgrades upgrades) => PierConnection(
      uri: Uri.parse('ws://127.0.0.1:${info['gateway']}/pier'),
      token: () async => AccessToken('tok', DateTime.now().add(const Duration(minutes: 15))),
      client: ClientInfo(platform: 'web', version: version),
      upgrades: upgrades,
    );
    final upgrades = Upgrades();
    final old = at('1.0.0', upgrades);
    await expectLater(old.open(), throwsA(isA<UpgradeRequiredException>()));
    expect((old.state as Outdated).upgrade.url, Uri.parse('https://x.test/get'));
    final notice = upgrades.notices.first;
    final aging = at('2.0.0', upgrades);
    await aging.open();
    expect((await notice as UpgradeRecommended).recommendedVersion, '3.0.0');
    await aging.close();
  });

  test('in a page, ward does not hear of the client, whose CORS would refuse it', () async {
    final channel = spawnHybridUri('support/hybrid_ward.dart');
    final port = (await channel.stream.first)! as int;
    Sail sail(Set<SailService> services) => Sail(
      SailConfig(
        ward: Uri.parse('http://localhost:$port'),
        appId: 'app-1',
        client: const ClientInfo(platform: 'web', version: '1.0.0'),
        clientHeaders: services,
      ),
    );
    await sail(ClientInfo.defaultServices).signIn('ada', 'pw');
    // The reason for the default: the preflight fails.
    await expectLater(sail({SailService.ward}).signIn('ada', 'pw'), throwsA(anything));
  });

  test('a page uploads files straight to the store, across origins', () async {
    final channel = spawnHybridUri('support/hybrid_crate.dart');
    final events = StreamIterator(channel.stream);
    await events.moveNext();
    final crate = CrateClient(
      baseUrl: Uri.parse(events.current! as String),
      token: () async => AccessToken('at', DateTime.now().add(const Duration(hours: 1))),
      retryDelay: const Duration(milliseconds: 5),
      client: const ClientInfo(platform: 'web', version: '1.0.0'),
    );
    // Whole, with a checksum, and in parts, one of which fails once: the
    // store refuses any header that crate's CORS rules do not name.
    final small = Uint8List.fromList(List.generate(500, (i) => i % 251));
    final large = Uint8List.fromList(List.generate(4200, (i) => i % 249));
    await crate.upload(
      UploadSource.bytes(small),
      purpose: 'document',
      contentType: 'application/pdf',
      sha256: 'c2hh',
    );
    channel.sink.add('fail');
    final progress = <int>[];
    // As a Blob is read: a slice at a time.
    final blob = web.Blob([large.toJS].toJS);
    final f = await crate.upload(
      UploadSource(
        blob.size,
        (start, end) => Stream.fromFuture(
          blob.slice(start, end).arrayBuffer().toDart.then((b) => b.toDart.asUint8List()),
        ),
      ),
      purpose: 'document',
      contentType: 'application/pdf',
      onProgress: (sent, _) => progress.add(sent),
    );
    expect(f.status, FileStatus.FILE_STATUS_READY);
    expect(progress.length, 5, reason: 'after each part');
    expect(progress.last, 4200);
    channel.sink.add('seen');
    await events.moveNext();
    final seen = events.current! as Map<Object?, Object?>;
    expect(seen['errors'], isEmpty);
    expect(seen['content'], [small, large]);
    final puts = (seen['puts']! as List<Object?>).cast<Map<Object?, Object?>>();
    expect(puts.length, 7);
    for (final h in puts) {
      expect(h.keys, isNot(contains('authorization')));
      expect(h.keys, isNot(contains('x-client-version')));
    }
    expect(puts.first['content-length'], '500', reason: 'the browser set it');

    final cancel = Completer<void>()..complete();
    await expectLater(
      crate.upload(
        UploadSource.bytes(large),
        purpose: 'document',
        contentType: 'application/pdf',
        cancel: cancel.future,
      ),
      throwsA(isA<UploadCanceledException>()),
    );
  });
}
