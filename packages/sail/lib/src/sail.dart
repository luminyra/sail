import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import 'connection.dart';
import 'lark/lark_client.dart';
import 'session.dart';
import 'sync/memory_store.dart';
import 'sync/store.dart';
import 'sync/sync_engine.dart';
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
    this.device = const Device(),
    this.language,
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

  /// The device, which pier keys the connection by.
  final Device device;

  /// The language of ward's and lark's messages, such as `zh-CN`.
  final String? language;
}

/// The client of an app built on ward, pier and lark: signs in, stays
/// connected and keeps conversations in sync.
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

  SyncEngine? _sync;

  /// The sync engine, after [start].
  SyncEngine get sync => _sync ?? (throw StateError('call start first'));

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
    await connection.close();
    await session.logout();
    await store.clear();
  }
}

/// Returns the `sub` claim of a JWT without verifying it, or null.
String? subjectOf(String jwt) {
  final parts = jwt.split('.');
  if (parts.length != 3) return null;
  try {
    final claims = jsonDecode(utf8.decode(base64Url.decode(base64Url.normalize(parts[1]))));
    return claims is Map<String, Object?> ? claims['sub'] as String? : null;
  } on FormatException {
    return null;
  }
}
