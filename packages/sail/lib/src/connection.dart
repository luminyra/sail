import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

import 'client_info.dart';
import 'errors.dart';
import 'frame.dart';
import 'service_http.dart';
import 'transport/transport.dart';
import 'upgrades.dart';

/// An access token and when it expires.
class AccessToken {
  /// Creates a token.
  const AccessToken(this.value, this.expires);

  /// The JWT that ward issued.
  final String value;

  /// When the token stops being accepted.
  final DateTime expires;
}

/// Returns a valid access token, refreshing it when it is about to expire.
typedef TokenSource = Future<AccessToken> Function();

/// pier's own service 0 command that tells it the app went to the
/// background or came back.
const int commandSetBackground = 0x00000001;

/// The state of a [PierConnection].
sealed class PierState {
  const PierState();
}

/// Not opened yet, or closed by [PierConnection.close].
final class Idle extends PierState {
  /// Creates the state.
  const Idle();

  @override
  String toString() => 'Idle';
}

/// Opening the socket and authenticating.
final class Connecting extends PierState {
  /// Creates the state.
  const Connecting(this.attempt);

  /// How many attempts failed since the last connection, 0 for the first.
  final int attempt;

  @override
  String toString() => 'Connecting($attempt)';
}

/// Authenticated: requests and pushes flow.
final class Connected extends PierState {
  /// Creates the state.
  const Connected(this.welcome);

  /// What pier said when it accepted the connection.
  final Welcome welcome;

  @override
  String toString() => 'Connected(${welcome.session})';
}

/// Waiting before the next attempt.
final class Waiting extends PierState {
  /// Creates the state.
  const Waiting(this.delay, this.attempt, {this.reason, this.error});

  /// How long until the next attempt.
  final Duration delay;

  /// How many attempts failed since the last connection.
  final int attempt;

  /// The close reason that ended the last connection, if pier gave one.
  final CloseReason? reason;

  /// The error that ended it otherwise.
  final Object? error;

  @override
  String toString() => 'Waiting($delay, attempt $attempt, ${reason ?? error})';
}

/// Stopped for good by a terminal close reason: the app must act, such as
/// by signing in again after [CloseReason.needsSignIn].
final class Stopped extends PierState {
  /// Creates the state.
  const Stopped(this.reason, this.text);

  /// Why pier closed the connection.
  final CloseReason reason;

  /// pier's text, such as `session ended: logout`.
  final String text;

  @override
  String toString() => 'Stopped($reason, $text)';
}

/// Stopped because the gateway in front of pier refuses this version of the
/// app: connecting again helps only after an upgrade.
final class Outdated extends Stopped {
  /// Creates the state.
  Outdated(this.error) : super(CloseReason.upgradeRequired, error.message);

  /// What the gateway answered.
  final UpgradeRequiredException error;

  /// What it asks for.
  UpgradeRequired get upgrade => error.upgrade;

  @override
  String toString() => 'Outdated($upgrade)';
}

/// How long to wait between reconnection attempts.
class Backoff {
  /// Creates a policy: [initial] doubled per failed attempt up to [max],
  /// each delay scaled by a random factor between 0.5 and 1.
  const Backoff({
    this.initial = const Duration(milliseconds: 500),
    this.max = const Duration(seconds: 30),
  });

  /// The delay after the first failure.
  final Duration initial;

  /// The longest delay.
  final Duration max;

  /// The delay before attempt [attempt], counting from 1.
  Duration delay(int attempt, Random random) {
    final base = initial * pow(2, min(attempt - 1, 20)).toInt();
    final capped = base > max ? max : base;
    return capped * (0.5 + random.nextDouble() / 2);
  }
}

