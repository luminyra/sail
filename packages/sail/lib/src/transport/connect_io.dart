import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import '../frame.dart';
import 'transport.dart';

/// Opens a TCP, TLS or WebSocket transport with dart:io.
Future<Transport> connect(Uri uri) async {
  switch (uri.scheme) {
    case 'tcp':
      // The transport closes the socket.
      // ignore: close_sinks
      final s = await Socket.connect(uri.host, uri.port, timeout: const Duration(seconds: 15));
      return _SocketTransport(s);
    case 'tls':
      // ignore: close_sinks
      final s = await SecureSocket.connect(
        uri.host,
        uri.port,
        timeout: const Duration(seconds: 15),
      );
      return _SocketTransport(s);
    case 'ws':
    case 'wss':
      try {
        // ignore: close_sinks
        final ws = await WebSocket.connect(uri.toString()).timeout(const Duration(seconds: 15));
        return _WebSocketTransport(ws);
      } on WebSocketException catch (e) {
        throw HandshakeRefused(uri, e.httpStatusCode);
      }
  }
  throw ArgumentError.value(uri, 'uri', 'scheme must be tcp, tls, ws or wss');
}

class _SocketTransport implements Transport {
  _SocketTransport(this._socket) {
    _socket.setOption(SocketOption.tcpNoDelay, true);
    final reader = FrameReader();
    _sub = _socket.listen(
      (chunk) {
        try {
          reader.add(chunk).forEach(_frames.add);
        } on FrameFormatException catch (e, st) {
          _frames.addError(e, st);
          unawaited(close());
        }
      },
      onError: _frames.addError,
      onDone: () => unawaited(_frames.close()),
      cancelOnError: true,
    );
  }

  final Socket _socket;
  final _frames = StreamController<Frame>();
  StreamSubscription<Uint8List>? _sub;

  @override
  Stream<Frame> get frames => _frames.stream;

  @override
  void send(Frame frame) => _socket.add(frame.encode());

  @override
  Future<void> close() async {
    try {
      await _socket.flush();
    } on Object {
      // The socket is already gone.
    }
    _socket.destroy();
    await _sub?.cancel();
    if (!_frames.isClosed) await _frames.close();
  }
}

class _WebSocketTransport implements Transport {
  _WebSocketTransport(this._ws) {
    _sub = _ws.listen(
      (Object? m) {
        if (m is! List<int>) return; // text is not part of the protocol
        try {
          _frames.add(Frame.parse(m is Uint8List ? m : Uint8List.fromList(m)));
        } on FrameFormatException catch (e, st) {
          _frames.addError(e, st);
        }
      },
      onError: _frames.addError,
      onDone: () => unawaited(_frames.close()),
      cancelOnError: true,
    );
  }

  final WebSocket _ws;
  final _frames = StreamController<Frame>();
  StreamSubscription<Object?>? _sub;

  @override
  Stream<Frame> get frames => _frames.stream;

  @override
  void send(Frame frame) => _ws.add(frame.encode());

  @override
  Future<void> close() async {
    await _ws.close();
    await _sub?.cancel();
    if (!_frames.isClosed) await _frames.close();
  }
}
