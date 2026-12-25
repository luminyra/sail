import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:math';

import 'package:http/http.dart' as http;

import '../client_info.dart';
import '../connection.dart';
import '../errors.dart';
import '../service_http.dart';
import '../session.dart';
import '../upgrades.dart';
import '../watch.dart';

/// The feature flags of one user, as mast evaluated them. Flags that mast
/// does not name, those of the server alone and those that an operator
/// killed among them, have the app's own default.
class FlagSnapshot {
  /// Creates a snapshot of [flags], by key.
  const FlagSnapshot({this.releaseVersion = 0, this.etag = '', this.flags = const {}});

  /// Decodes mast's JSON, or that of [toJson].
  factory FlagSnapshot.fromJson(Map<String, Object?> j) => FlagSnapshot(
    releaseVersion: (j['release_version'] as num?)?.toInt() ?? 0,
    etag: j['etag'] as String? ?? '',
    flags: {
      for (final e in (j['flags'] as Map<String, Object?>? ?? const {}).entries)
        if (e.value case final Map<String, Object?> f)
          e.key: Flag(f['value'], f['variant'] as String? ?? ''),
    },
  );

  /// The release of the flags that this is from.
  final int releaseVersion;

  /// Names the snapshot, so that mast sends it again only when it changed.
  final String etag;

  /// The flags, by key.
  final Map<String, Flag> flags;

  /// The JSON form, to keep for a start without a network.
  Map<String, Object?> toJson() => {
    'release_version': releaseVersion,
    'etag': etag,
    'flags': {
      for (final e in flags.entries) e.key: {'value': e.value.value, 'variant': e.value.variant},
    },
  };

  /// Whether the switch [key] is on.
  bool isOn(String key, {bool fallback = false}) => value(key, fallback);

  /// The value of [key], or [fallback] when mast does not name the flag or
  /// gives it a value of another type.
  T value<T extends Object>(String key, T fallback) {
    final v = flags[key]?.value;
    if (v is T) return v;
    if (v is num && fallback is double) return v.toDouble() as T;
    return fallback;
  }

  /// The name of the variant of [key], or empty.
  String variant(String key) => flags[key]?.variant ?? '';
}

/// A flag as evaluated for a user.
class Flag {
  /// Creates a flag.
  const Flag(this.value, [this.variant = '']);

  /// A boolean, number, string, list or map.
  final Object? value;

  /// The name of the variant that was served.
  final String variant;
}

/// Something that happened in the app, for mast.
class MastEvent {
  /// Creates an event called [name].
  const MastEvent(
    this.name, {
    this.eventId = '',
    this.subjectId = '',
    this.anonymousId = '',
    this.value,
    this.properties = const {},
    this.occurred,
  });

  /// What happened, such as `checkout.finished`.
  final String name;

  /// Names the event, so that mast counts it once however often it arrives.
  final String eventId;

  /// The signed-in user, whose access token the event is sent with, or empty
  /// for one from before anybody signed in.
  final String subjectId;

  /// The installation, for a user who is not signed in.
  final String anonymousId;

  /// A number to measure, such as an amount.
  final double? value;

  /// More about it. mast hides credentials and personal data in them before
  /// it stores them, but better do not send any.
  final Map<String, Object?> properties;

  /// When it happened.
  final DateTime? occurred;

  MastEvent _of(String user) => MastEvent(
    name,
    eventId: eventId,
    subjectId: user,
    anonymousId: anonymousId,
    value: value,
    properties: properties,
    occurred: occurred,
  );

  Map<String, Object?> _toJson(String env) => {
    'name': name,
    'env': env,
    if (eventId.isNotEmpty) 'event_id': eventId,
    if (subjectId.isNotEmpty) 'subject_id': subjectId,
    if (anonymousId.isNotEmpty) 'anonymous_id': anonymousId,
    'value': ?value,
    if (properties.isNotEmpty) 'properties': properties,
    'occurred_at': ?occurred?.toUtc().toIso8601String(),
  };
}

/// What mast did with a batch of events.
class IngestResult {
  /// Creates a result.
  const IngestResult({
    this.accepted = 0,
    this.deduplicated = 0,
    this.rejected = 0,
    this.errors = const [],
  });

  /// Events that are stored.
  final int accepted;

  /// Events that mast had already.
  final int deduplicated;

  /// Events that mast refused, such as for not fitting their schema.
  final int rejected;

  /// Why, one text for each.
  final List<String> errors;
}

