import 'dart:convert';
import 'dart:typed_data';

import 'frame.dart';

/// A failure that a server reported, with its code, such as `NOT_FOUND`,
/// `PIER_TIMEOUT`, `LARK_CURSOR_EXPIRED` or `TILL_INSUFFICIENT_CREDIT`.
class SailException implements Exception {
  /// Creates the exception.
  const SailException(this.code, [this.message = '', this.status]);

  /// Decodes pier's error payload, `{"code":…,"message":…}`.
  factory SailException.fromPayload(Uint8List payload) {
    try {
      final m = jsonDecode(utf8.decode(payload));
      if (m is Map<String, Object?>) {
        return SailException(m['code'] as String? ?? 'INTERNAL', m['message'] as String? ?? '');
      }
    } on FormatException {
      // Fall through.
    }
    return const SailException('INTERNAL');
  }

  /// The machine-readable code.
  final String code;

  /// A message meant for end users, when the server gave one.
  final String message;

  /// The HTTP status, for failures of HTTP calls.
  final int? status;

  /// Whether retrying later may succeed.
  bool get isTransient => const {
    'PIER_UNAVAILABLE',
    'PIER_RATE_LIMITED',
    'PIER_TIMEOUT',
    'INTERNAL',
    'UNAVAILABLE',
    'RATE_LIMITED',
    'RESOURCE_EXHAUSTED',
    'DEADLINE_EXCEEDED',
    'SAIL_TIMEOUT',
    'SAIL_DISCONNECTED',
    'TILL_STRIPE_UNAVAILABLE',
  }.contains(code);

  @override
  String toString() =>
      'SailException($code${message.isEmpty ? '' : ': $message'}${status == null ? '' : ', HTTP $status'})';
}

/// lark's codes of its streaming messages.
abstract final class StreamErrors {
  /// No such stream, or another sender's, or lark deleted it after
  /// `streams.retention`.
  static const notFound = 'LARK_STREAM_NOT_FOUND';

  /// The stream was finished, aborted, rejected or expired: start another.
  static const ended = 'LARK_STREAM_ENDED';

  /// An append skipped an index, or a finish's `next_index` was not the
  /// stream's: read the stream and carry on from its `next_index`.
  /// `StreamWriter` does that itself.
  static const outOfOrder = 'LARK_STREAM_OUT_OF_ORDER';

  /// The sender has lark's `streams.max_active` active streams in the
  /// conversation: finish or abort one first.
  static const tooMany = 'LARK_TOO_MANY_STREAMS';
}

/// Thrown by calls on a connection that closed or is not open.
class DisconnectedException extends SailException {
  /// Creates the exception, with the close reason when there was one.
  const DisconnectedException([this.reason]) : super('SAIL_DISCONNECTED');

  /// Why the connection closed, if the server said.
  final CloseReason? reason;
}
