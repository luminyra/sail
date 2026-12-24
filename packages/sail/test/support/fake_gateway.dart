import 'dart:convert';
import 'dart:io';

import 'fake_pier.dart';

/// What quay does for a route to pier with a client policy: reads the
/// client's headers, or in a WebSocket handshake the query, refuses old
/// versions with 426, and tells of updates. With CORS as its documentation
/// configures it.
Future<HttpServer> fakeGateway(FakePier pier, {int minimum = 2, int recommended = 3}) async {
  final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
  server.listen((r) async {
    final origin = r.headers.value('origin');
    if (origin != null) {
      r.response.headers
        ..set('Access-Control-Allow-Origin', origin)
        ..set('Access-Control-Expose-Headers', 'X-Client-Update-Available, X-Client-Upgrade-Url');
    }
    if (r.method == 'OPTIONS') {
      r.response
        ..statusCode = 204
        ..headers.set(
          'Access-Control-Allow-Headers',
          'Authorization, Content-Type, X-Client-Platform, X-Client-Version',
        );
      return r.response.close();
    }
    final handshake = WebSocketTransformer.isUpgradeRequest(r);
    final version =
        r.headers.value('x-client-version') ??
        (handshake ? r.uri.queryParameters['client_version'] : null);
    final major = int.tryParse((version ?? '').split('.').first);
    if (r.uri.path != '/pier') {
      r.response.statusCode = 404;
    } else if (major != null && major < minimum) {
      r.response.statusCode = 426;
      // RFC 9110 wants them in a 426, so quay sends them over HTTP/1.1.
      r.response.headers
        ..set('Upgrade', 'HTTP/1.1')
        ..set('Connection', 'Upgrade');
      r.response.headers.contentType = ContentType('application', 'problem+json');
      final body = utf8.encode(
        jsonEncode({
          'status': 426,
          'code': 'FAILED_PRECONDITION',
          'detail': 'update to continue',
          'details': [
            {
              '@type': 'type.googleapis.com/google.rpc.ErrorInfo',
              'reason': 'CLIENT_OUTDATED',
              'domain': 'quay.luminyra.dev',
              'metadata': {'minimumVersion': '$minimum.0.0', 'upgradeUrl': 'https://x.test/get'},
            },
          ],
        }),
      );
      r.response
        ..contentLength = body.length
        ..add(body);
    } else {
      if (major != null && major < recommended) {
        r.response.headers.set('X-Client-Update-Available', '$recommended.0.0');
      }
      if (handshake) return pier.serveWs(r);
      r.response.statusCode = 426; // pier's own answer to no handshake.
    }
    await r.response.close();
  });
  return server;
}
