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
}
