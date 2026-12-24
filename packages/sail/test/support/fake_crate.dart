import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

/// A request that the storage got.
class StorageCall {
  StorageCall(this.method, this.uri, this.headers);
  final String method;
  final Uri uri;
  final Map<String, String> headers;
  int get part => int.parse(uri.queryParameters['partNumber'] ?? '1');
  int get signature => int.parse(uri.queryParameters['sig']!);
}

/// What crate and its S3 store do, each on a port of its own, so that a page
/// meets both across origins: uploads in parts at addresses that expire,
/// completion, downloads and lists. The store answers pages by the CORS rules
/// of crate's README, and crate by those of quay's route.
class FakeCrate {
  FakeCrate._(this._api, this._store);

  static Future<FakeCrate> start() async {
    final f = FakeCrate._(
      await HttpServer.bind(InternetAddress.loopbackIPv4, 0),
      await HttpServer.bind(InternetAddress.loopbackIPv4, 0),
    );
    f._api.listen((r) => unawaited(f._serveApi(r).catchError(f._failed)));
    f._store.listen((r) => unawaited(f._serveStore(r).catchError(f._failed)));
    return f;
  }

  final HttpServer _api, _store;

  /// What went wrong here, other than a client that left.
  final errors = <Object>[];

  void _failed(Object e, StackTrace st) {
    if (e is! IOException) errors.add('$e\n$st');
  }

  Uri get url => Uri.parse('http://127.0.0.1:${_api.port}/crate');
  Future<void> close() async {
    await _api.close(force: true);
    await _store.close(force: true);
  }

  /// The largest file sent whole, and the size of a part otherwise.
  int singleUpTo = 1000, partSize = 1000;
  Duration lifetime = const Duration(minutes: 15);

  /// The user of every token.
  String user = 'ada';

  /// What the store answers next to a part, in turn: a status with a code, or
  /// 0 to end the connection.
  final failParts = <int, List<(int, String)>>{};

  /// Answers of crate's to calls whose path ends so, in turn: a status, and a
  /// reason. They come after the call took effect.
  final failCalls = <String, List<(int, String)>>{};

  /// Holds every answer of the store, or of crate to `uploads`.
  Completer<void>? holdStore, holdCreate;

  /// Leaves bodies unread, as a network that takes nothing.
  bool deaf = false;

  /// How long the store takes for a part.
  Duration slow = Duration.zero;

  final calls = <String>[];
  final apiHeaders = <Map<String, String>>[];
  final puts = <StorageCall>[];
  final files = <String, Map<String, Object?>>{};
  final parts = <String, Map<int, Uint8List>>{};
  int atOnce = 0, mostAtOnce = 0, expired = 0;
  int _next = 0, _signatures = 0;

  Uint8List content(String key) =>
      Uint8List.fromList([for (final n in parts[key]!.keys.toList()..sort()) ...parts[key]![n]!]);

  int _count(Map<String, Object?> f) {
    final size = int.parse(f['size']! as String);
    return size <= singleUpTo ? 1 : (size / partSize).ceil();
  }

  Map<String, Object?> _address(Map<String, Object?> f, int n) {
    final size = int.parse(f['size']! as String), count = _count(f);
    final each = count == 1 ? size : partSize;
    final length = min(each, size - (n - 1) * each);
    final until = DateTime.now().toUtc().add(lifetime);
    return {
      'number': n,
      if (n > 1) 'offset': '${(n - 1) * each}',
      'size': '$length',
      'method': 'PUT',
      'url': Uri(
        scheme: 'http',
        host: '127.0.0.1',
        port: _store.port,
        path: '/files/app-1/${f['key']}',
        queryParameters: {
          if (count > 1) ...{'partNumber': '$n', 'uploadId': 'up'},
          'sig': '${++_signatures}',
          'until': '${until.microsecondsSinceEpoch}',
          'length': '$length',
        },
      ).toString(),
      'headers': {
        'Content-Length': '$length',
        if (count == 1) 'Content-Type': f['contentType'],
        if (count == 1 && f['sha256'] != '') 'X-Amz-Checksum-Sha256': f['sha256'],
      },
      'expireTime': until.toIso8601String(),
    };
  }

  Future<void> _serveApi(HttpRequest r) async {
    final res = r.response, headers = _headers(r);
    if (headers['origin'] case final origin?) {
      res.headers.set('Access-Control-Allow-Origin', origin);
    }
    if (r.method == 'OPTIONS') {
      res.headers
        ..set('Access-Control-Allow-Methods', 'GET, POST, DELETE')
        ..set(
          'Access-Control-Allow-Headers',
          'Authorization, Content-Type, X-Client-Platform, X-Client-Version',
        );
      return res.close();
    }
    final text = await utf8.decodeStream(r);
    final path = r.uri.path.replaceFirst('/crate', '');
    calls.add('${r.method} $path${r.uri.hasQuery ? '?${r.uri.query}' : ''}');
    apiHeaders.add(headers);
    if (path.endsWith('/uploads')) await holdCreate?.future;
    var (status, body) = _answer(
      r.method,
      path,
      r.uri.queryParameters,
      text.isEmpty ? {} : jsonDecode(text) as Map<String, Object?>,
    );
    for (final e in failCalls.entries) {
      if (path.endsWith(e.key) && e.value.isNotEmpty) {
        final (s, reason) = e.value.removeAt(0);
        (status, body) = (s, _problem(s, reason));
      }
    }
    res
      ..statusCode = status
      ..headers.contentType = ContentType.json
      ..write(jsonEncode(body));
    await res.close();
  }

