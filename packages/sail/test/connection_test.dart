import 'dart:async';
import 'dart:math';
import 'dart:typed_data';

import 'package:sail/sail.dart';
import 'package:test/test.dart';

import 'support/fake_lark.dart';
import 'support/fake_pier.dart';

void main() {
  late FakeLark lark;
  late FakePier pier;
  late String token;
  late PierConnection conn;

  PierConnection connect({Duration requestTimeout = const Duration(seconds: 2)}) => PierConnection(
    uri: Uri.parse('tcp://pier.test:7000'),
    token: () async => AccessToken(token, DateTime.now().add(const Duration(minutes: 15))),
    connector: pier.connector,
    requestTimeout: requestTimeout,
    backoff: const Backoff(initial: Duration(milliseconds: 20), max: Duration(milliseconds: 80)),
    random: Random(1),
  );

  setUp(() {
    lark = FakeLark();
    pier = FakePier(lark);
    token = 'tok-ada';
    pier.tokens[token] = 'ada';
    conn = connect();
  });

  tearDown(() => conn.close());

  Future<T> next<T extends PierState>() =>
      conn.states.firstWhere((s) => s is T).then((s) => s as T);

  test('authenticates with the first frame and gets the session', () async {
    await conn.open();
    final s = conn.state as Connected;
    expect(s.welcome.session, 'sess-1');
    expect(pier.received.first.kind, FrameKind.auth);
    expect(pier.sessions.single.user, 'ada');
  });

  test('requests and responses are matched by ID, also out of order', () async {
    await conn.open();
    final conv = lark.createDirect('ada', 'bob');
    final results = await Future.wait([
      for (var i = 0; i < 5; i++)
        conn.request(
          0x00010001,
          SendMessageRequest(conversationId: conv, clientMsgId: 'm$i', text: '$i').writeToBuffer(),
        ),
    ]);
    final seqs = [for (final r in results) SendMessageResponse.fromBuffer(r).message.seq.toInt()];
    expect(seqs, [1, 2, 3, 4, 5]);
  });

  test('error responses become SailException with the code', () async {
    await conn.open();
    await expectLater(
      conn.request(0x00010005, PullMessagesRequest(conversationId: Int64(1)).writeToBuffer()),
      throwsA(isA<SailException>().having((e) => e.code, 'code', 'LARK_CONVERSATION_NOT_FOUND')),
    );
    await expectLater(
      conn.request(0x00020001, Uint8List(0)),
      throwsA(isA<SailException>().having((e) => e.code, 'code', 'PIER_UNKNOWN_SERVICE')),
    );
  });

  test('a request without an answer times out', () async {
    conn = connect(requestTimeout: const Duration(milliseconds: 100));
    await conn.open();
    pier.holdRequests = Completer<void>();
    await expectLater(
      conn.request(0x00010003, Uint8List(0)),
      throwsA(isA<SailException>().having((e) => e.code, 'code', 'SAIL_TIMEOUT')),
    );
    pier.holdRequests!.complete();
  });

  test('pings at a third of the idle timeout, only when quiet', () async {
    pier.idleTimeout = const Duration(milliseconds: 300);
    await conn.open();
    await Future<void>.delayed(const Duration(milliseconds: 450));
    expect(pier.pings, inInclusiveRange(2, 5));
    // Traffic counts too.
    final before = pier.pings;
    for (var i = 0; i < 8; i++) {
      await conn.request(
        0x00010003,
        TypingRequest(conversationId: lark.createDirect('ada', 'bob')).writeToBuffer(),
      );
      await Future<void>.delayed(const Duration(milliseconds: 25));
    }
    expect(pier.pings - before, lessThanOrEqualTo(1));
  });

  test('refreshes the token in band before it expires', () async {
    var expires = DateTime.now().add(const Duration(milliseconds: 1200));
    conn = PierConnection(
      uri: Uri.parse('tcp://pier.test:7000'),
      token: () async => AccessToken(token, expires),
      connector: pier.connector,
      refreshBefore: const Duration(seconds: 1),
    );
    await conn.open();
    expires = DateTime.now().add(const Duration(minutes: 15));
    await Future<void>.delayed(const Duration(milliseconds: 600));
    expect(pier.refreshes, 1);
    expect(pier.received.where((f) => f.kind == FrameKind.refresh).single.id, isNonZero);
    expect(conn.isConnected, isTrue);
  });

  test('a refused refresh keeps the connection', () async {
    await conn.open();
    token = 'tok-unknown';
    await expectLater(
      conn.refreshToken(),
      throwsA(isA<SailException>().having((e) => e.code, 'code', 'PIER_UNAUTHORIZED')),
    );
    expect(conn.isConnected, isTrue);
  });

  group('close reasons', () {
    for (final r in [
      CloseReason.reconnect,
      CloseReason.overloaded,
      CloseReason.idle,
      CloseReason.expired,
      const CloseReason(150),
    ]) {
      test('$r reconnects', () async {
        await conn.open();
        final waiting = next<Waiting>();
        await pier.closeAll(r);
        expect((await waiting).reason, r);
        await next<Connected>();
        expect(pier.connects, 2);
      });
    }

    for (final r in [
      CloseReason.unauthorized,
      CloseReason.replaced,
      CloseReason.kicked,
      CloseReason.protocol,
      CloseReason.sessionEnded,
      CloseReason.userDeleted,
      const CloseReason(42),
      const CloseReason(700),
    ]) {
      test('$r stops', () async {
        await conn.open();
        final stopped = next<Stopped>();
        await pier.closeAll(r, 'why');
        final s = await stopped;
        expect(s.reason, r);
        expect(s.text, 'why');
        await Future<void>.delayed(const Duration(milliseconds: 150));
        expect(pier.connects, 1);
      });
    }

    test('a refused sign-in fails open', () async {
      pier.tokens.clear();
      await expectLater(
        conn.open(),
        throwsA(
          isA<DisconnectedException>().having((e) => e.reason, 'reason', CloseReason.unauthorized),
        ),
      );
      expect(conn.state, isA<Stopped>());
    });
  });

  test('a dropped connection reconnects with backoff and fails pending requests', () async {
    await conn.open();
    pier.holdRequests = Completer<void>();
    final pending = conn.request(0x00010003, TypingRequest().writeToBuffer());
    pier.offline = true;
    await pier.dropAll();
    await expectLater(pending, throwsA(isA<DisconnectedException>()));
    final delays = <Duration>[];
    final sub = conn.states.listen((s) {
      if (s is Waiting) delays.add(s.delay);
    });
    await Future<void>.delayed(const Duration(milliseconds: 400));
    expect(delays.length, greaterThanOrEqualTo(3));
    expect(delays.every((d) => d <= const Duration(milliseconds: 80)), isTrue);
    pier.offline = false;
    pier.holdRequests = null;
    await next<Connected>();
    await sub.cancel();
    expect(conn.isConnected, isTrue);
  });

  test('requests fail fast while disconnected', () async {
    expect(() => conn.request(1, Uint8List(0)), throwsA(isA<DisconnectedException>()));
  });

  test('reconnectNow skips the wait', () async {
    conn = PierConnection(
      uri: Uri.parse('tcp://pier.test:7000'),
      token: () async => AccessToken(token, DateTime.now().add(const Duration(minutes: 15))),
      connector: pier.connector,
      backoff: const Backoff(initial: Duration(minutes: 1), max: Duration(minutes: 1)),
    );
    await conn.open();
    await pier.dropAll();
    await next<Waiting>();
    conn.reconnectNow();
    await next<Connected>().timeout(const Duration(seconds: 1));
  });

  test('background state is sent and repeated after reconnecting', () async {
    await conn.open();
    await conn.setBackground(true);
    expect(pier.sessions.single.background, isTrue);
    await pier.closeAll(CloseReason.reconnect);
    await next<Connected>();
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(pier.sessions.single.background, isTrue);
    await conn.setBackground(false);
    expect(pier.sessions.single.background, isFalse);
  });

  test('pushes are delivered', () async {
    await conn.open();
    final push = conn.pushes.first;
    final c = lark.createDirect('ada', 'bob');
    lark.post(c, 'bob', 'hello', push: true);
    final f = await push;
    expect(f.command, 0x00018001);
    expect(MessagePush.fromBuffer(f.payload).message.text, 'hello');
  });

  test('close signs out and stops', () async {
    await conn.open();
    await conn.close();
    expect(conn.state, isA<Idle>());
    expect(pier.received.last.kind, FrameKind.close);
    expect(pier.sessions, isEmpty);
  });

  test('backoff doubles up to the cap with jitter', () {
    const b = Backoff(initial: Duration(seconds: 1), max: Duration(seconds: 8));
    final r = Random(3);
    for (var a = 1; a <= 6; a++) {
      final d = b.delay(a, r);
      final cap = Duration(seconds: min(8, 1 << (a - 1)));
      expect(d <= cap && d >= cap ~/ 2, isTrue, reason: 'attempt $a: $d');
    }
  });
}
