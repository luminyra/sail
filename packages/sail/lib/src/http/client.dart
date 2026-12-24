import 'package:http/http.dart' as http;

import 'client_stub.dart'
    if (dart.library.io) 'client_io.dart'
    if (dart.library.js_interop) 'client_web.dart'
    as impl;

/// Whether the code runs in a browser, where ward keeps the refresh token
/// in an HttpOnly cookie.
const bool inBrowser = bool.fromEnvironment('dart.library.js_interop');

/// An HTTP client for ward: in a browser, one that sends and stores
/// cookies on cross-origin calls, so ward's session cookie travels with
/// sign-in, refresh and logout.
http.Client wardHttpClient() => impl.credentialedClient();

/// Reads a response whole, also where the platform's client would not.
Future<http.Response> readResponse(http.StreamedResponse res) => impl.readResponse(res);
