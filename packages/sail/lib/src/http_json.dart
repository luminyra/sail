import 'dart:convert';

import 'package:http/http.dart' as http;

import 'errors.dart';

/// Posts or gets JSON and decodes ward's and lark's problem documents into
/// [SailException]s: the `reason` of an `ErrorInfo` detail when there is
/// one, else the gRPC-style `code`.
Future<Map<String, Object?>> callJson(
  http.Client client,
  String method,
  Uri url, {
  Map<String, String> headers = const {},
  Object? body,
}) async {
  final req = http.Request(method, url)..headers.addAll(headers);
  if (body != null) {
    req.headers['Content-Type'] = 'application/json';
    req.body = jsonEncode(body);
  }
  final res = await http.Response.fromStream(await client.send(req));
  Object? decoded;
  if (res.bodyBytes.isNotEmpty) {
    try {
      decoded = jsonDecode(utf8.decode(res.bodyBytes));
    } on FormatException {
      decoded = null;
    }
  }
  if (res.statusCode >= 200 && res.statusCode < 300) {
    return decoded is Map<String, Object?> ? decoded : const {};
  }
  throw problemException(res.statusCode, decoded);
}

/// Converts a problem document into a [SailException].
SailException problemException(int status, Object? problem) {
  var code = switch (status) {
    400 => 'INVALID_ARGUMENT',
    401 => 'UNAUTHENTICATED',
    403 => 'PERMISSION_DENIED',
    404 => 'NOT_FOUND',
    409 => 'ALREADY_EXISTS',
    429 => 'RATE_LIMITED',
    503 => 'UNAVAILABLE',
    _ => 'INTERNAL',
  };
  var message = '';
  if (problem is Map<String, Object?>) {
    if (problem['code'] case final String c when c.isNotEmpty) code = c;
    if (problem['detail'] case final String d) message = d;
    if (problem['details'] case final List<Object?> details) {
      for (final d in details) {
        if (d is Map<String, Object?> &&
            d['reason'] is String &&
            (d['reason']! as String).isNotEmpty) {
          code = d['reason']! as String;
        }
      }
    }
  }
  return SailException(code, message, status);
}
