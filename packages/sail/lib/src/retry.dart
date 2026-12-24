import 'dart:async';

import 'errors.dart';

/// Calls [f], and again after a failure that may pass: of the network, or
/// one that [mayPass] says so of, [SailException.isTransient] unless given.
/// It waits [delay], doubled each time, or as long as the server asked, and
/// after [attempts] in all gives up with the last failure.
Future<T> retrying<T>(
  Future<T> Function() f, {
  required int attempts,
  required Duration delay,
  bool Function(SailException e)? mayPass,
}) async {
  for (var n = 1; ; n++) {
    var wait = delay * (1 << (n - 1));
    try {
      return await f();
    } on SailException catch (e) {
      if (n >= attempts || !(mayPass?.call(e) ?? e.isTransient)) rethrow;
      if (e.retryAfter case final asked? when asked > wait) wait = asked;
    } on Exception {
      // The network failed under the HTTP client.
      if (n >= attempts) rethrow;
    }
    await Future<void>.delayed(wait);
  }
}
