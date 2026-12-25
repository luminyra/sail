import '../proto/bell/v1/resources.pb.dart';

/// Where an inbox item stands that may ask the user to do something, such as
/// to approve what an agent asked for.
enum TodoState {
  /// It asks for something, or is an ordinary notification: let the user
  /// open it.
  open,

  /// It was settled, by the user or somebody else: `outcome` says how, and
  /// bell has reworded the item. Nothing is left to do.
  closed,

  /// Its time is over, and bell has not closed it yet. Nothing is left to do.
  expired,
}

/// What an app shows of an inbox item that asks for something.
extension InboxTodo on InboxItem {
  /// Where the item stands at [now], the present unless given. Only one that
  /// is [TodoState.open] leads anywhere: show the others as done, with their
  /// `outcome`, and do not let the user act on them.
  ///
  /// It changes by itself when `expireTime` comes: look again then, as
  /// sail_flutter's `InboxNotifier` does.
  TodoState todoState([DateTime? now]) {
    if (hasCloseTime()) return TodoState.closed;
    if (hasExpireTime() && !expireTime.toDateTime().isAfter(now ?? DateTime.now())) {
      return TodoState.expired;
    }
    return TodoState.open;
  }

  /// Whether nothing is left to do about the item: it was settled, or its
  /// time is over.
  bool isDone([DateTime? now]) => todoState(now) != TodoState.open;
}
