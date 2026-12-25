import 'dart:async';

import 'package:http/http.dart' as http;

import 'account_client.dart';
import 'bell/bell_client.dart';
import 'client_info.dart';
import 'connection.dart';
import 'crate/crate_client.dart';
import 'errors.dart';
import 'lark/lark_client.dart';
import 'machines.dart';
import 'mast/mast_client.dart';
import 'murmur/murmur_client.dart';
import 'proto/till/payment/v1/payment.pb.dart' show Subscription;
import 'service_http.dart';
import 'session.dart';
import 'sync/memory_store.dart';
import 'sync/store.dart';
import 'sync/sync_engine.dart';
import 'till/till_client.dart';
import 'transport/transport.dart';
import 'upgrades.dart';
import 'ward.dart';

/// Where an app's services are. Only ward is needed; leave out the others
/// that the app does not use.
class SailConfig {
  /// Creates a configuration from each service's address.
  const SailConfig({
    required this.ward,
    required this.appId,
    this.pier,
    this.lark,
    this.till,
    this.bell,
    this.mast,
    this.crate,
    this.murmur,
    this.mastEnv = 'prod',
    this.anonymousId,
    this.tillPushService = defaultTillPushService,
    this.device = const Device(),
    this.language,
    this.machinePrefixes = MachineIds.defaultPrefixes,
    this.client,
    this.clientHeaders = ClientInfo.defaultServices,
  });

  /// Creates a configuration for services behind one [gateway], such as
  /// `https://api.example.com`, which tells them apart by a prefix of the
  /// path: `/lark`, `/till`, `/bell`, `/mast`, `/crate`, `/murmur` and `/pier`,
  /// the last as a WebSocket.
  ///
  /// ward has an address of its own, such as `https://auth.example.com`: in
  /// a browser its cookie goes to every path of its host, and its login page
  /// belongs to that host. `Uri(path: 'ward')` puts it behind the gateway's
  /// prefix all the same.
  ///
  /// Each address can be another: a path, such as `Uri(path: 'chat')`, for
  /// another prefix, or a whole address for a service elsewhere, such as
  /// `tls://pier.example.com:7000`.
  SailConfig.gateway(
    Uri gateway, {
    required Uri ward,
    required String appId,
    Uri? pier,
    Uri? lark,
    Uri? till,
    Uri? bell,
    Uri? mast,
    Uri? crate,
    Uri? murmur,
    String mastEnv = 'prod',
    String? anonymousId,
    int tillPushService = defaultTillPushService,
    Device device = const Device(),
    String? language,
    List<String> machinePrefixes = MachineIds.defaultPrefixes,
    ClientInfo? client,
    Set<SailService> clientHeaders = ClientInfo.defaultServices,
  }) : this(
         ward: _behind(gateway, ward, 'ward'),
         appId: appId,
         pier: _behind(_socket(gateway), pier, 'pier'),
         lark: _behind(gateway, lark, 'lark'),
         till: _behind(gateway, till, 'till'),
         bell: _behind(gateway, bell, 'bell'),
         mast: _behind(gateway, mast, 'mast'),
         crate: _behind(gateway, crate, 'crate'),
         murmur: _behind(gateway, murmur, 'murmur'),
         mastEnv: mastEnv,
         anonymousId: anonymousId,
         tillPushService: tillPushService,
         device: device,
         language: language,
         machinePrefixes: machinePrefixes,
         client: client,
         clientHeaders: clientHeaders,
       );

  static Uri _behind(Uri gateway, Uri? address, String prefix) {
    if (address != null && address.hasScheme) return address;
    final path = address?.path ?? prefix;
    return endpoint(gateway, path.isEmpty || path.startsWith('/') ? path : '/$path');
  }

  static Uri _socket(Uri gateway) =>
      gateway.replace(scheme: gateway.isScheme('http') || gateway.isScheme('ws') ? 'ws' : 'wss');

  /// ward's address, such as `https://auth.example.com`.
  final Uri ward;

  /// The ward app the client signs in to.
  final String appId;

  /// pier's address: `wss://api.example.com/pier` behind a gateway, or
  /// `tls://host:port` for native apps that reach pier's TCP listener. Null
  /// when the app keeps no connection.
  final Uri? pier;

  /// lark's HTTP address; null when the app has no conversations.
  final Uri? lark;

  /// till's HTTP address, or a gateway's route to it, for payments and
  /// subscriptions; null when the app takes no payments.
  final Uri? till;

  /// bell's HTTP address, for the user's inbox; null when the app has none.
  final Uri? bell;

  /// mast's HTTP address, for feature flags and events; null when the app
  /// uses neither.
  final Uri? mast;

  /// crate's HTTP address, for files; null when the app has none. The files
  /// themselves come and go at addresses of the storage.
  final Uri? crate;

  /// murmur's HTTP address, for posts and comments; null when the app has
  /// no feed.
  final Uri? murmur;

  /// The environment of the flags and events at mast.
  final String mastEnv;

