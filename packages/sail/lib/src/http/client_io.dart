import 'dart:async';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:http/io_client.dart';

/// A plain client.
http.Client credentialedClient() => http.Client();

/// Reads a response whole.
///
/// RFC 9110 has a 426 name a protocol in `Upgrade`, which dart:io takes for
/// a switch of protocols: it leaves the body on the connection. This takes
/// it from there.
Future<http.Response> readResponse(http.StreamedResponse res) async {
  final length = int.tryParse(res.headers['content-length'] ?? '') ?? 0;
  final upgrade = (res.headers['connection'] ?? '').toLowerCase().contains('upgrade');
  if (res.statusCode != 426 ||
      !upgrade ||
      res is! IOStreamedResponse ||
      length <= 0 ||
      length > 1 << 20) {
    return http.Response.fromStream(res);
  }
  final body = BytesBuilder(copy: false);
  try {
    await res.stream.drain<void>();
    final socket = await res.detachSocket();
    try {
      await for (final chunk in socket.timeout(const Duration(seconds: 5))) {
        body.add(chunk);
        if (body.length >= length) break;
      }
    } finally {
      socket.destroy();
    }
  } on Exception {
    // The status and the headers still tell.
  }
  final bytes = body.takeBytes();
  return http.Response.bytes(
    bytes.length > length ? Uint8List.sublistView(bytes, 0, length) : bytes,
    res.statusCode,
    request: res.request,
    headers: res.headers,
    reasonPhrase: res.reasonPhrase,
  );
}
