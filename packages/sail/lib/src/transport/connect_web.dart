import 'dart:async';
import 'dart:js_interop';
import 'dart:typed_data';

import 'package:web/web.dart' as web;

import '../frame.dart';
import 'transport.dart';

/// Opens a WebSocket transport in the browser.
Future<Transport> connect(Uri uri) {
  if (uri.scheme != 'ws' && uri.scheme != 'wss') {
    throw ArgumentError.value(uri, 'uri', 'browsers connect with ws or wss');
  }
  final ws = web.WebSocket(uri.toString())..binaryType = 'arraybuffer';
  final t = _BrowserTransport(ws);
  final opened = Completer<Transport>();
  ws.onopen = ((web.Event _) {
    if (!opened.isCompleted) opened.complete(t);
  }).toJS;
  ws.onerror = ((web.Event _) {
    if (!opened.isCompleted) {
      opened.completeError(StateError('WebSocket to $uri failed'));
    } else {
      t._frames.addError(StateError('WebSocket to $uri failed'));
    }
  }).toJS;
  ws.onclose = ((web.CloseEvent _) {
    if (!opened.isCompleted) {
      opened.completeError(StateError('WebSocket to $uri closed'));
    }
    if (!t._frames.isClosed) unawaited(t._frames.close());
  }).toJS;
  ws.onmessage = ((web.MessageEvent e) {
    final data = e.data;
    if (data.isA<JSArrayBuffer>()) {
      try {
        t._frames.add(Frame.parse((data as JSArrayBuffer).toDart.asUint8List()));
      } on FrameFormatException catch (err, st) {
        t._frames.addError(err, st);
      }
    }
  }).toJS;
  return opened.future.timeout(
    const Duration(seconds: 15),
    onTimeout: () {
      ws.close();
      throw TimeoutException('WebSocket to $uri');
    },
  );
}

class _BrowserTransport implements Transport {
  _BrowserTransport(this._ws);

  final web.WebSocket _ws;
  final _frames = StreamController<Frame>();

  @override
  Stream<Frame> get frames => _frames.stream;

  @override
  void send(Frame frame) => _ws.send(Uint8List.fromList(frame.encode()).toJS);

  @override
  Future<void> close() async {
    _ws.close();
    if (!_frames.isClosed) await _frames.close();
  }
}