  static Map<String, Object?> _problem(int status, String reason) => {
    'status': status,
    'code': 'FAILED_PRECONDITION',
    'detail': reason,
    'details': [
      {
        '@type': 'type.googleapis.com/google.rpc.ErrorInfo',
        'reason': reason,
        'domain': 'crate.luminyra.dev',
      },
    ],
  };

  (int, Object) _answer(
    String method,
    String path,
    Map<String, String> q,
    Map<String, Object?> body,
  ) {
    final now = DateTime.now().toUtc().toIso8601String();
    if (method == 'POST' && path == '/v1/files/uploads') {
      if (body['purpose'] == 'nothing') return (400, _problem(400, 'CRATE_UNKNOWN_PURPOSE'));
      final f = files['$user/f${++_next}'] = {
        'key': '$user/f$_next',
        'uploader': user,
        ...body,
        'status': 'FILE_STATUS_PENDING',
        'createTime': now,
      };
      final count = _count(f);
      return (
        200,
        {
          'file': f,
          'partCount': count,
          'partSize': '$partSize',
          'parts': [for (var n = 1; n <= min(count, 100); n++) _address(f, n)],
        },
      );
    }
    if (method == 'POST' && path == '/v1/files/downloads') {
      return (
        200,
        {
          'downloads': [
            for (final k in body['keys']! as List<Object?>)
              if (files[k] case final f? when f['status'] == 'FILE_STATUS_READY')
                {
                  'file': f,
                  'url': 'https://store.test/$k?sig=1',
                  'expireTime': now,
                  'variantUrls': {
                    for (final v in body['variants'] as List<Object?>? ?? const [])
                      v! as String: 'https://img.test/$v/$k',
                  },
                },
          ],
        },
      );
    }
    if (method == 'GET' && path == '/v1/files') {
      final all = [
        for (final f in files.values.toList().reversed)
          if (f['status'] == 'FILE_STATUS_READY' &&
              (q['purpose'] == null || f['purpose'] == q['purpose']))
            f,
      ];
      final from = int.parse(q['pageToken'] ?? '0'), size = int.parse(q['pageSize'] ?? '50');
      return (
        200,
        {
          'files': all.skip(from).take(size).toList(),
          if (all.length > from + size) 'nextPageToken': '${from + size}',
        },
      );
    }
    final [_, _, _, uploader, last] = path.split('/');
    final [name, ...verb] = last.split(':');
    final key = '${Uri.decodeComponent(uploader)}/${Uri.decodeComponent(name)}';
    if (method == 'DELETE') {
      files.remove(key);
      return (200, const <String, Object?>{});
    }
    final f = files[key];
    if (f == null) return (404, _problem(404, 'CRATE_NOT_FOUND'));
    if (verb.single == 'partAddresses') {
      final numbers = (body['numbers']! as List<Object?>).cast<int>();
      if (numbers.length > 100) return (400, _problem(400, 'CRATE_INVALID_ARGUMENT'));
      return (
        200,
        {
          'parts': [for (final n in numbers) _address(f, n)],
        },
      );
    }
    if ((parts[key]?.length ?? 0) != _count(f)) return (400, _problem(400, 'CRATE_NOT_UPLOADED'));
    f
      ..['status'] = 'FILE_STATUS_READY'
      ..['completeTime'] = now;
    return (200, f);
  }

  static Map<String, String> _headers(HttpRequest r) {
    final out = <String, String>{};
    r.headers.forEach((k, v) => out[k.toLowerCase()] = v.join(','));
    return out;
  }

  Future<void> _serveStore(HttpRequest r) async {
    final res = r.response, headers = _headers(r), q = r.uri.queryParameters;
    if (headers['origin'] != null) res.headers.set('Access-Control-Allow-Origin', '*');
    if (r.method == 'OPTIONS') {
      final asked = (headers['access-control-request-headers'] ?? '')
          .split(',')
          .map((h) => h.trim())
          .where((h) => h.isNotEmpty);
      if (asked.every({'content-type', 'x-amz-checksum-sha256'}.contains)) {
        res.headers
          ..set('Access-Control-Allow-Methods', 'GET, PUT')
          ..set('Access-Control-Allow-Headers', 'content-type, x-amz-checksum-sha256');
      } else {
        res
          ..headers.removeAll('Access-Control-Allow-Origin')
          ..statusCode = 403;
      }
      return res.close();
    }
    final call = StorageCall(r.method, r.uri, headers);
    puts.add(call);
    mostAtOnce = max(mostAtOnce, ++atOnce);
    try {
      if (deaf) {
        // Reads nothing until the client gives up.
        await Completer<void>().future.timeout(const Duration(seconds: 2), onTimeout: () {});
        return;
      }
      final late = DateTime.now().microsecondsSinceEpoch > int.parse(q['until']!);
      if (late) expired++;
      final data = BytesBuilder(copy: false);
      await r.forEach(data.add);
      if (slow > Duration.zero) await Future<void>.delayed(slow);
      await holdStore?.future;
      final fail = failParts[call.part];
      var (status, code) = fail == null || fail.isEmpty ? (200, '') : fail.removeAt(0);
      if (status == 0) {
        (await res.detachSocket(writeHeaders: false)).destroy();
        return;
      }
      if (late) (status, code) = (403, 'AccessDenied');
      if (status == 200 && '${data.length}' != q['length']) (status, code) = (400, 'BadRequest');
      res.statusCode = status;
      if (status == 200) {
        final key = Uri.decodeComponent(r.uri.path).replaceFirst('/files/app-1/', '');
        (parts[key] ??= {})[call.part] = data.takeBytes();
      } else {
        res.write('<?xml version="1.0"?><Error><Code>$code</Code></Error>');
      }
      await res.close();
    } finally {
      atOnce--;
    }
  }
}
