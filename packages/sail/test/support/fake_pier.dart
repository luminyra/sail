import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:sail/sail.dart';

import 'fake_lark.dart';

/// A connection as pier sees it.
class PierSession {
  PierSession(this._pier, this._send, this._end);

  final FakePier _pier;
  final void Function(Frame) _send;
  final Future<void> Function() _end;
  String? user;
  String id = '';
  bool background = false;
  bool closed = false;

  void send(Frame f) {
    if (!closed) _send(f);
  }

  /// Closes with a reason, as pier does.
  Future<void> close(CloseReason reason, [String text = '']) async {
    send(Frame(FrameKind.close, payload: encodeClose(reason, text)));
    await drop();
  }

  /// Ends the connection without a Close frame, as a network failure does.
  Future<void> drop() async {
    if (closed) return;
    closed = true;
    _pier.sessions.remove(this);
    await _end();
  }

  void receive(Frame f) {
    _pier.received.add(f);
    switch (f.kind) {
      case FrameKind.auth:
        if (user != null) return;
        final token = utf8.decode(f.payload);
        final refuse = _pier.refuseNext;
        if (refuse != null) {
          _pier.refuseNext = null;
          unawaited(close(refuse, 'refused'));
          return;
        }
        final u = _pier.tokens[token];
        if (u == null) {
          unawaited(close(CloseReason.unauthorized, 'bad token'));
          return;
        }
        user = u;
        id = 'sess-${++_pier._sessions}';
        _pier.sessions.add(this);
        send(
          Frame(
            FrameKind.authOK,
            id: f.id,
            payload: Welcome(
              idleTimeout: _pier.idleTimeout,
              serverTime: DateTime.now(),
              session: id,
            ).encode(),
          ),
        );
      case FrameKind.ping:
        _pier.pings++;
        send(Frame(FrameKind.pong, id: f.id));
      case FrameKind.refresh:
        _pier.refreshes++;
        final u = _pier.tokens[utf8.decode(f.payload)];
        if (u == null || u != user) {
          send(
            Frame(
              FrameKind.response,
              flags: flagError,
              id: f.id,
              payload: utf8.encode('{"code":"PIER_UNAUTHORIZED"}'),
            ),
          );
        } else {
          send(
            Frame(
              FrameKind.response,
              id: f.id,
              payload: encodeExpiry(DateTime.now().add(const Duration(minutes: 15))),
            ),
          );
        }
      case FrameKind.request:
        unawaited(_request(f));
      case FrameKind.close:
        unawaited(drop());
      default:
        break;
    }
  }

  Future<void> _request(Frame f) async {
    final hold = _pier.holdRequests;
    if (hold != null) await hold.future;
    if (closed) return;
    Uint8List payload;
    var flags = 0;
    if (f.command == commandSetBackground) {
      background = f.payload.isNotEmpty && f.payload[0] == 1;
      payload = Uint8List(0);
    } else if (f.command >> 16 == 1) {
      try {
        payload = _pier.lark.handle(user!, f.command, f.payload, id);
      } on LarkError catch (e) {
        flags = flagError;
        payload = utf8.encode(jsonEncode({'code': e.code}));
      }
    } else {
      flags = flagError;
      payload = utf8.encode('{"code":"PIER_UNKNOWN_SERVICE"}');
    }
    if (f.id != 0) {
      send(Frame(FrameKind.response, flags: flags, command: f.command, id: f.id, payload: payload));
    }
  }
}

/// pier in front of [FakeLark], in process: an in-memory [connector] for
/// protocol tests, and TCP and WebSocket listeners for the transports.
class FakePier {
  FakePier(this.lark) {
    lark.deliver = (user, command, payload, {exceptSession}) {
      for (final s in [...sessions]) {
        if (s.user == user && s.id != exceptSession) {
          s.send(Frame(FrameKind.push, command: command, payload: payload));
        }
      }
    };
  }

  final FakeLark lark;

  /// Valid tokens and their users.
  final tokens = <String, String>{};
  final sessions = <PierSession>[];
  final received = <Frame>[];
  Duration idleTimeout = const Duration(seconds: 90);
  CloseReason? refuseNext;
  Completer<void>? holdRequests;
  int pings = 0;
  int refreshes = 0;
  int connects = 0;
  int _sessions = 0;
  bool offline = false;

  /// Connects in memory, failing while [offline].
  Future<Transport> connector(Uri uri) async {
    if (offline) throw const SocketException('offline');
    connects++;
    final t = _MemoryTransport();
    late PierSession s;
    s = PierSession(this, t._deliver, t._end);
    t._onSend = s.receive;
    t._onClose = () => unawaited(s.drop());
    return t;
  }

  /// Pushes a frame to every connection of [user], as pier does for a
  /// backend such as till.
  void push(String user, int command, Uint8List payload) {
    for (final s in [...sessions]) {
      if (s.user == user) s.send(Frame(FrameKind.push, command: command, payload: payload));
    }
  }

  Future<void> closeAll(CloseReason reason, [String text = '']) async {
    for (final s in [...sessions]) {
      await s.close(reason, text);
    }
  }

  Future<void> dropAll() async {
    for (final s in [...sessions]) {
      await s.drop();
    }
  }

  /// Listens on TCP, as pier's listen.tcp.
  Future<ServerSocket> listenTcp() async {
    final server = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((socket) {
      connects++;
      final reader = FrameReader();
      final s = PierSession(this, (f) => socket.add(f.encode()), () async => socket.destroy());
      socket.listen(
        (chunk) => reader.add(chunk).forEach(s.receive),
        onDone: () => unawaited(s.drop()),
        onError: (Object _) => unawaited(s.drop()),
      );
    });
    return server;
  }

  /// Listens for WebSockets, as pier's listen.ws.
  Future<HttpServer> listenWs() async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen(serveWs);
    return server;
  }

  /// Serves one WebSocket handshake.
  Future<void> serveWs(HttpRequest req) async {
    final ws = await WebSocketTransformer.upgrade(req);
    connects++;
    final s = PierSession(this, (f) => ws.add(f.encode()), () => ws.close(4000));
    ws.listen(
      (Object? m) => s.receive(Frame.parse(m! as Uint8List)),
      onDone: () => unawaited(s.drop()),
    );
  }
}

class _MemoryTransport implements Transport {
  final _frames = StreamController<Frame>();
  void Function(Frame)? _onSend;
  void Function()? _onClose;
  bool _closed = false;

  void _deliver(Frame f) {
    if (!_closed) _frames.add(Frame.parse(f.encode()));
  }

  Future<void> _end() async {
    if (_closed) return;
    _closed = true;
    await _frames.close();
  }

  @override
  Stream<Frame> get frames => _frames.stream;

  @override
  void send(Frame frame) {
    if (_closed) throw const SocketException('closed');
    final copy = Frame.parse(frame.encode());
    scheduleMicrotask(() => _onSend?.call(copy));
  }

  @override
  Future<void> close() async {
    _onClose?.call();
    await _end();
  }
}
