import 'dart:convert';
import 'dart:typed_data';

/// The wire format version that sail speaks, the first byte of every frame.
const int frameVersion = 1;

/// The length in bytes of a frame header.
const int headerSize = 16;

/// The longest text, in bytes, that a Close frame carries.
const int maxCloseText = 123;

/// What a frame is for.
enum FrameKind {
  /// The client's credentials, the first frame of a connection.
  auth(1),

  /// The server accepts the connection; see [Welcome].
  authOK(2),

  /// Keeps an idle connection open.
  ping(3),

  /// Answers a ping with the same ID.
  pong(4),

  /// A command to a backend service.
  request(5),

  /// The answer to a request or a refresh, with the same ID.
  response(6),

  /// A message that the server sends on its own.
  push(7),

  /// Ends the connection, with a [CloseReason] and text.
  close(8),

  /// New credentials for an authenticated connection.
  refresh(9);

  const FrameKind(this.code);

  /// The kind's byte on the wire.
  final int code;

  /// The kind of [code], or null for a kind sail does not know.
  static FrameKind? of(int code) => code >= 1 && code <= 9 ? FrameKind.values[code - 1] : null;
}

/// The flag of a Response whose payload describes a failure.
const int flagError = 0x0001;

/// Thrown for bytes that are not a valid frame.
class FrameFormatException implements Exception {
  /// Creates the exception with a description.
  const FrameFormatException(this.message);

  /// What is wrong with the bytes.
  final String message;

  @override
  String toString() => 'FrameFormatException: $message';
}

/// One unit of the wire format: a 16-byte header and an opaque payload.
class Frame {
  /// Creates a frame.
  Frame(this.kind, {this.flags = 0, this.command = 0, this.id = 0, Uint8List? payload})
    : payload = payload ?? Uint8List(0);

  /// What the frame is for. Null for a kind sail does not know, which
  /// clients ignore.
  final FrameKind? kind;

  /// The kind byte as received, also for kinds sail does not know.
  int get kindCode => kind?.code ?? _rawKind;
  int _rawKind = 0;

  /// Flags, such as [flagError].
  final int flags;

  /// The application's command: the service in the high 16 bits and the
  /// method or push type in the low 16 bits.
  final int command;

  /// Correlates a request with its response and a ping with its pong.
  final int id;

  /// The body, usually an encoded protobuf message.
  final Uint8List payload;

  /// Whether a Response reports a failure.
  bool get isError => flags & flagError != 0;

  /// Encodes the frame: header and payload.
  Uint8List encode() {
    final b = Uint8List(headerSize + payload.length);
    final d = ByteData.sublistView(b);
    d.setUint8(0, frameVersion);
    d.setUint8(1, kindCode);
    d.setUint16(2, flags);
    d.setUint32(4, command);
    d.setUint32(8, id);
    d.setUint32(12, payload.length);
    b.setRange(headerSize, b.length, payload);
    return b;
  }

  /// Decodes [bytes], which must hold exactly one frame, as a WebSocket
  /// message does.
  static Frame parse(Uint8List bytes) {
    if (bytes.length < headerSize) {
      throw const FrameFormatException('short frame');
    }
    final (frame, n) = _parseHeader(bytes);
    if (n != bytes.length - headerSize) {
      throw const FrameFormatException('length does not match');
    }
    return frame._withPayload(Uint8List.sublistView(bytes, headerSize));
  }

  Frame _withPayload(Uint8List payload) {
    final f = Frame(kind, flags: flags, command: command, id: id, payload: payload);
    f._rawKind = _rawKind;
    return f;
  }

  @override
  String toString() =>
      'Frame(${kind?.name ?? 'kind($kindCode)'}, command: 0x${command.toRadixString(16).padLeft(8, '0')}, id: $id, flags: $flags, ${payload.length} bytes)';
}

(Frame, int) _parseHeader(Uint8List h) {
  final d = ByteData.sublistView(h, 0, headerSize);
  if (d.getUint8(0) != frameVersion) {
    throw FrameFormatException('unsupported version ${d.getUint8(0)}');
  }
  final raw = d.getUint8(1);
  final f = Frame(
    FrameKind.of(raw),
    flags: d.getUint16(2),
    command: d.getUint32(4),
    id: d.getUint32(8),
  ).._rawKind = raw;
  return (f, d.getUint32(12));
}

/// Splits a byte stream, as from TCP, into frames.
class FrameReader {
  /// Creates a reader that refuses payloads longer than [maxPayload].
  FrameReader({this.maxPayload = 16 << 20});

  /// The longest payload accepted.
  final int maxPayload;

  final BytesBuilder _buf = BytesBuilder(copy: false);
  Uint8List _pending = Uint8List(0);

  /// Adds bytes and returns the frames they complete.
  List<Frame> add(List<int> chunk) {
    _buf.add(_pending);
    _buf.add(chunk);
    var data = _buf.takeBytes();
    final frames = <Frame>[];
    while (data.length >= headerSize) {
      final (f, n) = _parseHeader(data);
      if (n > maxPayload) {
        throw FrameFormatException('payload of $n bytes is too large');
      }
      if (data.length < headerSize + n) break;
      frames.add(f._withPayload(Uint8List.fromList(data.sublist(headerSize, headerSize + n))));
      data = Uint8List.sublistView(data, headerSize + n);
    }
    _pending = Uint8List.fromList(data);
    return frames;
  }
}

/// Why a connection closed.
class CloseReason {
  /// Creates a reason from its code.
  const CloseReason(this.code);

  /// An orderly close, such as a sign-out.
  static const normal = CloseReason(0);

  /// The credentials were refused: sign in again.
  static const unauthorized = CloseReason(1);

  /// The identity expired: reconnect with fresh credentials.
  static const expired = CloseReason(2);

