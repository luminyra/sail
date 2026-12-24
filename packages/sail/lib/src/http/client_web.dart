import 'package:http/browser_client.dart';
import 'package:http/http.dart' as http;

/// A browser client that includes credentials, as fetch's
/// `credentials: "include"` does.
http.Client credentialedClient() => BrowserClient()..withCredentials = true;

/// Reads a response whole.
Future<http.Response> readResponse(http.StreamedResponse res) => http.Response.fromStream(res);