/// mast's edge API for apps: the feature flags of the user, and events in
/// batches, which measure experiments and what the app does. It works with
/// and without a signed-in user.
class MastClient {
  /// Creates a client of mast at [baseUrl], such as
  /// `https://api.example.com/mast`, for the app [appId] in [env].
  ///
  /// [token] returns the signed-in user's access token, or null when nobody
  /// is signed in. [user] names that user without a network, for events while
  /// no token can be had. [anonymousId] stands for the installation until then: a
  /// random ID that the app makes once and keeps. [client] is the platform
  /// and version that flags may target; whether the gateway hears of them in
  /// its own headers is for [tellGateway].
  MastClient({
    required this.baseUrl,
    required this.appId,
    this.env = 'prod',
    this.token,
    this.user,
    Reauthenticate? reauthenticate,
    this.connection,
    this.anonymousId = '',
    this.client,
    bool tellGateway = false,
    this.pollInterval = const Duration(minutes: 5),
    this.flushInterval = const Duration(seconds: 10),
    this.flushSize = 50,
    this.maxQueue = 1000,
    http.Client? httpClient,
    Upgrades? upgrades,
    Random? random,
  }) : _random = random ?? Random.secure() {
    final (get, renew) = (token, reauthenticate);
    _http = ServiceHttp(
      baseUrl: baseUrl,
      client: httpClient ?? http.Client(),
      token: get == null ? null : () => _watched(get),
      reauthenticate: renew == null ? null : () => _watched(renew),
      info: tellGateway ? client : null,
      upgrades: upgrades,
    );
  }

  /// mast's HTTP address.
  final Uri baseUrl;

  /// The ward app.
  final String appId;

  /// The environment whose flags are served, such as `prod`.
  final String env;

  /// The signed-in user's access token, or null.
  final Future<AccessToken?> Function()? token;

  /// The signed-in user's ID as the device knows it, or null. Without it, an
  /// event that comes while [token] fails is of whoever the next token is of.
  final String? Function()? user;

  /// pier, whose connects make [watchFlags] ask again.
  final PierConnection? connection;

  /// Stands for the installation while nobody is signed in.
  final String anonymousId;

  /// The platform and version that flags may target.
  final ClientInfo? client;

  /// How often [watchFlags] asks mast.
  final Duration pollInterval;

  /// How long an event waits for others before it is sent.
  final Duration flushInterval;

  /// How many events are sent at once without waiting.
  final int flushSize;

  /// How many events wait at most, those of users who signed out among them;
  /// beyond it the oldest go.
  final int maxQueue;

  /// The most events that mast takes in one call.
  static const maxBatch = 500;

  /// mast reads 1 MiB; the rest is for what surrounds the events.
  static const _maxBytes = 1000 * 1000;

  /// The name of the events that [exposure] sends.
  static const exposureEvent = r'$mast.exposure';

  late final ServiceHttp _http;
  final Random _random;
  final _watches = Watches();
  final _queue = Queue<MastEvent>();

  /// The events of a signed-in user whom nothing named yet.
  final _unnamed = Set<MastEvent>.identity();
  final _exposed = <String>{};

  /// Those of users go with a token and all others without, so that what
  /// fails for one says nothing of the other.
  final _users = _Lane(), _nobodys = _Lane();

  /// Does not jump when the device's clock is set.
  final _clock = Stopwatch()..start();
  Timer? _timer;
  Duration _wakesAt = Duration.zero;
  Future<IngestResult>? _flushing;

  /// Whether the flush under way is to try again what failed a moment ago.
  bool _all = false;

  /// What failed in the flush under way, and is not tried again in it unless
  /// [flush] is called meanwhile.
  final _failed = <_Lane, (Object, StackTrace)>{};
  bool _closed = false;

  /// The last failure to have a token, which says nothing of the events.
  Object? _noToken;

  Future<T> _watched<T>(Future<T> Function() get) async {
    try {
      return await get();
    } on Object catch (e) {
      _noToken = e;
      rethrow;
    }
  }

  /// The flags as last read, for code that cannot wait; without any before
  /// the first [getFlags], so every flag has its fallback. Set it to a
  /// snapshot that the app kept.
  FlagSnapshot flags = const FlagSnapshot();

  /// How many events wait to be sent.
  int get queued => _queue.length;

  /// Reads the user's flags. mast answers without them when they are those
  /// of [flags].
  Future<FlagSnapshot> getFlags() async {
    final known = flags;
    final info = client;
    final res = await _http.send(
      'GET',
      '/v1/edge/apps/${segment(appId)}/envs/${segment(env)}/snapshot',
      headers: {
        if (known.etag.isNotEmpty) 'If-None-Match': known.etag,
        if (anonymousId.isNotEmpty) 'X-Anonymous-Id': anonymousId,
        if (info != null && info.platform.isNotEmpty) 'X-Platform': info.platform,
        if (info != null && info.version.isNotEmpty) 'X-Client-Version': info.version,
      },
    );
    if (res.statusCode == 304) return known;
    return flags = FlagSnapshot.fromJson(_http.decode(res));
  }

