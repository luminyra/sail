@TestOn('vm')
library;

import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:sail/crate.dart' as crate;
import 'package:sail/sail.dart';
import 'package:test/test.dart';

import 'support/fake_crate.dart';

void main() {
  late FakeCrate fake;
  late CrateClient client;

  CrateClient connect({Duration stall = const Duration(minutes: 1), int attempts = 4}) =>
      CrateClient(
        baseUrl: fake.url,
        token: () async => AccessToken('at', DateTime.now().add(const Duration(hours: 1))),
        attempts: attempts,
        retryDelay: const Duration(milliseconds: 5),
        stallTimeout: stall,
        language: 'zh-CN',
        client: const ClientInfo(platform: 'ios', version: '2.0.0'),
      );

  setUp(() async {
    fake = await FakeCrate.start();
    client = connect();
  });
  tearDown(() async {
    fake.holdStore?.complete();
    fake.holdStore = null;
    await client.close();
    await fake.close();
    expect(fake.errors, isEmpty);
  });

  Uint8List bytes(int n) => Uint8List.fromList(List.generate(n, (i) => (i * 7 + i ~/ 251) % 256));

  Future<CrateFile> send(
    UploadSource source, {
    int parallel = 3,
    void Function(int, int)? onProgress,
    Future<void>? cancel,
    String sha256 = '',
    String purpose = 'document',
  }) => client.upload(
    source,
    purpose: purpose,
    contentType: 'application/pdf',
    name: 'a.pdf',
    sha256: sha256,
    parallel: parallel,
    onProgress: onProgress,
    cancel: cancel,
  );

  /// The file is deleted soon after a failure, which does not wait for it.
  Future<void> forgotten() async {
    for (var i = 0; i < 200 && fake.files.isNotEmpty; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 5));
    }
    expect(fake.files, isEmpty, reason: 'deleted at crate');
  }

  test('a small file goes whole, with the signed headers and nothing of the user\'s', () async {
    final data = bytes(900);
    final progress = <int>[];
    final f = await send(
      UploadSource.bytes(data),
      sha256: 'c2hh',
      onProgress: (sent, total) {
        expect(total, 900);
        progress.add(sent);
      },
    );
    expect((f.key, f.status, f.name), ('ada/f1', FileStatus.FILE_STATUS_READY, 'a.pdf'));
    expect(fake.content(f.key), data);
    expect(progress, [900]);
    expect(fake.calls, ['POST /v1/files/uploads', 'POST /v1/files/ada/f1:complete']);
    expect(fake.apiHeaders.first['authorization'], 'Bearer at');
    expect(fake.apiHeaders.first['x-client-version'], '2.0.0');
    final put = fake.puts.single;
    expect(put.method, 'PUT');
    final own = {'host', 'user-agent', 'accept-encoding', 'connection'};
    expect(
      {
        for (final h in put.headers.entries)
          if (!own.contains(h.key)) h.key: h.value,
      },
      {'content-length': '900', 'content-type': 'application/pdf', 'x-amz-checksum-sha256': 'c2hh'},
    );
  });

  test('a large file goes in parts, a few at a time, read from a file', () async {
    final data = bytes(250 * 1000 + 17);
    final dir = Directory.systemTemp.createTempSync('sail');
    addTearDown(() => dir.deleteSync(recursive: true));
    final file = File('${dir.path}/a.pdf')..writeAsBytesSync(data);
    fake.slow = const Duration(milliseconds: 2);
    final progress = <int>[];
    final f = await send(
      UploadSource(file.lengthSync(), file.openRead),
      parallel: 4,
      onProgress: (sent, _) => progress.add(sent),
    );
    expect(fake.content(f.key), data);
    expect(fake.puts.length, 251);
    expect(fake.mostAtOnce, 4);
    // crate gives the first 100 addresses, and then as many as asked for.
    expect(fake.calls.where((c) => c.endsWith(':partAddresses')).length, 2);
    expect(progress, [...progress]..sort());
    expect(progress.last, data.length);
  });

  test('a part that fails is sent again, alone and to a new address', () async {
    fake.failParts.addAll({
      2: [(503, 'SlowDown'), (0, '')],
      3: [(403, 'AccessDenied')],
      4: [(400, 'RequestTimeout')],
    });
    final data = bytes(4500);
    final progress = <int>[];
    final f = await send(UploadSource.bytes(data), onProgress: (sent, _) => progress.add(sent));
    expect(fake.content(f.key), data);
    List<int> signatures(int n) => [
      for (final p in fake.puts)
        if (p.part == n) p.signature,
    ];
    expect([for (var n = 1; n <= 5; n++) signatures(n).length], [1, 3, 2, 2, 1]);
    expect(signatures(2).toSet().length, 3);
    expect(progress, [...progress]..sort(), reason: 'never back');
    expect(progress.last, 4500);
  });

  test('addresses are renewed before they expire', () async {
    fake
      ..lifetime = const Duration(milliseconds: 400)
      ..slow = const Duration(milliseconds: 60);
    final data = bytes(30 * 1000);
    final f = await send(UploadSource.bytes(data), parallel: 2);
    expect(fake.content(f.key), data);
    expect(fake.puts.length, 30);
    expect(fake.expired, 0);
    expect(fake.calls.where((c) => c.endsWith(':partAddresses')).length, greaterThan(1));
  });

  test('what the storage refuses for good ends the upload', () async {
    fake
      ..failParts[2] = [(400, 'BadDigest')]
      ..slow = const Duration(milliseconds: 10);
    await expectLater(
      send(UploadSource.bytes(bytes(20 * 1000))),
      throwsA(
        isA<SailException>()
            .having((e) => e.code, 'code', 'UPLOAD_FAILED')
            .having((e) => e.status, 'status', 400)
            .having((e) => e.metadata, 'metadata', {'storage': 'BadDigest'}),
      ),
    );
    await forgotten();
    final sent = fake.puts.length;
    expect(sent, lessThan(8), reason: 'the others stop');
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(fake.puts.length, sent);
  });

  test('a part is given up after so many attempts', () async {
    fake.failParts[1] = [for (var i = 0; i < 9; i++) (500, 'InternalError')];
    await expectLater(
      send(UploadSource.bytes(bytes(10))),
      throwsA(isA<SailException>().having((e) => e.kind, 'kind', ErrorKind.unavailable)),
    );
    expect(fake.puts.length, 4);
    await forgotten();
  });

  test('crate\'s refusals keep their reason', () async {
    await expectLater(
      send(UploadSource.bytes(bytes(10)), purpose: 'nothing'),
      throwsA(
        isA<SailException>()
            .having((e) => e.code, 'code', 'CRATE_UNKNOWN_PURPOSE')
            .having((e) => e.domain, 'domain', 'crate.luminyra.dev'),
      ),
    );
    expect(fake.puts, isEmpty);
  });

  test('completing is tried again after a lost answer', () async {
    fake.failCalls[':complete'] = [(503, 'CRATE_STORAGE_UNAVAILABLE'), (504, '')];
    final f = await send(UploadSource.bytes(bytes(10)));
    expect(f.status, FileStatus.FILE_STATUS_READY);
    expect(fake.calls.where((c) => c.endsWith(':complete')).length, 3);
  });

  group('canceling', () {
    test('while parts are under way ends them at once and deletes the file', () async {
      fake.holdStore = Completer<void>();
      final cancel = Completer<void>();
      final done = expectLater(
        send(UploadSource.bytes(bytes(9000)), cancel: cancel.future),
        throwsA(
          isA<UploadCanceledException>().having((e) => e.isTransient, 'isTransient', isFalse),
        ),
      );
      while (fake.puts.length < 3) {
        await Future<void>.delayed(const Duration(milliseconds: 2));
      }
      final since = Stopwatch()..start();
      cancel.complete();
      await done;
      expect(since.elapsedMilliseconds, lessThan(500));
      await forgotten();
      expect(fake.puts.length, 3);
    });

    test('before crate answered deletes what it allowed', () async {
      fake.holdCreate = Completer<void>();
      final cancel = Completer<void>();
      final done = expectLater(
        send(UploadSource.bytes(bytes(10)), cancel: cancel.future),
        throwsA(isA<UploadCanceledException>()),
      );
      while (fake.calls.isEmpty) {
        await Future<void>.delayed(const Duration(milliseconds: 2));
      }
      cancel.complete();
      await done;
      expect(fake.files, isEmpty);
      fake.holdCreate!.complete();
      while (!fake.calls.any((c) => c.startsWith('DELETE'))) {
        await Future<void>.delayed(const Duration(milliseconds: 2));
      }
      await forgotten();
      expect(fake.puts, isEmpty);
    });

    test('after the end changes nothing', () async {
      final cancel = Completer<void>();
      final f = await send(UploadSource.bytes(bytes(10)), cancel: cancel.future);
      cancel.complete();
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(fake.files.keys, [f.key]);
    });

    test('signing out ends the uploads and forgets them first', () async {
      fake.holdStore = Completer<void>();
      final sail = Sail(
        SailConfig(ward: Uri.parse('http://127.0.0.1:9'), appId: 'app-1', crate: fake.url),
      );
      await sail.session.start(
        Tokens(
          accessToken: 'at',
          accessTokenExpires: DateTime.now().add(const Duration(hours: 1)),
          refreshToken: '',
        ),
      );
      final done = expectLater(
        sail.crate.upload(
          UploadSource.bytes(bytes(10)),
          purpose: 'document',
          contentType: 'application/pdf',
        ),
        throwsA(isA<UploadCanceledException>()),
      );
      while (fake.puts.isEmpty) {
        await Future<void>.delayed(const Duration(milliseconds: 2));
      }
      await sail.signOut();
      expect(fake.files, isEmpty);
      await done;
    });
  });

  test('a part of which nothing moves is sent again', () async {
    client = connect(stall: const Duration(milliseconds: 150), attempts: 2);
    fake
      ..singleUpTo = 1 << 30
      ..deaf = true;
    const size = 32 << 20;
    final done = send(UploadSource(size, _zeros));
    while (fake.puts.isEmpty) {
      await Future<void>.delayed(const Duration(milliseconds: 5));
    }
    fake.deaf = false;
    await done;
    expect(fake.puts.length, 2);
  });

  test('a large file is read as the network takes it, not into memory', () async {
    fake
      ..singleUpTo = 1 << 30
      ..deaf = true;
    var read = 0;
    Stream<List<int>> counting(int start, int end) => _zeros(start, end).map((c) {
      read += c.length;
      return c;
    });
    final cancel = Completer<void>();
    const size = 256 << 20;
    final done = expectLater(
      send(UploadSource(size, counting), cancel: cancel.future),
      throwsA(isA<UploadCanceledException>()),
    );
    await Future<void>.delayed(const Duration(milliseconds: 500));
    expect(read, inInclusiveRange(1, 32 << 20));
    cancel.complete();
    await done;
    final then = read;
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(read, then, reason: 'and no more once canceled');
  });

  test('a file that is not as announced, or cannot be read', () async {
    Stream<List<int>> of(int n) => Stream.value(Uint8List(n));
    for (final n in [9, 11]) {
      await expectLater(
        send(UploadSource(10, (_, _) => of(n))),
        throwsA(isA<SailException>().having((e) => e.code, 'code', 'UPLOAD_FAILED')),
      );
      await forgotten();
    }
    await expectLater(
      send(UploadSource(10, File('/nowhere/at/all').openRead)),
      throwsA(isA<FileSystemException>()),
    );
    expect(fake.parts, isEmpty);
    await forgotten();
    expect(() => send(UploadSource.bytes(bytes(1)), parallel: 0), throwsArgumentError);
  });

  test('downloads with variants, lists and deletion', () async {
    final keys = <String>[];
    for (var i = 0; i < 5; i++) {
      keys.add((await send(UploadSource.bytes(bytes(10 + i)))).key);
    }
    final d = await client.getDownloadUrls([keys[1], 'bob/x', keys[0]], variants: ['thumb']);
    expect(d.map((x) => x.file.key), [keys[1], keys[0]]);
    expect(d.first.variantUrls, {'thumb': 'https://img.test/thumb/${keys[1]}'});
    expect(d.first.hasExpireTime(), isTrue);
    fake.calls.clear();
    final all = await client.files(purpose: 'document', pageSize: 2).toList();
    expect(all.map((f) => f.key), keys.reversed);
    expect(fake.calls.first, 'GET /v1/files?purpose=document&pageSize=2');
    expect(fake.calls.length, 3);
    await client.deleteFile(keys.first);
    await client.deleteFile(keys.first);
    expect((await client.listFiles()).files.length, 4);
    // Keys are two segments, each encoded.
    await client.deleteFile('agent:x y/ü');
    expect(fake.calls.last, 'DELETE /v1/files/agent%3Ax%20y/%C3%BC');
    expect(crate.File(), isA<CrateFile>());
  });

  test('lark\'s uploads are read as the network takes them too', () async {
    // lark signs an address at the same kind of store.
    fake
      ..singleUpTo = 1 << 30
      ..deaf = true;
    const size = 128 << 20;
    final at = await client.createUpload(purpose: 'document', contentType: 'video/mp4', size: size);
    var read = 0;
    final lark = LarkClient(
      baseUrl: Uri.parse('http://127.0.0.1:9'),
      token: () async => AccessToken('at', DateTime.now().add(const Duration(hours: 1))),
      httpClient: _Answer('{"key":"k","method":"PUT","url":"${at.parts.first.url}"}'),
      uploadClient: http.Client(),
    );
    final done = lark
        .upload(
          Int64.ONE,
          MessageKind.MESSAGE_KIND_VIDEO,
          'video/mp4',
          _zeros(0, size).map((c) {
            read += c.length;
            return c;
          }),
          size,
        )
        .then<Object?>((_) => null, onError: (Object e) => e);
    await Future<void>.delayed(const Duration(milliseconds: 400));
    expect(read, inInclusiveRange(1, 32 << 20));
    lark.close();
    await fake.close();
    expect(await done, isNotNull);
  });
}

Stream<List<int>> _zeros(int start, int end) async* {
  final chunk = Uint8List(64 * 1024);
  for (var i = start; i < end; i += chunk.length) {
    yield i + chunk.length <= end ? chunk : Uint8List.sublistView(chunk, 0, min(end - i, 65536));
  }
}

/// Answers everything with one JSON text.
class _Answer extends http.BaseClient {
  _Answer(this.body);
  final String body;
  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    await request.finalize().drain<void>();
    return http.StreamedResponse(Stream.value(body.codeUnits), 200);
  }
}
