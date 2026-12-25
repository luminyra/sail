import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:sail/sail.dart';

/// The newest items of the user's inbox at bell, as a [ValueListenable] for
/// an inbox page and its badge. It follows `BellClient.watchInbox`, and also
/// notifies when the time of an item that asks for something is over, so that
/// a page which asks each item for its `todoState` never offers one that is
/// done.
///
/// ```dart
/// late final inbox = InboxNotifier(sail.bell);
/// ListenableBuilder(
///   listenable: inbox,
///   builder: (context, _) => Column(children: [
///     for (final i in inbox.value)
///       ListTile(
///         title: Text(i.title),
///         enabled: !i.isDone(),
///         onTap: i.isDone() ? null : () => open(i),
///       ),
///   ]),
/// );
/// ```
class InboxNotifier extends ValueNotifier<List<InboxItem>> {
  /// Follows the newest [pageSize] items of [bell]'s inbox.
  InboxNotifier(this.bell, {int pageSize = 20, bool unreadOnly = false}) : super(const []) {
    _sub = bell
        .watchInbox(pageSize: pageSize, unreadOnly: unreadOnly)
        .listen(_onInbox, onError: _onError);
  }

  /// bell's client.
  final BellClient bell;

  late final StreamSubscription<ListInboxResponse> _sub;
  Timer? _deadline;
  int _unread = 0;
  bool _loaded = false;
  Object? _error;

  /// How many items of the whole inbox are unread.
  int get unreadCount => _unread;

  /// Whether the inbox was read, so that an empty [value] is an empty inbox.
  bool get isLoaded => _loaded;

  /// Why the inbox could not be read, until it is.
  Object? get error => _error;

  void _onInbox(ListInboxResponse r) {
    _unread = r.unreadCount.toInt();
    _loaded = true;
    _error = null;
    _await(r.items);
    // Another list, so this notifies.
    value = List.unmodifiable(r.items);
  }

  void _onError(Object e) {
    _error = e;
    notifyListeners();
  }

  /// Wakes when the next item's time is over.
  void _await(List<InboxItem> items) {
    _deadline?.cancel();
    final now = DateTime.now();
    Duration? next;
    for (final i in items) {
      if (!i.hasExpireTime() || i.isDone(now)) continue;
      final left = i.expireTime.toDateTime().difference(now);
      if (next == null || left < next) next = left;
    }
    if (next == null) return;
    // A browser's timers take 24 days at most.
    const longest = Duration(days: 1);
    _deadline = Timer(next < longest ? next + const Duration(milliseconds: 1) : longest, () {
      _await(value);
      notifyListeners();
    });
  }

  @override
  void dispose() {
    _deadline?.cancel();
    unawaited(_sub.cancel());
    super.dispose();
  }
}