/// A connection to pier that authenticates with ward's tokens, keeps
/// itself alive, refreshes its token in band and reconnects as pier's close
/// reasons say.
class PierConnection {
  /// Creates a connection to [uri], such as `tls://pier.example.com:7000`
  /// or `wss://api.example.com/pier`, that signs in with the tokens of
  /// [token]. Call [open] to connect.
  ///
  /// With [client], a WebSocket handshake names the app's platform and
  /// version to the gateway in front of pier. A refused handshake does not
  /// say why, in a browser at least, so sail then asks with an ordinary
  /// request to the same address over [httpClient]; what it learns goes to
  /// [upgrades], and an app that is too old stops as [Outdated]. TCP
  /// connections pass a gateway unseen.
  PierConnection({
    required this.uri,
    required TokenSource token,
    Connector? connector,
    this.requestTimeout = const Duration(seconds: 15),
    this.backoff = const Backoff(),
    this.refreshBefore = const Duration(seconds: 60),
    this.client,
    this.upgrades,
    http.Client? httpClient,
    Random? random,
  }) : _token = token,
       _http = httpClient,
       _connector = connector ?? connectTransport,
       _random = random ?? Random();

  /// Where pier listens.
  final Uri uri;

  /// How long a request waits for its response.
  final Duration requestTimeout;

  /// The delays between attempts.
  final Backoff backoff;

  /// How long before the token's expiry to refresh it in band.
  final Duration refreshBefore;

  /// What the gateway hears of the app.
  final ClientInfo? client;

  /// Hears what the gateway says of the app's version.
  final Upgrades? upgrades;

  final http.Client? _http;
  bool _asked = false;
  final TokenSource _token;
  final Connector _connector;
  final Random _random;

  final _states = StreamController<PierState>.broadcast(sync: true);
  final _pushes = StreamController<Frame>.broadcast();
  final _pending = <int, Completer<Frame>>{};

  PierState _state = const Idle();
  Transport? _transport;
  Completer<void>? _wake;
  bool _running = false;
  bool _background = false;
  int _nextId = 0;
  DateTime _lastSent = DateTime.now();
  Timer? _pinger;
  Timer? _refresher;

  /// The current state.
  PierState get state => _state;

  /// The state as it changes.
  Stream<PierState> get states => _states.stream;

  /// Push frames from backends, such as lark's messages.
  Stream<Frame> get pushes => _pushes.stream;

  /// The push frames of one backend: those whose command has [service] in
  /// its high 16 bits, such as lark's 1 or till's 16. Any number of
  /// listeners may follow the same or other services.
  Stream<Frame> pushesOf(int service) => _pushes.stream.where((f) => f.command >> 16 == service);

  /// Whether requests can be sent now.
  bool get isConnected => _state is Connected;

  /// Starts connecting, and reconnecting after failures, until [close] or a
  /// terminal close reason. The future completes once connected the first
  /// time, or fails if pier refuses the connection for good, with an
  /// [UpgradeRequiredException] if the gateway finds the app too old.
  Future<void> open() {
    if (_state is Connected) return Future.value();
    final done = Completer<void>();
    late StreamSubscription<PierState> sub;
    sub = states.listen((s) {
      if (s is Connected) {
        done.complete();
      } else if (s is Outdated) {
        done.completeError(s.error);
      } else if (s is Stopped) {
        done.completeError(DisconnectedException(s.reason));
      } else if (s is Idle) {
        done.completeError(const DisconnectedException());
      } else {
        return;
      }
      unawaited(sub.cancel());
    });
    if (!_running) {
      _running = true;
      _asked = false;
      unawaited(_run());
    } else {
      reconnectNow();
    }
    return done.future;
  }

  /// Signs out of pier: sends Close and stops reconnecting.
  Future<void> close() async {
    _running = false;
    final t = _transport;
    if (t != null) {
      try {
        t.send(Frame(FrameKind.close, payload: encodeClose(CloseReason.normal)));
      } on Object {
        // Already gone.
      }
      await t.close();
    }
    if (_wake != null && !_wake!.isCompleted) _wake!.complete();
    _setState(const Idle());
  }

  /// Reconnects at once if waiting between attempts, such as when the
  /// device's network came back.
  void reconnectNow() {
    if (_wake != null && !_wake!.isCompleted) _wake!.complete();
  }