  /// Stands for the installation at mast while nobody is signed in: a random
  /// ID that the app keeps. [Device.deviceId] of [device] unless given.
  final String? anonymousId;

  /// The push service till is configured with, its `push.service`.
  final int tillPushService;

  /// The device, which pier keys the connection by.
  final Device device;

  /// The language of the services' messages, such as `zh-CN`.
  final String? language;

  /// The prefixes of the IDs of machines, such as bots and agents: give
  /// lark's `users.machine_prefixes`, such as `['machine_', 'agent:']`.
  final List<String> machinePrefixes;

  /// The app's platform and version, for a gateway that asks old apps to
  /// upgrade; see [Sail.upgrades]. Null tells nothing. `ClientInfo.of` takes
  /// both from a [Device].
  final ClientInfo? client;

  /// The services that hear of [client]: those whose route lets a page send
  /// the headers, in a browser. See [ClientInfo.defaultServices].
  final Set<SailService> clientHeaders;
}

/// The client of an app built on ward, pier, lark, till, bell, mast, crate
/// and murmur: signs in, stays connected, keeps conversations in sync, pays
/// and subscribes, reads the inbox and the feature flags, uploads files, and
/// reads and writes the feed.
///
/// The clients of the services are made when first used, so an app
/// configures, and links, those it uses.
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
  }) : store = store ?? MemoryStore(),
       _httpClient = httpClient,
       _connector = connector,
       _backoff = backoff {
    ward = WardClient(
      baseUrl: config.ward,
      appId: config.appId,
      httpClient: httpClient,
      language: config.language,
      client: _client(SailService.ward),
      upgrades: upgrades,
    );
    session = Session(ward, store: tokens);
  }

  /// Where the services are.
  final SailConfig config;

  /// What sail keeps.
  final Store store;

  final http.Client? _httpClient;
  final Connector? _connector;
  final Backoff _backoff;

  /// What the clients made so far do before the user is signed out.
  final _beforeSignOut = <Future<void> Function()>[];

  /// What the gateway says of the app's version: that the user must upgrade,
  /// or may. Each is told once; needs [SailConfig.client] and a gateway with
  /// a client policy.
  final Upgrades upgrades = Upgrades();

  /// ward's client.
  late final WardClient ward;

  /// The signed-in session.
  late final Session session;

  ClientInfo? _client(SailService service) =>
      config.clientHeaders.contains(service) ? config.client : null;

  static Uri _configured(Uri? address, String service) =>
      address ?? (throw StateError('set SailConfig.$service to use $service'));

  /// The signed-in user's own account at ward: profile, password, devices,
  /// second factor and more.
  late final AccountClient account = AccountClient(
    baseUrl: config.ward,
    appId: config.appId,
    token: session.accessToken,
    reauthenticate: session.refresh,
    httpClient: _httpClient,
    language: config.language,
    client: _client(SailService.ward),
    upgrades: upgrades,
  );

  /// The connection to pier, when [SailConfig.pier] is set.
  late final PierConnection connection = PierConnection(
    uri: _configured(config.pier, 'pier'),
    token: session.accessToken,
    connector: _connector,
    backoff: _backoff,
    client: _client(SailService.pier),
    upgrades: upgrades,
    httpClient: _httpClient,
  );

  PierConnection? get _pier => config.pier == null ? null : connection;

  /// lark's API, when [SailConfig.lark] is set.
  late final LarkClient lark = LarkClient(
    baseUrl: _configured(config.lark, 'lark'),
    token: session.accessToken,
    reauthenticate: session.refresh,
    connection: _pier,
    httpClient: _httpClient,
    language: config.language,
    client: _client(SailService.lark),
    upgrades: upgrades,
  );

  /// till's API, when [SailConfig.till] is set.
  late final TillClient till = _signingOut(
    TillClient(
      baseUrl: _configured(config.till, 'till'),
      token: session.accessToken,
      reauthenticate: session.refresh,
      connection: _pier,
      pushService: config.tillPushService,
      httpClient: _httpClient,
      language: config.language,
      client: _client(SailService.till),
      upgrades: upgrades,
    ),
    (c) => c.stopWatching(),
  );

  /// bell's inbox of the user, when [SailConfig.bell] is set.
  late final BellClient bell = _signingOut(
    BellClient(
      baseUrl: _configured(config.bell, 'bell'),
      token: session.accessToken,
      reauthenticate: session.refresh,
      connection: _pier,
      httpClient: _httpClient,
      language: config.language,
      client: _client(SailService.bell),
      upgrades: upgrades,
    ),
    (c) => c.stopWatching(),
  );

  /// The feature flags and events of mast, when [SailConfig.mast] is set,
  /// also while nobody is signed in.
  late final MastClient mast = _signingOut(
    MastClient(
      baseUrl: _configured(config.mast, 'mast'),
      appId: config.appId,
      env: config.mastEnv,
      token: () async => session.isSignedIn ? await session.accessToken() : null,
      user: () => userId,
      reauthenticate: session.refresh,
      connection: _pier,
      anonymousId: config.anonymousId ?? config.device.deviceId,
      client: config.client ?? ClientInfo.of(config.device),
      tellGateway: _client(SailService.mast) != null,
      httpClient: _httpClient,
      upgrades: upgrades,
    ),
    (c) async {
      try {
        await c.flush().timeout(const Duration(seconds: 3));
      } on Exception {
        // They wait for the user to sign in again.
      }
      await c.reset();
    },
  );

  /// crate's files, when [SailConfig.crate] is set. Signing out ends the
  /// uploads under way.
  late final CrateClient crate = _signingOut(
    CrateClient(
      baseUrl: _configured(config.crate, 'crate'),
      token: session.accessToken,
      reauthenticate: session.refresh,
      httpClient: _httpClient,
      language: config.language,
      client: _client(SailService.crate),
      upgrades: upgrades,
    ),
    (c) => c.cancelUploads().timeout(const Duration(seconds: 3), onTimeout: () {}),
  );

  /// murmur's feed, when [SailConfig.murmur] is set.
  late final MurmurClient murmur = MurmurClient(
    baseUrl: _configured(config.murmur, 'murmur'),
    token: session.accessToken,
    reauthenticate: session.refresh,
    httpClient: _httpClient,
    language: config.language,
    client: _client(SailService.murmur),
    upgrades: upgrades,
  );

  T _signingOut<T>(T client, Future<void> Function(T) end) {
    _beforeSignOut.add(() => end(client));
    return client;
  }

  SyncEngine? _sync;

  /// The sync engine, after [start], when [SailConfig.lark] is set.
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

  /// Connects to pier and starts syncing, as far as they are configured.
  /// Completes once connected, or fails if pier refuses the session for good
  /// or, with [UpgradeRequiredException], the gateway the app; without a
  /// network it keeps trying in the background, and [SyncEngine.events]
  /// still shows what the store has.
  Future<void> start() async {
    final user = userId ?? (throw StateError('sign in first'));
    if (config.lark != null && _sync == null) {
      final engine = _sync = SyncEngine(lark: lark, store: store, userId: user)..start();
      // Without pier nothing else says when to sync.
      if (_pier == null) await engine.resume();
    }
    await _pier?.open();
  }

  /// Deletes the user's account for good, and then signs out.
  ///
  /// Deleting the account does not end a subscription in the App Store: only
  /// the user can, and afterwards nobody can tell them that Apple goes on
  /// charging, since the account's address is gone too. So this first asks
  /// till, when [SailConfig.till] is set, and throws
  /// [SubscriptionsContinue], with nothing deleted, while there are some that
  /// the user has not been told of. Show them, each with its `manageUrl`, and
  /// call this again with their IDs as [acknowledged] once the user canceled
  /// them or wants to go on regardless. When till cannot be asked, this fails
  /// with its error, with nothing deleted.
  ///
  /// [password] is as in `AccountClient.deleteAccount`, whose errors these
  /// are: `INVALID_PASSWORD`, and `REAUTHENTICATION_REQUIRED` for an account
  /// without one.
  Future<void> deleteAccount({
    String password = '',
    Iterable<String> acknowledged = const [],
  }) async {
    if (config.till != null) {
      final told = acknowledged.toSet();
      final open = [
        for (final s in await _subscriptionsToCancel())
          if (!told.contains(s.id)) s,
      ];
      if (open.isNotEmpty) throw SubscriptionsContinue(open);
    }
    await account.deleteAccount(password: password);
    await signOut();
  }

  Future<List<Subscription>> _subscriptionsToCancel() async {
    try {
      return await till.subscriptionsToCancel();
    } on SailException catch (e) {
      // SailConfig.gateway names an address for every service, also for a
      // till that the platform does not have. The gateway's answer then has
      // no reason, which till's always have.
      if (e.status == 404 && e.code == 'NOT_FOUND') return const [];
      rethrow;
    }
  }

  /// Signs out: closes the connection, ends the session with ward and
  /// forgets what the store has.
  Future<void> signOut() async {
    await _sync?.stop();
    _sync = null;
    for (final end in _beforeSignOut) {
      await end();
    }
    await _pier?.close();
    await session.logout();
    await store.clear();
  }
}

/// Why [Sail.deleteAccount] deleted nothing yet: the user has subscriptions
/// that go on being charged after it, and that only they can cancel.
class SubscriptionsContinue implements Exception {
  /// Creates the exception.
  const SubscriptionsContinue(this.subscriptions);

  /// The subscriptions, each to be canceled at its `manageUrl`. On iOS,
  /// StoreKit's `AppStore.showManageSubscriptions(in:)` shows them in the app.
  final List<Subscription> subscriptions;

  @override
  String toString() => 'SubscriptionsContinue(${[for (final s in subscriptions) s.id].join(', ')})';
}
