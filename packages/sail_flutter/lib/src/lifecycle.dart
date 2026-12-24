import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:sail/sail.dart';

/// Tells pier when the app goes to the background and comes back, so that
/// lark sends push notifications instead of frames nobody sees, and
/// reconnects at once when the app returns. With [till], [bell] and [mast]
/// it also reads the state of their watches again on return, since nothing
/// reaches an app in the background, and sends mast's waiting events when
/// the app goes there.
///
/// ```dart
/// final lifecycle = SailLifecycle(sail.connection, till: sail.till, bell: sail.bell);
/// // ... and when the app no longer needs it:
/// lifecycle.dispose();
/// ```
class SailLifecycle {
  /// Follows the app's lifecycle for [connection].
  SailLifecycle(this.connection, {this.till, this.bell, this.mast}) {
    _listener = AppLifecycleListener(onStateChange: _onState);
  }

  /// The connection to pier.
  final PierConnection connection;

  /// till's client, whose watches refetch when the app returns.
  final TillClient? till;

  /// bell's client, whose watches refetch when the app returns.
  final BellClient? bell;

  /// mast's client, whose watches refetch when the app returns, and whose
  /// events leave when it goes.
  final MastClient? mast;

  late final AppLifecycleListener _listener;
  bool? _background;

  void _onState(AppLifecycleState state) {
    final background = switch (state) {
      AppLifecycleState.resumed => false,
      AppLifecycleState.paused || AppLifecycleState.hidden || AppLifecycleState.detached => true,
      AppLifecycleState.inactive => _background ?? false,
    };
    if (background == _background) return;
    _background = background;
    unawaited(_apply(background));
  }

  Future<void> _apply(bool background) async {
    if (!background) {
      connection.reconnectNow();
      till?.refetch();
      bell?.refetch();
      mast?.refetch();
    } else {
      unawaited(mast?.flush().then<void>((_) {}, onError: (Object _) {}));
    }
    try {
      await connection.setBackground(background);
    } on SailException {
      // Repeated after the next connect.
    }
  }

  /// Stops following the lifecycle.
  void dispose() => _listener.dispose();
}