  /// Sends a request and returns the response's payload. Fails with
  /// [SailException] when the backend reports an error, and with
  /// [DisconnectedException] when there is no connection or it ends first.
  Future<Uint8List> request(int command, Uint8List payload, {Duration? timeout}) async {
    final t = _transport;
    if (t == null || _state is! Connected) throw const DisconnectedException();
    final id = _id();
    final c = Completer<Frame>();
    _pending[id] = c;
    _send(t, Frame(FrameKind.request, command: command, id: id, payload: payload));
    final Frame res;
    try {
      res = await c.future.timeout(timeout ?? requestTimeout);
    } on TimeoutException {
      throw const SailException(
        'SAIL_TIMEOUT',
        'No response in time; the request may have been processed.',
      );
    } finally {
      _pending.remove(id);
    }
    if (res.isError) throw SailException.fromPayload(res.payload);
    return res.payload;
  }

  /// Sends a request that gets no response, not even when it fails.
  void notify(int command, Uint8List payload) {
    final t = _transport;
    if (t == null || _state is! Connected) throw const DisconnectedException();
    _send(t, Frame(FrameKind.request, command: command, payload: payload));
  }

  /// Tells pier the app went to the background, so that backends send
  /// push notifications instead of frames, or came back. sail repeats it
  /// after reconnecting.
  Future<void> setBackground(bool background) async {
    _background = background;
    if (isConnected) {
      await request(commandSetBackground, Uint8List.fromList([background ? 1 : 0]));
    }
  }

  /// Sends a fresh token in band now, as sail does before the current one
  /// expires.
  Future<void> refreshToken() async {
    final t = _transport;
    if (t == null || _state is! Connected) throw const DisconnectedException();
    final token = await _token();
    final id = _id();
    final c = Completer<Frame>();
    _pending[id] = c;
    _send(t, Frame(FrameKind.refresh, id: id, payload: _utf8(token.value)));
    try {
      final res = await c.future.timeout(requestTimeout);
      if (res.isError) throw SailException.fromPayload(res.payload);
      _scheduleRefresh(parseExpiry(res.payload));
    } finally {
      _pending.remove(id);
    }
  }

  int _id() {
    _nextId = _nextId >= 0x7fffffff ? 1 : _nextId + 1;
    return _nextId;
  }

  void _send(Transport t, Frame f) {
    _lastSent = DateTime.now();
    t.send(f);
  }

  void _setState(PierState s) {
    _state = s;
    _states.add(s);
  }

  Future<void> _run() async {
    var attempt = 0;
    while (_running) {
      _setState(Connecting(attempt));
      CloseReason? reason;
      String text = '';
      Object? error;
      try {
        (reason, text) = await _session();
      } on Object catch (e) {
        error = e;
      }
      final wasConnected = _state is Connected;
      _stopTimers();
      final t = _transport;
      _transport = null;
      if (t != null) unawaited(t.close().catchError((Object _) {}));
      for (final c in _pending.values) {
        if (!c.isCompleted) c.completeError(DisconnectedException(reason));
      }
      _pending.clear();
      if (!_running) break;

      if (reason != null && !reason.shouldReconnect) {
        _running = false;
        _setState(Stopped(reason, text));
        return;
      }
      if (wasConnected) attempt = 0;
      attempt++;
      var delay = reason == CloseReason.reconnect
          ? Duration(milliseconds: _random.nextInt(1000))
          : backoff.delay(attempt, _random);
      final refused = error;
      if (refused is HandshakeRefused && const {null, 426, 429, 503}.contains(refused.status)) {
        try {
          await _askGateway();
        } on SailException catch (e) {
          error = e;
        }
        if (!_running) break;
      }
      // Of the gateway, or of ward behind it when the token was refreshed.
      if (error is UpgradeRequiredException) {
        _running = false;
        _setState(Outdated(error));
        return;
      }
      if (error is SailException) {
        if (error.retryAfter case final wait? when wait > delay) delay = wait;
      }
      _wake = Completer<void>();
      _setState(Waiting(delay, attempt, reason: reason, error: error));
      await Future.any([Future<void>.delayed(delay), _wake!.future]);
      _wake = null;
    }
  }

