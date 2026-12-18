import 'dart:async';

import 'package:http/http.dart' as http;

import 'connection.dart';
import 'lark/lark_client.dart';
import 'machines.dart';
import 'session.dart';
import 'sync/memory_store.dart';
import 'sync/store.dart';
import 'sync/sync_engine.dart';
import 'till/till_client.dart';
import 'transport/transport.dart';
import 'ward.dart';

/// Where an app's services are.
class SailConfig {
  /// Creates a configuration.
  const SailConfig({
    required this.ward,
    required this.appId,
    required this.pier,
    required this.lark,
    this.till,
    this.tillPushService = defaultTillPushService,
    this.device = const Device(),
    this.language,
    this.machinePrefixes = MachineIds.defaultPrefixes,
  });

  /// ward's address, such as `https://auth.example.com`.
  final Uri ward;

  /// The ward app the client signs in to.
  final String appId;

  /// pier's address: `tls://host:port` for native apps, `wss://host/` for
  /// browsers.
  final Uri pier;

  /// lark's HTTP address.
  final Uri lark;

  /// till's HTTP address, or a gateway's route to it, for payments and
  /// subscriptions; null when the app takes no payments.
  final Uri? till;

  /// The push service till is configured with, its `push.service`.
  final int tillPushService;

  /// The device, which pier keys the connection by.
  final Device device;

  /// The language of ward's, lark's and till's messages, such as `zh-CN`.
  final String? language;

  /// The prefixes of the IDs of machines, such as bots and agents: give
  /// lark's `users.machine_prefixes`, such as `['machine_', 'agent:']`.
  final List<String> machinePrefixes;
}

/// The client of an app built on ward, pier, lark and till: signs in, stays
/// connected, keeps conversations in sync, and pays and subscribes.
///
/// ```dart
/// final sail = Sail(config);
/// await sail.signIn('ada', 'correct horse battery');
/// await sail.start();
/// sail.sync.events.listen(redraw);
/// await sail.sync.sendText(conversationId, 'hi');
/// ```
class Sail {
  /// Creates a client. [store] keeps conversations and the outbox, in
  /// memory unless given (see sail_sqlite); [tokens] keeps the session
  /// (see sail_flutter).
  Sail(
    this.config, {
    Store? store,
    TokenStore? tokens,
    http.Client? httpClient,
    Connector? connector,
    Backoff backoff = const Backoff(),
  }) : store = store ?? MemoryStore() {
    ward = WardClient(
      baseUrl: config.ward,
      appId: config.appId,
      httpClient: httpClient,
      language: config.language,
    );
    session = Session(ward, store: tokens);
    connection = PierConnection(
      uri: config.pier,
      token: session.accessToken,
      connector: connector,
      backoff: backoff,
    );
    lark = LarkClient(
      baseUrl: config.lark,
      token: session.accessToken,
      connection: connection,
      httpClient: httpClient,
      language: config.language,
    );
    if (config.till case final till?) {
      _till = TillClient(
        baseUrl: till,
        token: session.accessToken,
        reauthenticate: session.refresh,
        connection: connection,
        pushService: config.tillPushService,
        httpClient: httpClient,
        language: config.language,
      );
    }
  }

  /// Where the services are.
  final SailConfig config;

  /// What sail keeps.
  final Store store;

  /// ward's client.
  late final WardClient ward;

  /// The signed-in session.
  late final Session session;

  /// The connection to pier.
  late final PierConnection connection;

  /// lark's API.
  late final LarkClient lark;

  TillClient? _till;

  /// till's API, when [SailConfig.till] is set.
  TillClient get till => _till ?? (throw StateError('set SailConfig.till to use till'));

  SyncEngine? _sync;

  /// The sync engine, after [start].
  SyncEngine get sync => _sync ?? (throw StateError('call start first'));

  /// Tells machines' IDs from people's by [SailConfig.machinePrefixes].
  MachineIds get machines => MachineIds(config.machinePrefixes);

  /// Whether [id] is a machine's, such as a bot's or an agent's, by
  /// [SailConfig.machinePrefixes], so that a chat can mark it.
  bool isMachine(String id) => machines.isMachine(id);

  /// The signed-in user's ID, from the access token.
  String? get userId {
    final t = session.tokens?.accessToken;
    return t == null ? null : subjectOf(t);
  }

  /// Signs in with a password, describing [SailConfig.device].
  Future<void> signIn(String identifier, String password) =>
      session.login(identifier, password, device: config.device);

  /// Restores a session from saved tokens or, in a browser, ward's
  /// session cookie, returning whether there was one.
  Future<bool> restore() => session.resume();

  /// Connects to pier and starts syncing. Completes once connected, or
  /// fails if pier refuses the session for good; without a network it keeps
  /// trying in the background, and [SyncEngine.events] still shows what the
  /// store has.
  Future<void> start() async {
    final user = userId ?? (throw StateError('sign in first'));
    _sync ??= SyncEngine(lark: lark, store: store, userId: user)..start();
    await connection.open();
  }

  /// Signs out: closes the connection, ends the session with ward and
  /// forgets what the store has.
  Future<void> signOut() async {
    await _sync?.stop();
    _sync = null;
    await _till?.stopWatching();
    await connection.close();
    await session.logout();
    await store.clear();
  }
}
