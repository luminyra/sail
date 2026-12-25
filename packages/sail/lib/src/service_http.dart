import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:protobuf/protobuf.dart';

import 'client_info.dart';
import 'connection.dart';
import 'errors.dart';
import 'http/client.dart';
import 'session.dart';
import 'upgrades.dart';

/// Asks for something that must succeed at least once: a fresh access
/// token after a 401, such as [Session.refresh].
typedef Reauthenticate = Future<Object?> Function();

/// The address of [path] at a service whose address is [base]. The path of
/// [base] stays in front, with or without a slash at its end, since behind a
/// gateway services share a host and differ by a prefix: `/v1/sync` at
/// `https://api.example.com/lark` is `https://api.example.com/lark/v1/sync`.
/// [path] must be percent-encoded already. Query parameters of [base] stay.
///
/// A value of [query] is a string, or a list of them for a parameter that
/// repeats.
Uri endpoint(Uri base, String path, [Map<String, Object> query = const {}]) {
  var prefix = base.path;
  while (prefix.endsWith('/')) {
    prefix = prefix.substring(0, prefix.length - 1);
  }
  final parameters = {...base.queryParametersAll, ...query};
  return base.replace(
    path: '$prefix$path',
    queryParameters: parameters.isEmpty ? null : parameters,
  );
}

/// Encodes an ID as one segment of a path. An empty one, `.` or `..` would
/// change which endpoint the path names, so they are refused.
String segment(String id) {
  if (id.isEmpty || id == '.' || id == '..') {
    throw ArgumentError.value(id, 'id', 'is not an ID');
  }
  return Uri.encodeComponent(id);
}

/// One service's HTTP/JSON API, as every client of sail calls it: its
/// address, the user's token, one new token after a 401, and what the
/// gateway in front adds to answers.
class ServiceHttp {
  /// Creates a caller of the service at [baseUrl].
  ServiceHttp({
    required this.baseUrl,
    required http.Client client,
    this.token,
    this.reauthenticate,
    this.language,
    this.info,
    this.upgrades,
  }) : _http = client;

  /// The service's address, with the gateway's prefix if there is one.
  final Uri baseUrl;

  /// The caller's token; null, or a null answer, for calls without one.
  final Future<AccessToken?> Function()? token;

  /// Gets a fresh token after a 401.
  final Reauthenticate? reauthenticate;

  /// The `Accept-Language` for error messages.
  final String? language;

  /// What the gateway hears of the app.
  final ClientInfo? info;

  /// Hears what the gateway says of the app's version.
  final Upgrades? upgrades;

  final http.Client _http;

  /// Calls [path] and returns the response, whatever its status. With a
  /// [token] a 401 gets a new one and tries once more. [anonymous] leaves
  /// the token out. A token that [allow] does not take is not sent: the call
  /// fails as [ErrorKind.unauthenticated].
  Future<http.Response> send(
    String method,
    String path, {
    bool anonymous = false,
    bool Function(AccessToken?)? allow,
    Map<String, Object> query = const {},
    Map<String, String> headers = const {},
    Object? body,
  }) async {
    for (var attempt = 0; ; attempt++) {
      final access = anonymous ? null : await token?.call();
      if (!anonymous && allow != null && !allow(access)) {
        throw const SailException('SAIL_OTHER_USER', 'Another user is signed in, or nobody.', 401);
      }
      final req = http.Request(method, endpoint(baseUrl, path, query))
        ..headers.addAll({
          ...?info?.headers,
          'Accept-Language': ?language,
          if (access != null) 'Authorization': 'Bearer ${access.value}',
          ...headers,
        });
      if (body != null) {
        req.headers['Content-Type'] = 'application/json';
        req.body = jsonEncode(body);
      }
      final res = await readResponse(await _http.send(req));
      if (UpgradeRecommended.of(res.headers) case final update?) upgrades?.report(update);
      if (res.statusCode == 401 && attempt == 0 && access != null && reauthenticate != null) {
        await reauthenticate!();
        continue;
      }
      return res;
    }
  }

  /// Calls [path] and returns the JSON object it answers with, or throws a
  /// [SailException].
  Future<Map<String, Object?>> json(
    String method,
    String path, {
    Map<String, Object> query = const {},
    Map<String, String> headers = const {},
    Object? body,
  }) async => decode(await send(method, path, query: query, headers: headers, body: body));

  /// The JSON object of a successful response. Throws the [SailException]
  /// of any other, an [UpgradeRequiredException] when the app is too old.
  Map<String, Object?> decode(http.Response res) {
    final decoded = _json(res);
    if (res.statusCode >= 200 && res.statusCode < 300) {
      return decoded is Map<String, Object?> ? decoded : const {};
    }
    var e = problemException(res.statusCode, decoded, res.headers);
    if (_lostRefusal(res)) e = SailException.response('CLIENT_OUTDATED', '', res.statusCode);
    if (UpgradeRequired.of(e) case final upgrade?) {
      upgrades?.report(upgrade);
      throw UpgradeRequiredException(upgrade, e);
    }
    throw e;
  }

