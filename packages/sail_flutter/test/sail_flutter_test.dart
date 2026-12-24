import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sail/sail.dart';
import 'package:sail_flutter/sail_flutter.dart';

class MapStorage implements SecureKeyValue {
  final values = <String, String>{};
  @override
  Future<String?> read(String key) async => values[key];
  @override
  Future<void> write(String key, String value) async => values[key] = value;
  @override
  Future<void> delete(String key) async => values.remove(key);
}

class RecordingConnection extends PierConnection {
  RecordingConnection()
    : super(
        uri: Uri.parse('tcp://pier.test:1'),
        token: () async => AccessToken('t', DateTime.now()),
      );
  final calls = <bool>[];
  int reconnects = 0;
  @override
  Future<void> setBackground(bool background) async => calls.add(background);
  @override
  void reconnectNow() => reconnects++;
}

class RecordingTill extends TillClient {
  RecordingTill()
    : super(
        baseUrl: Uri.parse('https://till.test'),
        token: () async => AccessToken('t', DateTime.now()),
      );
  int refetches = 0;
  @override
  void refetch() => refetches++;
}

class RecordingBell extends BellClient {
  RecordingBell()
    : super(
        baseUrl: Uri.parse('https://bell.test'),
        token: () async => AccessToken('t', DateTime.now()),
      );
  int refetches = 0;
  @override
  void refetch() => refetches++;
}

class RecordingMast extends MastClient {
  RecordingMast() : super(baseUrl: Uri.parse('https://mast.test'), appId: 'app-1');
  final calls = <String>[];
  @override
  void refetch() => calls.add('refetch');
  @override
  Future<IngestResult> flush() async {
    calls.add('flush');
    throw const SailException('UNAVAILABLE');
  }
}

class PushingLark extends LarkClient {
  PushingLark()
    : super(
        baseUrl: Uri.parse('https://lark.test'),
        token: () async => AccessToken('t', DateTime.now()),
      );
  final _frames = StreamController<LarkPush>.broadcast();
  final listed = <Int64>[];
  void push(LarkPush p) => _frames.add(p);
  @override
  void close() {
    unawaited(_frames.close());
    super.close();
  }

  @override
  Stream<LarkPush> get pushes => _frames.stream;
  @override
  Future<List<LarkStream>> listStreams(Int64 conversationId) async {
    listed.add(conversationId);
    return [
      LarkStream(
        conversationId: conversationId,
        streamId: Int64(1),
        senderId: 'agent:helper',
        text: 'Thinking',
        nextIndex: 1,
        state: StreamState.STREAM_STATE_ACTIVE,
      ),
    ];
  }
}

void main() {
  test('secure token store round-trips and forgets', () async {
    final storage = MapStorage();
    final store = SecureTokenStore(storage);
    expect(await store.load(), isNull);
    final t = Tokens(
      accessToken: 'at',
      accessTokenExpires: DateTime.utc(2026, 12, 16, 10),
      refreshToken: 'rt',
    );
    await store.save(t);
    expect(storage.values.keys, ['sail.tokens']);
    final back = await store.load();
    expect(back!.refreshToken, 'rt');
    expect(back.accessTokenExpires, t.accessTokenExpires);
    await store.clear();
    expect(await store.load(), isNull);
    storage.values['sail.tokens'] = 'not json';
    expect(await store.load(), isNull);
    expect(storage.values, isEmpty);
  });

  testWidgets('lifecycle tells pier about the background', (tester) async {
    final conn = RecordingConnection();
    final lifecycle = SailLifecycle(conn);
    final binding = tester.binding;
    binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    await tester.pump();
    expect(conn.calls, [false, true]);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();
    expect(conn.calls, [false, true, false]);
    expect(conn.reconnects, 2);
    lifecycle.dispose();
  });

  testWidgets('lifecycle refetches till on return', (tester) async {
    final conn = RecordingConnection();
    final till = RecordingTill();
    final lifecycle = SailLifecycle(conn, till: till);
    final binding = tester.binding;
    binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    await tester.pump();
    final before = till.refetches;
    binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    expect(till.refetches, before);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();
    expect(till.refetches, before + 1);
    lifecycle.dispose();
  });

  test('live streams are listenable', () async {
    final lark = PushingLark();
    final sync = SyncEngine(lark: lark, store: MemoryStore(), userId: 'ada')..start();
    final c = Int64(9);
    final streams = LiveStreamsNotifier(sync, c);
    final seen = <String>[];
    streams.addListener(() => seen.add(streams.value.map((s) => s.text).join()));
    await Future<void>.delayed(Duration.zero);
    await sync.refreshStreams(c);
    expect(lark.listed, contains(c));
    expect(streams.value.single.text, 'Thinking');
    lark.push(
      StreamDeltaPushed(
        StreamDelta(conversationId: c, streamId: Int64(1), index: 1, text: ' hard'),
      ),
    );
    await Future<void>.delayed(const Duration(milliseconds: 10));
    expect(streams.value.single.text, 'Thinking hard');
    lark.push(
      StreamNoticed(
        StreamNotice(
          stream: LarkStream(
            conversationId: c,
            streamId: Int64(1),
            state: StreamState.STREAM_STATE_ABORTED,
          ),
        ),
      ),
    );
    await Future<void>.delayed(const Duration(milliseconds: 10));
    expect(streams.value, isEmpty);
    expect(seen.last, '');
    streams.dispose();
    await sync.stop();
    lark.close();
  });

  testWidgets('bell and mast ask again on return, and events leave with the app', (tester) async {
    final bell = RecordingBell();
    final mast = RecordingMast();
    final life = SailLifecycle(RecordingConnection(), bell: bell, mast: mast);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    mast.calls.clear();
    bell.refetches = 0;
    for (final s in [AppLifecycleState.hidden, AppLifecycleState.paused]) {
      tester.binding.handleAppLifecycleStateChanged(s);
    }
    await tester.pump();
    expect(mast.calls, ['flush']);
    expect(bell.refetches, 0);
    for (final s in [
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(s);
    }
    await tester.pump();
    expect(mast.calls, ['flush', 'refetch']);
    expect(bell.refetches, 1);
    life.dispose();
  });
}
