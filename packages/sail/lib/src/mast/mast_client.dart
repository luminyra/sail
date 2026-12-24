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

  /// The signed-in user. mast takes the user of the access token instead
  /// when the event is sent with one.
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
  /// is signed in. [anonymousId] stands for the installation until then: a
  /// random ID that the app makes once and keeps. [client] is the platform
  /// and version that flags may target; whether the gateway hears of them in
  /// its own headers is for [tellGateway].
  MastClient({
    required this.baseUrl,
    required this.appId,
    this.env = 'prod',
    this.token,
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
  }) : _http = ServiceHttp(
         baseUrl: baseUrl,
         client: httpClient ?? http.Client(),
         token: token,
         reauthenticate: reauthenticate,
         info: tellGateway ? client : null,
         upgrades: upgrades,
       ),
       _random = random ?? Random.secure();

  /// mast's HTTP address.
  final Uri baseUrl;

  /// The ward app.
  final String appId;

  /// The environment whose flags are served, such as `prod`.
  final String env;

  /// The signed-in user's access token, or null.
  final Future<AccessToken?> Function()? token;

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

  /// How many events wait at most; beyond it the oldest go.
  final int maxQueue;

  /// The most events that mast takes in one call.
  static const maxBatch = 500;

  /// mast reads 1 MiB; the rest is for what surrounds the events.
  static const _maxBytes = 1000 * 1000;

  /// The name of the events that [exposure] sends.
  static const exposureEvent = r'$mast.exposure';

  final ServiceHttp _http;
  final Random _random;
  final _watches = Watches();
  final _queue = Queue<MastEvent>();
  final _exposed = <String>{};
  Timer? _timer;
  int _failures = 0;
  Future<IngestResult>? _flushing;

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

  /// Makes every watch ask mast now, as after signing in.
  void refetch() => _watches.refetch();

  /// Notes that something happened, and sends it with the next batch:
  /// after [flushInterval], or once [flushSize] events wait. It is for the
  /// user who is signed in now, whoever is when it is sent.
  Future<void> track(
    String name, {
    double? value,
    Map<String, Object?> properties = const {},
  }) async {
    final occurred = DateTime.now();
    final user = await _user();
    if (user.isEmpty && anonymousId.isEmpty) {
      throw StateError('mast needs a signed-in user or an anonymousId');
    }
    _queue.add(
      MastEvent(
        name,
        eventId: randomId(_random),
        subjectId: user,
        anonymousId: anonymousId,
        value: value,
        properties: properties,
        occurred: occurred,
      ),
    );
    while (_queue.length > maxQueue) {
      _queue.removeFirst();
    }
    if (_queue.length >= flushSize && _failures == 0) {
      unawaited(flush().then<void>((_) {}, onError: (Object _) {}));
    } else {
      _timer ??= Timer(flushInterval, _tick);
    }
  }

  /// Notes that the user met the variant of [key] in [flags], which is what
  /// an experiment counts: call it where the app shows it, not where it
  /// reads the flags. Sent once per user, flag and variant while the app
  /// runs; a flag that mast did not serve has nothing to count.
  Future<void> exposure(String key) async {
    final variant = flags.variant(key);
    if (variant.isEmpty) return;
    final once = '${await _user()}/$key/$variant';
    if (!_exposed.add(once)) return;
    await track(exposureEvent, properties: {'flag': key, 'variant': variant});
  }

  /// The signed-in user, without waiting for a network.
  Future<String> _user() async {
    try {
      final t = await token?.call();
      return t == null ? '' : subjectOf(t.value) ?? '';
    } on SailException {
      return '';
    }
  }

  void _tick() {
    _timer = null;
    unawaited(flush().then<void>((_) {}, onError: (Object _) {}));
  }

  /// Sends the events that wait, such as when the app goes to the
  /// background. A failure that may pass keeps them, to be sent again later;
  /// each counts once in mast all the same.
  Future<IngestResult> flush() => _flushing ??= _flush().whenComplete(() => _flushing = null);

  Future<IngestResult> _flush() async {
    _timer?.cancel();
    _timer = null;
    var total = const IngestResult();
    while (_queue.isNotEmpty) {
      final batch = _nextBatch();
      try {
        final r = await send(batch);
        total = IngestResult(
          accepted: total.accepted + r.accepted,
          deduplicated: total.deduplicated + r.deduplicated,
          rejected: total.rejected + r.rejected,
          errors: [...total.errors, ...r.errors],
        );
        _failures = 0;
      } on Exception catch (e) {
        if (e is SailException && !e.isTransient && e.kind != ErrorKind.unauthenticated) {
          _drop(batch); // mast will never take them.
          rethrow;
        }
        _failures = min(_failures + 1, 6);
        final asked = e is SailException ? e.retryAfter : null;
        _timer?.cancel();
        _timer = Timer(asked ?? flushInterval * (1 << _failures), _tick);
        rethrow;
      }
      _drop(batch);
    }
    return total;
  }

  /// The oldest events that fit in one call, one at least.
  List<MastEvent> _nextBatch() {
    final batch = <MastEvent>[];
    var bytes = 0;
    for (final e in _queue) {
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
  /// did with them. Events of the signed-in user go with the access token;
  /// others, such as those of a user who has signed out, without, since
  /// mast would take the token's user for theirs.
  Future<IngestResult> send(List<MastEvent> events) async {
    final user = await _user();
    final mine = [
      for (final e in events)
        if (e.subjectId == user) e,
    ];
    final others = [
      for (final e in events)
        if (e.subjectId != user) e,
    ];
    var total = const IngestResult();
    for (final (batch, anonymous) in [(mine, user.isEmpty), (others, true)]) {
      if (batch.isEmpty) continue;
      final j = _http.decode(
        await _http.send(
          'POST',
          '/v1/edge/apps/${segment(appId)}/events',
          anonymous: anonymous,
          body: {
            'sent_at': DateTime.now().toUtc().toIso8601String(),
            'events': [for (final e in batch) e._toJson(env)],
          },
        ),
      );
      int count(String k) => (j[k] as num?)?.toInt() ?? 0;
      total = IngestResult(
        accepted: total.accepted + count('accepted'),
        deduplicated: total.deduplicated + count('deduplicated'),
        rejected: total.rejected + count('rejected'),
        errors: [
          ...total.errors,
          if (j['errors'] case final List<Object?> list)
            for (final e in list) '$e',
        ],
      );
    }
    return total;
  }

  /// Forgets the user's flags and ends the watches, as on signing out.
  /// Events that wait are sent for the user they are of.
  Future<void> reset() async {
    await _watches.close();
    flags = const FlagSnapshot();
    _exposed.clear();
  }

  /// Sends what waits, ends the watches and closes the HTTP client.
  Future<void> close() async {
    await _watches.close();
    try {
      await flush();
    } on Exception {
      // Lost with the client.
    }
    _timer?.cancel();
    _http.close();
  }
}