  /// Calls a method of a service's protobuf API over its JSON mapping.
  /// `{field}` in [path] is filled from [req], or from [fill]; the other
  /// fields become the query of a GET or DELETE and the body otherwise.
  Future<T> call<T extends GeneratedMessage>(
    String method,
    String path,
    GeneratedMessage req,
    T res, {
    Map<String, String> fill = const {},
  }) async {
    final fields = req.toProto3Json()! as Map<String, Object?>;
    final expanded = path.replaceAllMapped(RegExp(r'\{(\w+)\}'), (m) {
      final camel = m[1]!.replaceAllMapped(RegExp(r'_(\w)'), (c) => c[1]!.toUpperCase());
      final v = fields.remove(camel);
      return segment(fill[camel] ?? '${v ?? ''}');
    });
    final inQuery = method == 'GET' || method == 'DELETE';
    final j = await json(
      method,
      expanded,
      query: inQuery ? _query(fields) : const {},
      body: inQuery ? null : fields,
    );
    return res..mergeFromProto3Json(j, ignoreUnknownFields: true);
  }

  static Map<String, Object> _query(Map<String, Object?> fields) => {
    for (final MapEntry(:key, :value) in fields.entries)
      if (value is List<Object?>)
        key: [for (final v in value) '$v']
      else if (value is String || value is num || value is bool)
        key: '$value',
  };

  /// Closes the HTTP client.
  void close() => _http.close();
}

/// Whether [res] is a client policy's 426 whose body a client of the app's
/// own lost, as dart:io does; see [readResponse]. pier's 426, to a request
/// that is no handshake, asks for a WebSocket.
bool _lostRefusal(http.Response res) =>
    res.statusCode == 426 &&
    res.bodyBytes.isEmpty &&
    (res.headers['upgrade'] ?? '').toLowerCase().startsWith('http/');

Object? _json(http.Response res) {
  if (res.bodyBytes.isEmpty) return null;
  try {
    return jsonDecode(utf8.decode(res.bodyBytes));
  } on FormatException {
    return null; // Such as a proxy's page.
  }
}

/// Converts the answer of a service or of the gateway in front of it into a
/// [SailException]: the reason, domain and metadata of the problem's
/// `ErrorInfo` when it has one, else its general code, else one by the
/// status alone. [headers] have their names in lower case.
SailException problemException(
  int status,
  Object? problem, [
  Map<String, String> headers = const {},
]) {
  var code = switch (status) {
    400 => 'INVALID_ARGUMENT',
    401 => 'UNAUTHENTICATED',
    403 => 'PERMISSION_DENIED',
    404 => 'NOT_FOUND',
    409 => 'ALREADY_EXISTS',
    426 => 'FAILED_PRECONDITION',
    429 => 'RATE_LIMITED',
    502 || 503 => 'UNAVAILABLE',
    504 => 'DEADLINE_EXCEEDED',
    _ => status >= 500 ? 'INTERNAL' : 'FAILED_PRECONDITION',
  };
  var message = '', domain = '';
  var metadata = const <String, String>{};
  if (problem is Map<String, Object?>) {
    if (problem['code'] case final String c when c.isNotEmpty) code = c;
    if (problem['detail'] ?? problem['error'] case final String d) message = d;
    if (problem['details'] case final List<Object?> details) {
      for (final d in details) {
        if (d case {'reason': final String reason} when reason.isNotEmpty) {
          code = reason;
          if (d['domain'] case final String s) domain = s;
          if (d['metadata'] case final Map<String, Object?> m) {
            metadata = {
              for (final e in m.entries)
                if (e.value case final String v) e.key: v,
            };
          }
        }
      }
    }
  }
  return SailException.response(
    code,
    message,
    status,
    domain: domain,
    metadata: metadata,
    retryAfter: parseRetryAfter(headers['retry-after'], DateTime.now()),
  );
}

/// Reads a `Retry-After` header: seconds, or an HTTP date. Null for neither.
Duration? parseRetryAfter(String? value, DateTime now) {
  final v = value?.trim() ?? '';
  if (RegExp(r'^\d{1,9}$').hasMatch(v)) return Duration(seconds: int.parse(v));
  final m = RegExp(r'^\w{3}, (\d{2}) (\w{3}) (\d{4}) (\d{2}):(\d{2}):(\d{2}) GMT$').firstMatch(v);
  if (m == null) return null;
  const months = 'JanFebMarAprMayJunJulAugSepOctNovDec';
  final month = months.indexOf(m[2]!);
  if (month < 0 || month % 3 != 0) return null;
  final [day, year, hour, minute, second] = [
    for (final i in const [1, 3, 4, 5, 6]) int.parse(m[i]!),
  ];
  final wait = DateTime.utc(year, month ~/ 3 + 1, day, hour, minute, second).difference(now);
  return wait.isNegative ? Duration.zero : wait;
}
