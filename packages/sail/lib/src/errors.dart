import 'dart:convert';
import 'dart:typed_data';

import 'frame.dart';

/// What kind of failure a [SailException] is, whichever of the gateway, a
/// service, pier or sail reported it: what an app decides by when it does
/// not care for the exact [SailException.code].
enum ErrorKind {
  /// The caller is not signed in, or no longer: 401.
  unauthenticated,

  /// The caller may not do this: 403.
  forbidden,

  /// What the call names does not exist: 404.
  notFound,

  /// It exists already, or changed meanwhile: 409.
  conflict,

  /// The request or the state of things does not allow it: another 4xx.
  refused,

  /// Too many calls: 429. See [SailException.retryAfter].
  rateLimited,

  /// The service or the way to it does not work now, or took too long: 5xx,
  /// a timeout, or no connection.
  unavailable,

  /// The app is too old for the gateway; see `UpgradeRequiredException`.
  upgradeRequired,
}

/// A failure that a server reported, with its code, such as `NOT_FOUND`,
/// `PIER_TIMEOUT`, `LARK_CURSOR_EXPIRED` or `TILL_INSUFFICIENT_CREDIT`.
class SailException implements Exception {
  /// Creates the exception.
  const SailException(this.code, [this.message = '', this.status])
    : domain = '',
      metadata = const {},
      retryAfter = null;

  /// Creates the exception of an HTTP response.
  const SailException.response(
    this.code,
    this.message,
    this.status, {
    this.domain = '',
    this.metadata = const {},
    this.retryAfter,
  });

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

  /// The machine-readable code: the reason that the server gave, such as
  /// `INVALID_LOGIN`, which does not change, or else the general code, such
  /// as `UNAUTHENTICATED`.
  final String code;

  /// A message meant for end users, when the server gave one.
  final String message;

  /// The HTTP status, for failures of HTTP calls.
  final int? status;

  /// Who defines [code], such as `till.luminyra.dev` or, for the gateway,
  /// `quay.luminyra.dev`. Empty when the answer did not say, as with a
  /// general code, and for errors over pier.
  final String domain;

  /// What the server added to its reason, such as the minimum version.
  final Map<String, String> metadata;

  /// How long the server asked to wait before calling again. In a browser
  /// it is null unless the gateway exposes the `Retry-After` header.
  final Duration? retryAfter;

  /// What kind of failure it is.
  ErrorKind get kind {
    if (code == 'CLIENT_OUTDATED' ||
        code == 'CLIENT_VERSION_REQUIRED' ||
        code == 'CLIENT_PLATFORM_UNSUPPORTED') {
      return ErrorKind.upgradeRequired;
    }
    if (code == 'SAIL_UNSUPPORTED') return ErrorKind.refused;
    switch (status) {
      case 401:
        return ErrorKind.unauthenticated;
      case 403:
        return ErrorKind.forbidden;
      case 404:
        return ErrorKind.notFound;
      case 409:
        return ErrorKind.conflict;
      case 429:
        return ErrorKind.rateLimited;
      case 408:
        return ErrorKind.unavailable;
      case 501:
        return ErrorKind.refused;
      case final int s:
        return s >= 500 ? ErrorKind.unavailable : ErrorKind.refused;
      case null:
        break;
    }
    // Over pier there is no status, only the code.
    if (_unavailable.contains(code)) return ErrorKind.unavailable;
    if (code == 'RESOURCE_EXHAUSTED' || code.endsWith('RATE_LIMITED')) return ErrorKind.rateLimited;
    if (code.endsWith('UNAUTHENTICATED') || code == 'PIER_UNAUTHORIZED') {
      return ErrorKind.unauthenticated;
    }
    if (code == 'PERMISSION_DENIED' ||
        code.endsWith('_FORBIDDEN') ||
        code.endsWith('_SILENCED') ||
        code == 'LARK_NOT_MEMBER') {
      return ErrorKind.forbidden;
    }
    if (code.endsWith('NOT_FOUND')) return ErrorKind.notFound;
    if (code == 'ALREADY_EXISTS') return ErrorKind.conflict;
    return ErrorKind.refused;
  }

  // Not by the ending: LARK_SEARCH_UNAVAILABLE and its like say that a
  // feature is off, which no retry changes.
  static const _unavailable = {
    'PIER_UNAVAILABLE',
    'PIER_TIMEOUT',
    'INTERNAL',
    'UNAVAILABLE',
    'DEADLINE_EXCEEDED',
    'SAIL_TIMEOUT',
    'SAIL_DISCONNECTED',
    'TILL_STRIPE_UNAVAILABLE',
  };

  /// Whether retrying later may succeed.
  bool get isTransient => switch (kind) {
    ErrorKind.rateLimited || ErrorKind.unavailable => true,
    _ => _unavailable.contains(code) || code.endsWith('RATE_LIMITED'),
  };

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
