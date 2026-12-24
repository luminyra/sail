import 'dart:async';
import 'dart:math';

import 'connection.dart';
import 'errors.dart';

/// The watches of one client, to read again or end together.
class Watches {
  final _all = <Watch<Object, Object?>>{};

  /// Reads the state of every watch again.
  void refetch() {
    for (final w in [..._all]) {
      w.refetch();
    }
  }

  /// Ends every watch.
  Future<void> close() async {
    for (final w in [..._all]) {
      await w.close();
    }
  }
}

/// Follows one piece of a service's state [T]: reads it, applies the
/// service's pushes [P], and reads it again on each connect to pier, on
/// [refetch], and every [pollInterval] while a change may go untold: while
/// pier is not connected, or always without pushes.
class Watch<T extends Object, P> {
  /// Creates the watch, which starts when [stream] is listened to.
  Watch(
    this._watches, {
    required this.connection,
    required this.pollInterval,
    required this.fetch,
    this.pushes,
    this.extract,
    this.merge,
    this.isFinal,
    bool Function(T, T)? equals,
  }) : _equals = equals ?? ((a, b) => a == b) {
    _out = StreamController<T>(onListen: _start, onCancel: close);
  }

  final Watches _watches;

  /// pier, if the client has a socket.
  final PierConnection? connection;

  /// How often to read the state while a change may go untold.
  final Duration pollInterval;

  /// Reads the state.
  final Future<T> Function() fetch;

  /// The service's pushes, or null when it sends none.
  final Stream<P>? pushes;

  /// The state after a push, or null when the push does not change it.
  final T? Function(T? current, P push)? extract;

  /// The state to tell after [next], or null when it is older.
  final T? Function(T? last, T next)? merge;

  /// Whether nothing follows a state.
  final bool Function(T)? isFinal;
  final bool Function(T, T) _equals;

  late final StreamController<T> _out;
  StreamSubscription<P>? _pushSub;
  StreamSubscription<PierState>? _stateSub;
  Timer? _poll;
  Timer? _retry;
  int _failures = 0;
  T? _last;
  bool _fetching = false;
  bool _again = false;
  bool _closed = false;
  int _pushes = 0;

  /// The state now, then each time it changes.
  Stream<T> get stream => _out.stream;

  void _start() {
    _watches._all.add(this);
    final c = connection;
    _pushSub = pushes?.listen(_onPush);
    if (c != null) {
      _stateSub = c.states.listen((s) {
        if (s is Connected) {
          if (pushes != null) _stopPolling();
          refetch();
        } else {
          _startPolling();
        }
      });
    }
    if (c == null || !c.isConnected || pushes == null) _startPolling();
    refetch();
  }

  void _startPolling() {
    if (_closed) return;
    _poll ??= Timer.periodic(pollInterval, (_) {
      // A server that asked to wait is asked again by _retry alone.
      if (_retry == null) refetch();
    });
  }

  void _stopPolling() {
    _poll?.cancel();
    _poll = null;
  }

  /// Reads the state again now.
  void refetch() {
    if (_closed) return;
    if (_fetching) {
      _again = true;
      return;
    }
    unawaited(_fetchLoop());
  }

  Future<void> _fetchLoop() async {
    _fetching = true;
    _retry?.cancel();
    _retry = null;
    try {
      do {
        _again = false;
        final pushesBefore = _pushes;
        try {
          final v = await fetch();
          _failures = 0;
          if (_closed) return;
          // A push landed while reading: the read may be older. Read again.
          if (_pushes != pushesBefore) {
            _again = true;
            continue;
          }
          _emit(v);
        } on Object catch (e, st) {
          if (_closed) return;
          final passing = e is! SailException || e.isTransient;
          if (_last == null || !passing) _out.addError(e, st);
          if (passing) {
            _again = false;
            _retryLater(e is SailException ? e.retryAfter : null);
          }
        }
      } while (_again && !_closed);
    } finally {
      _fetching = false;
    }
  }

  /// Reads again after a failure that may pass: when the server said, or
  /// after 2, 4, … seconds up to [pollInterval].
  void _retryLater(Duration? asked) {
    _failures = min(_failures + 1, 16);
    var wait = asked ?? Duration(seconds: 1 << _failures);
    if (asked == null && wait > pollInterval) wait = pollInterval;
    _retry = Timer(wait, () {
      _retry = null;
      refetch();
    });
  }

  void _onPush(P p) {
    if (_closed) return;
    final v = extract!(_last, p);
    if (v == null) return;
    _pushes++;
    _emit(v);
  }

  void _emit(T v) {
    final m = merge == null ? v : merge!(_last, v);
    if (m == null) return;
    final last = _last;
    if (last != null && _equals(last, m)) return;
    _last = m;
    _out.add(m);
    if (isFinal?.call(m) ?? false) unawaited(close());
  }

  /// Ends the watch.
  Future<void> close() async {
    if (_closed) return;
    _closed = true;
    _watches._all.remove(this);
    _stopPolling();
    _retry?.cancel();
    await _pushSub?.cancel();
    await _stateSub?.cancel();
    await _out.close();
  }
}

/// Walks a paged list, asking [list] for one page after the other. [split]
/// returns a page's items and the token of the next page, empty after the
/// last.
Stream<T> pages<R, T>(
  Future<R> Function(String token) list,
  (Iterable<T>, String) Function(R) split,
) async* {
  var token = '';
  do {
    final (items, next) = split(await list(token));
    yield* Stream.fromIterable(items);
    token = next;
  } while (token.isNotEmpty);
}

/// 32 random hex digits, for IDs that make a retry harmless.
String randomId(Random random) =>
    List.generate(16, (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0')).join();