  /// The same device connected again: do not reconnect.
  static const replaced = CloseReason(3);

  /// The application ended the connection.
  static const kicked = CloseReason(4);

  /// Another device took the slot.
  static const deviceLimit = CloseReason(5);

  /// The node is draining: reconnect now, after a small random delay.
  static const reconnect = CloseReason(6);

  /// The client read too slowly: reconnect with backoff.
  static const overloaded = CloseReason(7);

  /// Nothing was sent for the idle timeout: reconnect and ping more often.
  static const idle = CloseReason(8);

  /// The client broke the frame format.
  static const protocol = CloseReason(9);

  /// ward ended the session.
  static const sessionEnded = CloseReason(500);

  /// The account was deleted.
  static const userDeleted = CloseReason(501);

  /// The operator disabled the account.
  static const userDisabled = CloseReason(502);

  /// The gateway in front of pier refuses this version of the app. sail's
  /// own: no code on the wire is this large.
  static const upgradeRequired = CloseReason(0x10000);

  /// The reason's code on the wire.
  final int code;

  static const _names = [
    'normal',
    'unauthorized',
    'expired',
    'replaced',
    'kicked',
    'device-limit',
    'reconnect',
    'overloaded',
    'idle',
    'protocol',
  ];

  /// Whether a client should connect again on its own: after [expired]
  /// (with fresh credentials), [reconnect], [overloaded], [idle] and
  /// application reasons 100 to 499. Every other reason is terminal.
  bool get shouldReconnect =>
      code == 2 || code == 6 || code == 7 || code == 8 || (code >= 100 && code < 500);

  /// Whether the user must sign in again: [unauthorized], [sessionEnded],
  /// [userDeleted] and [userDisabled].
  bool get needsSignIn => code == 1 || code == 500 || code == 501 || code == 502;

  /// The reason's name, such as `unauthorized`.
  String get name => switch (code) {
    < 10 => _names[code],
    500 => 'session-ended',
    501 => 'user-deleted',
    502 => 'user-disabled',
    0x10000 => 'upgrade-required',
    _ => 'reason($code)',
  };

  @override
  bool operator ==(Object other) => other is CloseReason && other.code == code;

  @override
  int get hashCode => code.hashCode;

  @override
  String toString() => name;
}

/// Encodes the payload of a Close frame, cutting [text] to [maxCloseText]
/// bytes at a UTF-8 boundary.
Uint8List encodeClose(CloseReason reason, [String text = '']) {
  var t = utf8.encode(text);
  if (t.length > maxCloseText) {
    var n = maxCloseText;
    while (n > 0 && (t[n] & 0xC0) == 0x80) {
      n--;
    }
    t = Uint8List.sublistView(t, 0, n);
  }
  final b = Uint8List(2 + t.length);
  ByteData.sublistView(b).setUint16(0, reason.code);
  b.setRange(2, b.length, t);
  return b;
}

/// Decodes the payload of a Close frame. An empty payload is
/// [CloseReason.normal].
(CloseReason, String) parseClose(Uint8List payload) {
  if (payload.length < 2) return (CloseReason.normal, '');
  final code = ByteData.sublistView(payload).getUint16(0);
  return (CloseReason(code), utf8.decode(payload.sublist(2), allowMalformed: true));
}

/// The payload of AuthOK.
class Welcome {
  /// Creates a welcome.
  const Welcome({required this.idleTimeout, required this.serverTime, required this.session});

  /// How long the server waits for a frame before closing as idle.
  final Duration idleTimeout;

  /// The server's clock when it accepted the connection.
  final DateTime serverTime;

  /// ward's session ID.
  final String session;

  /// Decodes an AuthOK payload, ignoring bytes after the known fields.
  static Welcome parse(Uint8List b) {
    if (b.length < 14) throw const FrameFormatException('short AuthOK');
    final d = ByteData.sublistView(b);
    final n = d.getUint16(12);
    if (b.length < 14 + n) throw const FrameFormatException('short AuthOK session');
    return Welcome(
      idleTimeout: Duration(milliseconds: d.getUint32(0)),
      serverTime: DateTime.fromMillisecondsSinceEpoch(_getUint64(d, 4), isUtc: true),
      session: utf8.decode(b.sublist(14, 14 + n)),
    );
  }

  /// Encodes the payload, as a server would.
  Uint8List encode() {
    final s = utf8.encode(session);
    final b = Uint8List(14 + s.length);
    final d = ByteData.sublistView(b);
    d.setUint32(0, idleTimeout.inMilliseconds);
    _setUint64(d, 4, serverTime.millisecondsSinceEpoch);
    d.setUint16(12, s.length);
    b.setRange(14, b.length, s);
    return b;
  }
}

/// Decodes the payload of a successful Refresh response: the new expiry,
/// or null when the connection no longer expires.
DateTime? parseExpiry(Uint8List b) {
  if (b.length < 8) throw const FrameFormatException('short expiry');
  final ms = _getUint64(ByteData.sublistView(b), 0);
  return ms == 0 ? null : DateTime.fromMillisecondsSinceEpoch(ms, isUtc: true);
}

/// Encodes a Refresh response payload, as a server would.
Uint8List encodeExpiry(DateTime? expiry) {
  final b = Uint8List(8);
  _setUint64(ByteData.sublistView(b), 0, expiry?.millisecondsSinceEpoch ?? 0);
  return b;
}

// 64-bit access by halves, so that the code compiles to JavaScript.
int _getUint64(ByteData d, int o) => d.getUint32(o) * 0x100000000 + d.getUint32(o + 4);

void _setUint64(ByteData d, int o, int v) {
  d.setUint32(o, v ~/ 0x100000000);
  d.setUint32(o + 4, v % 0x100000000);
}