  /// The user's flags: now, then each time they are found changed. mast
  /// does not push, so sail asks when pier connects, on [refetch] and every
  /// [pollInterval], which costs little while nothing changed.
  Stream<FlagSnapshot> watchFlags() => Watch<FlagSnapshot, Never>(
    _watches,
    connection: connection,
    pollInterval: pollInterval,
    fetch: getFlags,
    equals: (a, b) => a.etag == b.etag && a.releaseVersion == b.releaseVersion,
  ).stream;

  /// Makes every watch ask mast now, as after signing in, and sends the
  /// events that waited for the user.
  void refetch() {
    _watches.refetch();
    if (_queue.isNotEmpty) unawaited(flush().then<void>((_) {}, onError: (Object _) {}));
  }

  /// Notes that something happened, and sends it with the next batch:
  /// after [flushInterval], or once [flushSize] events wait. It is for the
  /// user who is signed in now, and waits for them when another is by then.
  ///
  /// [value] and [properties] are read at once, and must be JSON: a number
  /// that is finite, and strings, numbers, booleans, lists and maps, or
  /// objects with a `toJson`. With anything else, such as a [DateTime], it
  /// fails with an [ArgumentError] and nothing waits. After [close] it does
  /// nothing.
  Future<void> track(
    String name, {
    double? value,
    Map<String, Object?> properties = const {},
  }) async {
    final occurred = DateTime.now();
    if (value != null && !value.isFinite) {
      throw ArgumentError.value(value, 'value', 'must be finite');
    }
    final Map<String, Object?> read;
    try {
      // Read now: one that cannot be encoded would hold up all others, and
      // the app may change them until they are sent.
      read = jsonDecode(jsonEncode(properties)) as Map<String, Object?>;
    } on JsonUnsupportedObjectError catch (e) {
      throw ArgumentError.value(properties, 'properties', 'cannot be sent as JSON: $e');
    }
    final user = await _user();
    if (_closed) return;
    if (user != null && user.isEmpty && anonymousId.isEmpty) {
      throw StateError('mast needs a signed-in user or an anonymousId');
    }
    final event = MastEvent(
      name,
      eventId: randomId(_random),
      subjectId: user ?? '',
      anonymousId: anonymousId,
      value: value,
      properties: read,
      occurred: occurred,
    );
    if (user == null) {
      _unnamed.add(event);
    } else {
      _users.serve(user);
    }
    _queue.add(event);
    while (_queue.length > maxQueue) {
      _unnamed.remove(_queue.removeFirst());
    }
    final lane = _laneOf(event);
    final ready = _queue.where((e) => _laneOf(e) == lane && e.subjectId == event.subjectId).length;
    if (ready >= flushSize && lane.failures == 0) {
      unawaited(_flushOnce().then<void>((_) {}, onError: (Object _) {}));
    } else {
      final left = _left(lane);
      _wake(left > flushInterval ? left : flushInterval);
    }
  }

  /// Notes that the user met the variant of [key] in [flags], which is what
  /// an experiment counts: call it where the app shows it, not where it
  /// reads the flags. Sent once per user, flag and variant while the app
  /// runs; a flag that mast did not serve has nothing to count.
  Future<void> exposure(String key) async {
    final variant = flags.variant(key);
    if (variant.isEmpty) return;
    final once = '${await _user() ?? '?'}/$key/$variant';
    if (!_exposed.add(once)) return;
    await track(exposureEvent, properties: {'flag': key, 'variant': variant});
  }

  /// The signed-in user, empty when nobody is, or null when somebody is but
  /// their token cannot be had and [user] is not set. That is not nobody.
  Future<String?> _user() async {
    if (user case final known?) return known() ?? '';
    try {
      return _subject(await token?.call());
    } on Exception {
      return null;
    }
  }

  static String _subject(AccessToken? t) => t == null ? '' : subjectOf(t.value) ?? '';

  /// [_users] for an event of a user, whether or not they are named yet.
  _Lane _laneOf(MastEvent e) => e.subjectId.isEmpty && !_unnamed.contains(e) ? _nobodys : _users;

  /// Whether any event of [lane] may go now, as far as is known without a
  /// token.
  bool _waiting(_Lane lane) {
    final known = user;
    final id = known?.call();
    return _queue.any(
      (e) => _laneOf(e) == lane && (e.subjectId.isEmpty || known == null || e.subjectId == id),
    );
  }