  /// Asks the gateway with an ordinary request what a WebSocket handshake
  /// cannot tell: whether the app is too old, or too eager. Throws what the
  /// gateway says; no answer, or one of pier's own, says nothing.
  Future<void> _askGateway() async {
    final info = client;
    if (info == null || (!uri.isScheme('ws') && !uri.isScheme('wss'))) return;
    final own = _http == null ? http.Client() : null;
    final gateway = ServiceHttp(
      baseUrl: uri.replace(scheme: uri.isScheme('ws') ? 'http' : 'https'),
      client: (_http ?? own)!,
      info: info,
      upgrades: upgrades,
    );
    final http.Response res;
    try {
      res = await gateway.send('GET', '').timeout(requestTimeout);
    } on Exception {
      return; // Offline, or a page that may not read the answer.
    } finally {
      own?.close();
    }
    if (res.statusCode == 426 || res.statusCode == 429 || res.statusCode == 503) {
      try {
        gateway.decode(res);
      } on SailException catch (e) {
        // pier itself answers 426 to a request that is no handshake.
        if (res.statusCode != 426 || e is UpgradeRequiredException) rethrow;
      }
    }
  }

  /// Runs one connection to its end and returns pier's close reason, if it
  /// sent one.
  Future<(CloseReason?, String)> _session() async {
    final token = await _token();
    final websocket = uri.isScheme('ws') || uri.isScheme('wss');
    final t = await _connector(websocket ? client?.handshake(uri) ?? uri : uri);
    if (!_running) {
      unawaited(t.close().catchError((Object _) {}));
      throw const DisconnectedException();
    }
    _transport = t;
    final frames = StreamIterator(t.frames);
    try {
      _send(t, Frame(FrameKind.auth, id: _id(), payload: _utf8(token.value)));
      if (!await frames.moveNext().timeout(requestTimeout)) {
        throw const DisconnectedException();
      }
      final first = frames.current;
      if (first.kind == FrameKind.close) return parseClose(first.payload);
      if (first.kind != FrameKind.authOK) {
        throw FrameFormatException('expected AuthOK, got $first');
      }
      final welcome = Welcome.parse(first.payload);
      _setState(Connected(welcome));
      if (!_asked) {
        // An admitted handshake does not tell of an available update.
        _asked = true;
        unawaited(_askGateway().catchError((Object _) {}));
      }
      _startPinger(t, welcome.idleTimeout);
      _scheduleRefresh(token.expires);
      if (_background) {
        _send(
          t,
          Frame(FrameKind.request, command: commandSetBackground, payload: Uint8List.fromList([1])),
        );
      }
      while (await frames.moveNext()) {
        final f = frames.current;
        switch (f.kind) {
          case FrameKind.response:
            _pending.remove(f.id)?.complete(f);
          case FrameKind.push:
            _pushes.add(f);
          case FrameKind.close:
            return parseClose(f.payload);
          default:
            // Pongs and kinds sail does not know.
            break;
        }
      }
      return (null, '');
    } finally {
      await frames.cancel();
    }
  }

  void _startPinger(Transport t, Duration idle) {
    final every = idle ~/ 3;
    _lastSent = DateTime.now();
    _pinger = Timer.periodic(every ~/ 4, (_) {
      if (DateTime.now().difference(_lastSent) >= every) {
        _send(t, Frame(FrameKind.ping, id: _id()));
      }
    });
  }

  void _scheduleRefresh(DateTime? expires) {
    _refresher?.cancel();
    if (expires == null) return;
    var wait = expires.difference(DateTime.now()) - refreshBefore;
    if (wait.isNegative) wait = Duration.zero;
    _refresher = Timer(wait, () async {
      try {
        await refreshToken();
      } on Object {
        // Retry once, halfway to the expiry; pier closes the connection as
        // expired otherwise, and sail reconnects with a fresh token.
        final left = expires.difference(DateTime.now());
        if (left > const Duration(seconds: 2)) {
          _refresher = Timer(left ~/ 2, () => unawaited(refreshToken().catchError((Object _) {})));
        }
      }
    });
  }

  void _stopTimers() {
    _pinger?.cancel();
    _refresher?.cancel();
  }
}

Uint8List _utf8(String s) => utf8.encode(s);
