import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';

const _cdn = 'https://images.luminyra.dev/luminyra/assets/sha256/';
const _androidResources = 'android/app/src/main/res/';
const _platforms = ['android', 'ios', 'macos', 'windows'];
const _timeout = Duration(seconds: 20);

Future<void> main(List<String> args) async {
  if (args.isEmpty ||
      ![..._platforms, 'all'].contains(args.first) ||
      args.length > (args.first == 'android' ? 2 : 1)) {
    stderr.writeln(
      'Usage: dart tool/native_icons.dart '
      '<android [res-directory]|ios|macos|windows|all>',
    );
    exitCode = 64;
    return;
  }

  final example = File.fromUri(Platform.script).parent.parent.uri;
  final manifest = File.fromUri(example.resolve('tool/native_icons.json'));
  final cache = Directory.fromUri(example.resolve('.native-icons-cache/'));
  final offline = Platform.environment['SAIL_NATIVE_ICONS_OFFLINE'] == '1';
  final client = HttpClient()..connectionTimeout = _timeout;

  var current = manifest.path;
  try {
    final platforms = args.first == 'all' ? _platforms : [args.first];
    final entries = jsonDecode(await manifest.readAsString()) as Map<String, Object?>;
    for (final MapEntry(key: path, value: spec) in entries.entries) {
      if (!platforms.contains(path.split('/').first)) continue;
      current = path;
      final [digest as String, length as int] = spec as List;
      final output = path.startsWith(_androidResources)
          ? File.fromUri(
              (args.length == 2
                      ? Directory(args[1]).uri
                      : example.resolve('build/native-icons/android/'))
                  .resolve(path.substring(_androidResources.length)),
            )
          : File.fromUri(example.resolve(path));
      final stored = File.fromUri(cache.uri.resolve(digest));

      if (await _matches(output, digest, length) != null) continue;
      var bytes = await _matches(stored, digest, length);
      if (bytes == null) {
        if (offline) {
          throw StateError('offline and no verified cache entry for $digest');
        }
        final extension = path.split('.').last;
        bytes = await _download(client, Uri.parse('$_cdn$digest.$extension'), digest, length);
        await _write(stored, bytes, digest);
      }
      await _write(output, bytes, digest);
    }
  } catch (error) {
    stderr.writeln('Could not prepare Sail native icon $current: $error');
    exitCode = 1;
  } finally {
    client.close(force: true);
  }
}

Future<Uint8List?> _matches(File file, String digest, int length) async {
  try {
    if (await file.length() != length) return null;
    final bytes = await file.readAsBytes();
    return sha256.convert(bytes).toString() == digest ? bytes : null;
  } on PathNotFoundException {
    return null;
  }
}

Future<Uint8List> _download(HttpClient client, Uri url, String digest, int length) async {
  final request = await client.getUrl(url).timeout(_timeout);
  request.followRedirects = false;
  final response = await request.close().timeout(_timeout);
  if (response.statusCode != HttpStatus.ok) {
    throw StateError('HTTP ${response.statusCode} from $url');
  }

  final body = BytesBuilder(copy: false);
  await for (final chunk in response.timeout(_timeout)) {
    if (body.length + chunk.length > length) {
      throw StateError('unexpected size from $url');
    }
    body.add(chunk);
  }
  final bytes = body.takeBytes();
  if (bytes.length != length || sha256.convert(bytes).toString() != digest) {
    throw StateError('SHA-256 or size mismatch from $url');
  }
  return bytes;
}

// Stage verified bytes beside their destination; concurrent builds never read
// a partially written image or cache entry.
Future<void> _write(File file, Uint8List bytes, String digest) async {
  await file.parent.create(recursive: true);
  final temporary = await file.parent.createTemp('.native-icon-');
  try {
    final staged = File.fromUri(temporary.uri.resolve('image'));
    await staged.writeAsBytes(bytes, flush: true);
    try {
      await staged.rename(file.path);
    } on FileSystemException {
      if (await _matches(file, digest, bytes.length) == null) rethrow;
    }
  } finally {
    await temporary.delete(recursive: true);
  }
}