  /// How long [lane] is left alone after a failure.
  Duration _left(_Lane lane) {
    final left = lane.until - _clock.elapsed;
    return left.isNegative ? Duration.zero : left;
  }

  /// Sends what waits after [wait], or before if that was the plan.
  void _wake(Duration wait) {
    if (_closed) return;
    final at = _clock.elapsed + wait;
    if (_timer != null && _wakesAt <= at) return;
    _timer?.cancel();
    _wakesAt = at;
    // Whole milliseconds are all that timers know: rounded down, it would
    // tick too early, over and over.
    _timer = Timer(Duration(milliseconds: (wait.inMicroseconds / 1000).ceil()), _tick);
  }

  void _tick() {
    _timer = null;
    unawaited(_flushOnce().then<void>((_) {}, onError: (Object _) {}));
  }

  /// Sends the events that wait, such as when the app goes to the
  /// background: those of the signed-in user, and those from before anybody
  /// signed in. Those of another user stay until that user signs in again. A
  /// failure that may pass keeps them all, to be sent again later, and so does
  /// a token that cannot be had; each counts once in mast all the same.
  ///
  /// The user's events and nobody's go apart, and one that fails does not
  /// hold up the other: it fails with the first error once both were tried.
  /// When a flush is under way it joins that one, which then tries again what
  /// failed in it before. After [close] it does nothing.
  Future<IngestResult> flush() {
    _all = true;
    _failed.clear();
    return _flushOnce();
  }

  /// [flush], but what failed is left alone for as long as it should be.
  Future<IngestResult> _flushOnce() {
    if (_flushing case final joined?) return joined;
    final done = Completer<IngestResult>();
    _flushing = done.future;
    done.complete(_flush());
    return done.future;
  }

  Future<IngestResult> _flush() async {
    try {
      return await _sendAll();
    } finally {
      // Not later: whoever joined a flush that has looked at everything
      // would wait for nothing.
      _flushing = null;
      _all = false;
      _failed.clear();
    }
  }

  Future<IngestResult> _sendAll() async {
    _timer?.cancel();
    _timer = null;
    var total = const IngestResult();
    final idle = <_Lane>{};
    while (!_closed) {
      if (user?.call() case final known?) _users.serve(known);
      // The user's first: on signing out there is little time, and nobody's
      // can go later as well.
      final lane = [_users, _nobodys]
          .where((l) => !_failed.containsKey(l) && !idle.contains(l))
          .where((l) => (_all || _left(l) == Duration.zero) && _waiting(l))
          .firstOrNull;
      if (lane == null) break;
      var batch = const <MastEvent>[];
      var turn = lane.turn;
      try {
        var user = '';
        if (lane == _users) {
          // Asked for each time: the user may have changed meanwhile.
          user = _subject(await token?.call());
          if (user.isNotEmpty) _name(user);
          _users.serve(user);
          turn = lane.turn;
        }
        batch = _nextBatch(lane, user);
        if (batch.isEmpty) {
          idle.add(lane); // The rest is of others.
          continue;
        }
        total = _sum(total, await _send(batch));
        _drop(batch);
        lane.reset(); // Also right for a new user: nothing of theirs failed yet.
      } on Object catch (e, s) {
        final refused =
            e is SailException &&
            !e.isTransient &&
            e.kind != ErrorKind.unauthenticated &&
            !identical(e, _noToken);
        if (batch.isNotEmpty && refused) _drop(batch); // mast will never take them.
        _failed[lane] = (e, s);
        if (lane.turn != turn) {
          // It says nothing of the user who is here by now.
        } else if (batch.isNotEmpty && refused) {
          lane.until = _clock.elapsed + flushInterval;
        } else {
          lane.failures = min(lane.failures + 1, 6);
          final asked = e is SailException ? e.retryAfter : null;
          lane.until = _clock.elapsed + (asked ?? flushInterval * (1 << lane.failures));
        }
      }
      idle.clear(); // More may have come while that was sent.
    }
    for (final lane in [_users, _nobodys]) {
      // It failed, or was left alone, though its time may be up by now.
      if (!idle.contains(lane) && _waiting(lane)) _wake(_left(lane));
    }
    // Whether the users of the others are back costs no request to see.
    if (_queue.isNotEmpty) _wake(pollInterval);
    if (_failed.values.firstOrNull case (final e, final s)?) Error.throwWithStackTrace(e, s);
    return total;
  }

