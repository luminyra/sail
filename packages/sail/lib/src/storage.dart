import 'dart:async';
import 'dart:math';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

import 'errors.dart';
import 'http/client.dart';

/// Sends [size] bytes of [data] to an address of the app's object storage
/// that a service signed, with the [headers] it signed and no others: neither
/// the user's token nor the gateway's client headers have business there.
/// Throws a [SailException] `UPLOAD_FAILED` when the storage refuses them,
/// with the storage's own code in `metadata['storage']`.
///
/// The bytes are taken as the network takes them, so that a large file is not
/// held in memory; a browser takes them all before the first leaves.
/// [onSent] hears how many were taken. [abort] ends the request with an
/// [http.RequestAbortedException], and [stall] with a [TimeoutException] when
/// nothing moves for as long; not in a browser, which does not tell.
///
/// What [data] itself fails with comes as a [SourceFailure].
Future<void> sendToStorage(
  http.Client client, {
  required String method,
  required Uri url,
  required Map<String, String> headers,
  required Stream<List<int>> data,
  required int size,
  void Function(int sent)? onSent,
  Future<void>? abort,
  Duration? stall,
}) async {
  final ended = Completer<void>();
  Object? why;
  void end(Object reason) {
    if (ended.isCompleted) return;
    why = reason;
    ended.complete();
  }

  unawaited(abort?.then((_) => end(http.RequestAbortedException(url))));
  Timer? timer;
  void moving() {
    timer?.cancel();
    if (stall == null || inBrowser || ended.isCompleted) return;
    timer = Timer(stall, () => end(TimeoutException('the storage takes nothing', stall)));
  }

  SourceFailure? failure;
  Stream<List<int>> body() async* {
    var sent = 0;
    try {
      await for (final chunk in data) {
        for (var i = 0; i < chunk.length; i += _piece) {
          if (ended.isCompleted) return;
          final to = min(i + _piece, chunk.length);
          sent += to - i;
          if (sent > size) break;
          yield chunk is Uint8List ? Uint8List.sublistView(chunk, i, to) : chunk.sublist(i, to);
          moving();
          onSent?.call(sent);
        }
        if (sent > size) break;
      }
    } on Object catch (e, st) {
      Error.throwWithStackTrace(failure = SourceFailure(e, st), st);
    }
    if (sent != size && !ended.isCompleted) {
      final what = sent > size ? 'more than' : 'only $sent of';
      throw failure = SourceFailure(
        SailException('UPLOAD_FAILED', 'The file has $what the $size bytes announced.'),
        StackTrace.current,
      );
    }
  }

  Future<http.Response> send() async {
    final req = _StorageRequest(method, url, body(), ended.future);
    // A browser sets it by itself, and refuses to have it set.
    if (!inBrowser) req.contentLength = size;
    for (final h in headers.entries) {
      if (h.key.toLowerCase() != 'content-length') req.headers[h.key] = h.value;
    }
    return http.Response.fromStream(await client.send(req));
  }

  moving();
  final http.Response res;
  try {
    // Not every client ends a request when it is told to.
    res = await Future.any([send(), ended.future.then((_) => throw why!)]);
  } on Object {
    if (failure case final f?) throw f;
    if (why case final reason?) throw reason;
    rethrow;
  } finally {
    timer?.cancel();
  }
  if (res.statusCode >= 200 && res.statusCode < 300) return;
  final code = RegExp(r'<Code>(\w{1,64})</Code>').firstMatch(res.body)?[1];
  throw SailException.response(
    'UPLOAD_FAILED',
    'The storage refused the file.',
    res.statusCode,
    metadata: {'storage': ?code},
  );
}

const _piece = 64 * 1024;

/// The bytes to upload could not be read, or are not as many as announced.
class SourceFailure implements Exception {
  /// Wraps the failure of the source.
  const SourceFailure(this.error, this.stackTrace);

  /// What the source threw.
  final Object error;

  /// Where.
  final StackTrace stackTrace;

  /// Throws [error] itself.
  Never raise() => Error.throwWithStackTrace(error, stackTrace);
}

/// A request whose body is a stream that the client pauses.
class _StorageRequest extends http.BaseRequest with http.Abortable {
  _StorageRequest(super.method, super.url, this._body, this.abortTrigger);

  final Stream<List<int>> _body;

  @override
  final Future<void> abortTrigger;

  @override
  http.ByteStream finalize() {
    super.finalize();
    return http.ByteStream(_body);
  }
}
