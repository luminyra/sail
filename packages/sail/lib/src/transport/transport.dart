import 'dart:async';

import '../frame.dart';
import 'connect_stub.dart'
    if (dart.library.io) 'connect_io.dart'
    if (dart.library.js_interop) 'connect_web.dart'
    as impl;

/// A bidirectional stream of frames to pier.
abstract interface class Transport {
  /// The frames the server sends. The stream is done when the connection
  /// ends, and has an error when it fails.
  Stream<Frame> get frames;

  /// Sends a frame.
  void send(Frame frame);

  /// Closes the connection.
  Future<void> close();
}

/// Thrown by a [Connector] when a WebSocket handshake was not accepted, by
/// pier or by a gateway in front of it.
class HandshakeRefused implements Exception {
  /// Creates the exception.
  const HandshakeRefused(this.uri, [this.status]);

  /// The address.
  final Uri uri;

  /// The HTTP status of the answer. Null in a browser, which tells pages
  /// neither the status nor whether there was an answer at all.
  final int? status;

  @override
  String toString() =>
      'HandshakeRefused(${uri.replace(query: '')}${status == null ? '' : ', HTTP $status'})';
}

/// Opens a [Transport] to [uri].
typedef Connector = Future<Transport> Function(Uri uri);

/// Opens a transport to [uri] with the platform's sockets.
///
/// `tcp://host:port` and `tls://host:port` connect over TCP, without and
/// with TLS, as native apps should; `ws://` and `wss://` URLs open a
/// WebSocket, which is all a browser has.
Future<Transport> connectTransport(Uri uri) => impl.connect(uri);
