import 'package:http/http.dart' as http;

/// A plain client.
http.Client credentialedClient() => http.Client();

/// Reads a response whole.
Future<http.Response> readResponse(http.StreamedResponse res) => http.Response.fromStream(res);