  /// Makes the events that nobody was named for those of [user].
  void _name(String user) {
    if (_unnamed.isEmpty) return;
    final all = _queue.toList();
    _queue.clear();
    for (final e in all) {
      _queue.add(_unnamed.contains(e) ? e._of(user) : e);
    }
    _unnamed.clear();
  }

  /// The oldest events of [lane] that are of [user] and fit in one call, one
  /// at least when there is any.
  List<MastEvent> _nextBatch(_Lane lane, String user) {
    final batch = <MastEvent>[];
    var bytes = 0;
    for (final e in _queue) {
      if (_laneOf(e) != lane || _unnamed.contains(e) || e.subjectId != user) continue;
      bytes += utf8.encode(jsonEncode(e._toJson(env))).length + 1;
      if (batch.length == maxBatch || batch.isNotEmpty && bytes > _maxBytes) break;
      batch.add(e);
    }
    return batch;
  }

  void _drop(List<MastEvent> batch) {
    // Some may have gone already, for want of room.
    final sent = Set<MastEvent>.identity()..addAll(batch);
    _queue.removeWhere(sent.contains);
  }

  /// Sends [events] now, at most [maxBatch] and 1 MiB, and returns what mast
  /// did with them. Events of the signed-in user go with the access token, and
  /// those without a [MastEvent.subjectId] without. Events of anybody else
  /// cannot be sent: mast takes a user's events with that user's token alone.
  /// Then, and when no token can be had, nothing is sent and it fails.
  Future<IngestResult> send(List<MastEvent> events) async {
    final user = _subject(await token?.call());
    if (events.any((e) => e.subjectId.isNotEmpty && e.subjectId != user)) {
      throw ArgumentError.value(events, 'events', 'some are of a user who is not signed in');
    }
    var total = const IngestResult();
    for (final batch in [
      [
        for (final e in events)
          if (e.subjectId.isNotEmpty) e,
      ],
      [
        for (final e in events)
          if (e.subjectId.isEmpty) e,
      ],
    ]) {
      if (batch.isNotEmpty) total = _sum(total, await _send(batch));
    }
    return total;
  }

  /// Sends [batch], all of one user or all of nobody.
  Future<IngestResult> _send(List<MastEvent> batch) async {
    final user = batch.first.subjectId;
    final j = _http.decode(
      await _http.send(
        'POST',
        '/v1/edge/apps/${segment(appId)}/events',
        anonymous: user.isEmpty,
        // Another may have signed in since, whose events mast would refuse
        // these as.
        allow: (t) => _subject(t) == user,
        body: {
          'sent_at': DateTime.now().toUtc().toIso8601String(),
          'events': [for (final e in batch) e._toJson(env)],
        },
      ),
    );
    int count(String k) => (j[k] as num?)?.toInt() ?? 0;
    return IngestResult(
      accepted: count('accepted'),
      deduplicated: count('deduplicated'),
      rejected: count('rejected'),
      errors: [
        if (j['errors'] case final List<Object?> list)
          for (final e in list) '$e',
      ],
    );
  }

  static IngestResult _sum(IngestResult a, IngestResult b) => IngestResult(
    accepted: a.accepted + b.accepted,
    deduplicated: a.deduplicated + b.deduplicated,
    rejected: a.rejected + b.rejected,
    errors: [...a.errors, ...b.errors],
  );

  /// Forgets the user's flags and ends the watches, as on signing out.
  /// Events that wait stay, for when the user they are of signs in again.
  Future<void> reset() async {
    await _watches.close();
    flags = const FlagSnapshot();
    _exposed.clear();
    _users.leave(); // Of the token that is gone.
  }

  /// Sends what can be sent of what waits, ends the watches and closes the
  /// HTTP client, whatever fails before. The rest is lost.
  Future<void> close() async {
    try {
      await _watches.close();
      await flush();
    } on Object {
      // Lost with the client.
    } finally {
      _closed = true;
      _timer?.cancel();
      _http.close();
    }
  }
}

/// Events that go or fail together.
class _Lane {
  /// How often they failed in a row.
  int failures = 0;

  /// When to try again.
  Duration until = Duration.zero;

  /// Counts the users that it was of, so that what fails for one is not held
  /// against the next.
  int turn = 0;
  String _user = '';

  /// Makes it that of [user], unless nobody is signed in: who comes back has
  /// failed as often as before.
  void serve(String user) {
    if (user.isEmpty || user == _user) return;
    leave();
    _user = user;
  }

  /// Forgets whose it was.
  void leave() {
    turn++;
    _user = '';
    reset();
  }

  void reset() {
    failures = 0;
    until = Duration.zero;
  }
}
