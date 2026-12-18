import 'dart:async';
import 'dart:math';

import 'package:sail/sail.dart' hide Device;

import 'fake_pier.dart';

/// A user's device against the fake pier and lark: a connection, a lark
/// client and a sync engine over a store.
class Device {
  Device(this.pier, this.user, {Store? store}) : store = store ?? MemoryStore() {
    final token = 'tok-$user-${pier.tokens.length}';
    pier.tokens[token] = user;
    Future<AccessToken> source() async =>
        AccessToken(token, DateTime.now().add(const Duration(minutes: 15)));
    conn = PierConnection(
      uri: Uri.parse('tcp://pier.test:7000'),
      token: source,
      connector: pier.connector,
      backoff: const Backoff(initial: Duration(milliseconds: 20), max: Duration(milliseconds: 60)),
      random: Random(2),
    );
    lark = LarkClient(
      baseUrl: Uri.parse('https://lark.test'),
      token: source,
      connection: conn,
      httpClient: pier.lark.httpClient(pier.tokens),
    );
    engine = SyncEngine(
      lark: lark,
      store: this.store,
      userId: user,
      initialMessages: 3,
      pageSize: 4,
    );
  }

  final FakePier pier;
  final String user;
  final Store store;
  late final PierConnection conn;
  late final LarkClient lark;
  late final SyncEngine engine;

  Future<void> start() async {
    engine.start();
    await conn.open();
    await idle();
  }

  /// Waits until the engine has applied what is in flight.
  Future<void> idle() async {
    for (var i = 0; i < 5; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 15));
      await engine.sync().catchError((Object _) {});
    }
  }

  Future<List<int>> seqs(Int64 conv) async => [
    for (final m in await store.messages(conv, limit: 1000)) m.seq.toInt(),
  ];

  Future<void> stop() async {
    await engine.stop();
    await conn.close();
  }
}
