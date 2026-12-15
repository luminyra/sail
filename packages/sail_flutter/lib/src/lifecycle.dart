import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:sail/sail.dart';

/// Tells pier when the app goes to the background and comes back, so that
/// lark sends push notifications instead of frames nobody sees, and
/// reconnects at once when the app returns.
///
/// ```dart
/// final lifecycle = SailLifecycle(sail.connection);
/// // ... and when the app no longer needs it:
/// lifecycle.dispose();
/// ```
class SailLifecycle {
  /// Follows the app's lifecycle for [connection].
  SailLifecycle(this.connection) {
    _listener = AppLifecycleListener(onStateChange: _onState);
  }

  /// The connection to pier.
  final PierConnection connection;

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
    if (!background) connection.reconnectNow();
    try {
      await connection.setBackground(background);
    } on SailException {
      // Repeated after the next connect.
    }
  }

  /// Stops following the lifecycle.
  void dispose() => _listener.dispose();
}
