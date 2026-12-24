import 'dart:convert';
import 'dart:io';

import 'package:stream_channel/stream_channel.dart';

/// ward's browser session, as far as a page sees it: login sets an
/// HttpOnly, SameSite=Strict cookie holding the refresh token, refresh
/// and logout read it, and CORS answers credentialed calls from the page's
/// origin. Listens on localhost, the page's own site.
Future<void> hybridMain(StreamChannel<Object?> channel) async {
  final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
  var generation = 0;
  String? live;
  server.listen((r) async {
    final origin = r.headers.value('origin');
    final res = r.response;
    if (origin != null) {
      res.headers
        ..set('Access-Control-Allow-Origin', origin)
        ..set('Access-Control-Allow-Credentials', 'true')
        ..add('Vary', 'Origin');
    }
    if (r.method == 'OPTIONS') {
      res.headers
        ..set('Access-Control-Allow-Methods', 'GET, POST')
        ..set(
          'Access-Control-Allow-Headers',
          'Authorization, Content-Type, X-Ward-App, X-Ward-For-App', // As ward has it.
        );
      res.statusCode = 204;
      await res.close();
      return;
    }
    final body = await utf8.decodeStream(r);
    final cookie = r.cookies.where((c) => c.name == 'rt').map((c) => c.value).firstOrNull;
    void setCookie(String value, {bool clear = false}) => res.headers.add(
      'Set-Cookie',
      'rt=$value; Path=/; HttpOnly; SameSite=Strict${clear ? '; Max-Age=0' : ''}',
    );
    Map<String, Object?> tokens() => {
      'accessToken': 'access-${++generation}',
      'accessTokenExpireTime': DateTime.now()
          .toUtc()
          .add(const Duration(minutes: 15))
          .toIso8601String(),
    };
    res.headers.contentType = ContentType.json;
    if (r.headers.value('x-ward-app') != 'app-1') {
      res.statusCode = 403;
    } else if (r.uri.path == '/v1/sessions:login') {
      live = 'rt-$generation';
      setCookie(live!);
      res.write(jsonEncode(tokens()));
    } else if (r.uri.path == '/v1/sessions:refresh') {
      final named = (jsonDecode(body) as Map<String, Object?>)['refreshToken'];
      if (named != null || cookie == null || cookie != live) {
        res.statusCode = 401;
        res.write(jsonEncode({'code': 'UNAUTHENTICATED'}));
      } else {
        live = 'rt-$generation';
        setCookie(live!);
        res.write(jsonEncode(tokens()));
      }
    } else if (r.uri.path == '/v1/sessions:logout') {
      if (cookie == live) live = null;
      setCookie('', clear: true);
      res.write('{}');
    } else {
      res.statusCode = 404;
    }
    await res.close();
  });
  channel.sink.add(server.port);
}
