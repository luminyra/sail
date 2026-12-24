// A stand-in for an S3 store, for tool/e2e.sh without Docker: it keeps what
// is PUT, whole or in parts, in memory, and gives it back. It checks no
// signature, but what one covers: every signed header must be there, and
// nothing that has no business at a store, such as the user's token. The
// first attempt at the second part of every upload fails, as it may in life.
// Pages are answered by the CORS rules that crate's README gives.
//
//   dart tool/s3_stand_in.dart 19000
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

class Upload {
  Upload(this.key, this.type);
  final String key;
  final ContentType? type;
  final parts = <int, Uint8List>{};
  bool failed = false;
}

const allowed = {'content-type', 'x-amz-checksum-sha256'};

final objects = <String, (Uint8List, ContentType?)>{};
final uploads = <String, Upload>{};
int started = 0;

Future<void> main(List<String> args) async {
  final server = await HttpServer.bind(InternetAddress.loopbackIPv4, int.parse(args.first));
  server.listen((r) async {
    try {
      await serve(r);
    } on IOException {
      // The client left, as one that canceled does.
    }
  });
}

Future<void> refuse(HttpResponse res, int status, String code) {
  res
    ..statusCode = status
    ..headers.contentType = ContentType('application', 'xml')
    ..write('<Error><Code>$code</Code></Error>');
  return res.close();
}

Future<void> serve(HttpRequest r) async {
  final res = r.response, h = r.headers, q = r.uri.queryParameters;
  final key = r.uri.path;
  if (h.value('origin') != null) res.headers.set('Access-Control-Allow-Origin', '*');
  if (r.method == 'OPTIONS') {
    final asked = (h.value('access-control-request-headers') ?? '')
        .split(',')
        .map((n) => n.trim().toLowerCase())
        .where((n) => n.isNotEmpty);
    if (!asked.every(allowed.contains)) {
      stderr.writeln('a page asked for headers beyond the rules: ${asked.toList()}');
      return refuse(res, 403, 'AccessForbidden');
    }
    res.headers
      ..set('Access-Control-Allow-Methods', 'GET, PUT')
      ..set('Access-Control-Allow-Headers', allowed.join(', '));
    return res.close();
  }
  final data = BytesBuilder(copy: false);
  await r.forEach(data.add);
  final strangers = <String>[
    if (h.value('authorization')?.startsWith('Bearer') ?? false) 'authorization',
    for (final n in ['x-client-platform', 'x-client-version', 'x-ward-app'])
      if (h.value(n) != null) n,
  ];
  final missing = [
    for (final n in (q['X-Amz-SignedHeaders'] ?? '').split(';'))
      if (n.isNotEmpty && h.value(n) == null) n,
  ];
  if (strangers.isNotEmpty || missing.isNotEmpty) {
    stderr.writeln('${r.method} $key: strange $strangers, missing $missing');
    return refuse(res, 403, 'SignatureDoesNotMatch');
  }
  if (r.method == 'POST' && q.containsKey('uploads')) {
    final id = 'upload-${++started}';
    uploads[id] = Upload(key, h.contentType);
    res.write(
      '<InitiateMultipartUploadResult><UploadId>$id</UploadId></InitiateMultipartUploadResult>',
    );
    return res.close();
  }
  if (q['uploadId'] case final id?) {
    final u = uploads[id];
    if (u == null || u.key != key) return refuse(res, 404, 'NoSuchUpload');
    switch (r.method) {
      case 'PUT':
        final n = int.parse(q['partNumber']!);
        if (n == 2 && !u.failed) {
          u.failed = true;
          return refuse(res, 503, 'SlowDown');
        }
        u.parts[n] = data.takeBytes();
        res.headers.set('etag', '"$n-${u.parts[n]!.length}"');
      case 'GET':
        final numbers = u.parts.keys.toList()..sort();
        res.write('<ListPartsResult><IsTruncated>false</IsTruncated>');
        for (final n in numbers) {
          final size = u.parts[n]!.length;
          res.write(
            '<Part><PartNumber>$n</PartNumber><ETag>"$n-$size"</ETag><Size>$size</Size></Part>',
          );
        }
        res.write('</ListPartsResult>');
      case 'POST':
        final numbers = RegExp(
          r'<PartNumber>(\d+)</PartNumber>',
        ).allMatches(utf8.decode(data.takeBytes())).map((m) => int.parse(m[1]!));
        final whole = BytesBuilder(copy: false);
        for (final n in numbers) {
          whole.add(u.parts[n]!);
        }
        objects[key] = (whole.takeBytes(), u.type);
        uploads.remove(id);
        res.write(
          '<CompleteMultipartUploadResult><ETag>"$id"</ETag></CompleteMultipartUploadResult>',
        );
      case 'DELETE':
        uploads.remove(id);
        res.statusCode = 204;
    }
    return res.close();
  }
  if (r.method == 'PUT') {
    objects[key] = (data.takeBytes(), h.contentType);
  } else if (r.method == 'DELETE') {
    objects.remove(key);
    res.statusCode = 204;
  } else if (objects[key] case (final bytes, final type)?) {
    res.headers
      ..contentType = type
      ..contentLength = bytes.length
      ..set('etag', '"${bytes.length}"');
    if (r.method != 'HEAD') res.add(bytes);
  } else {
    return refuse(res, 404, 'NoSuchKey');
  }
  return res.close();
}
