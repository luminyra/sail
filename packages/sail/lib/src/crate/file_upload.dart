import 'dart:async';
import 'dart:math';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

import '../errors.dart';
import '../http/client.dart';
import '../proto/crate/v1/resources.pb.dart' as pb;
import '../retry.dart';
import '../storage.dart';
import 'crate_client.dart';

/// A file to upload, read a range at a time, and a range again when sending
/// it failed, so that a large file is never held in memory.
///
/// ```dart
/// UploadSource(await file.length(), file.openRead) // dart:io's File, or an XFile
/// UploadSource.bytes(bytes)
/// ```
class UploadSource {
  /// A file of exactly [size] bytes, of which [read] returns those from
  /// `start`, inclusive, to `end`, exclusive. Several ranges may be read at
  /// once.
  const UploadSource(this.size, this.read);

  /// A file that is in memory already.
  UploadSource.bytes(Uint8List bytes)
    : this(bytes.length, (start, end) => Stream.value(Uint8List.sublistView(bytes, start, end)));

  /// The size in bytes.
  final int size;

  /// Reads a range.
  final Stream<List<int>> Function(int start, int end) read;
}

/// Thrown by an upload that the app canceled.
class UploadCanceledException extends SailException {
  /// Creates the exception.
  const UploadCanceledException() : super('SAIL_CANCELED', 'The upload was canceled.');
}

/// One upload to crate, from its creation to its completion.
class FileUpload {
  /// Prepares the upload of [source]; [run] does it.
  FileUpload(
    this._crate,
    this._storage,
    this.source, {
    required this.purpose,
    required this.contentType,
    required this.name,
    required this.sha256,
    required this.parallel,
    this.onProgress,
  });

  final CrateClient _crate;
  final http.Client _storage;

  /// The file.
  final UploadSource source;

  /// What it is for, in crate's configuration.
  final String purpose;

  /// Its type.
  final String contentType;

  /// Its name, or empty.
  final String name;

  /// Its Base64 SHA-256, or empty.
  final String sha256;

  /// How many parts are sent at once.
  final int parallel;

  /// Hears how far it is.
  final void Function(int sent, int total)? onProgress;

  final _stopped = Completer<void>();
  Object? _why;
  StackTrace? _where;

  final _clock = Stopwatch()..start();
  final _signed = <int, ({pb.PartAddress address, Duration at})>{};
  Duration? _lifetime;
  Future<void>? _asking;
  String _key = '';
  int _count = 0;
  int _next = 1;

  final _sent = <int, int>{};
  int _reported = 0;
  Future<void>? _discarding;

  /// Ends the upload with an [UploadCanceledException].
  void cancel() => _stop(const UploadCanceledException(), StackTrace.current);

  /// Completes when a file that was not completed is deleted, or could not
  /// be.
  Future<void> get discarded => _discarding ?? Future.value();

  void _stop(Object why, StackTrace where) {
    if (_stopped.isCompleted) return;
    _why = why;
    _where = where;
    _stopped.complete();
  }

  Never _fail() => Error.throwWithStackTrace(_why!, _where!);

  /// [f], unless the upload stops first.
  Future<T> _orStopped<T>(Future<T> f) => Future.any([f, _stopped.future.then<T>((_) => _fail())]);

  Future<T> _retrying<T>(Future<T> Function() f) => _orStopped(
    retrying(
      () {
        if (_stopped.isCompleted) _fail();
        return f();
      },
      attempts: _crate.attempts,
      delay: _crate.retryDelay,
    ),
  );

  /// Uploads the file and returns it completed. A file that is not completed
  /// is deleted.
  Future<pb.File> run() async {
    if (_stopped.isCompleted) _fail();
    final creating = _crate.createUpload(
      purpose: purpose,
      contentType: contentType,
      size: source.size,
      name: name,
      sha256: sha256,
    );
    try {
      await _orStopped(creating);
    } on UploadCanceledException {
      // crate may allow it yet.
      _discarding = creating.then((r) => _discard(r.file.key)).onError((_, _) {});
      rethrow;
    }
    final created = await creating;
    final key = _key = created.file.key;
    try {
      _count = created.partCount;
      if (created.parts.isNotEmpty) {
        final first = created.parts.first;
        // By crate's clock at both ends: the device's may be wrong.
        final lifetime = first.expireTime.toDateTime().difference(
          created.file.createTime.toDateTime(),
        );
        if (first.hasExpireTime() && created.file.hasCreateTime() && !lifetime.isNegative) {
          _lifetime = lifetime;
        }
        _keep(created.parts, _clock.elapsed);
      }
      await Future.wait([for (var i = 0; i < min(parallel, _count); i++) _work()]);
      if (_stopped.isCompleted) _fail();
      return await _retrying(() => _crate.completeUpload(key));
    } on Object catch (e, st) {
      _stop(e, st);
      _discarding = _discard(key);
      rethrow;
    }
  }

  Future<void> _discard(String key) async {
    try {
      await _crate.deleteFile(key);
    } on Exception {
      // crate deletes it by itself once the time to complete it is over.
    }
  }

  /// Sends parts until none is left. The first that fails stops the others.
  Future<void> _work() async {
    while (!_stopped.isCompleted && _next <= _count) {
      try {
        await _send(_next++);
      } on Object catch (e, st) {
        _stop(e, st);
      }
    }
  }

  Future<void> _send(int number) async {
    var since = Duration.zero;
    for (var attempt = 1; ; attempt++) {
      final part = await _orStopped(_address(number, since));
      final from = part.offset.toInt(), size = part.size.toInt();
      Duration? asked;
      try {
        await sendToStorage(
          _storage,
          method: part.method.isEmpty ? 'PUT' : part.method,
          url: Uri.parse(part.url),
          headers: part.headers,
          data: source.read(from, from + size),
          size: size,
          // A browser says only at the end that the bytes left.
          onSent: inBrowser ? null : (sent) => _progress(number, sent),
          abort: _stopped.future,
          stall: _crate.stallTimeout,
        );
        _signed.remove(number);
        _progress(number, size);
        return;
      } on SourceFailure catch (e) {
        e.raise();
      } on Exception catch (e) {
        if (_stopped.isCompleted) _fail();
        if (attempt >= _crate.attempts || e is SailException && !_mayPass(e)) rethrow;
        asked = e is SailException ? e.retryAfter : null;
      }
      _sent[number] = 0;
      // The address may be why, so the next attempt gets a new one.
      since = _clock.elapsed;
      final wait = _crate.retryDelay * (1 << (attempt - 1));
      await _orStopped(Future<void>.delayed(asked != null && asked > wait ? asked : wait));
    }
  }

  /// Whether the storage may take a part that it refused with [e]. It says
  /// 403 for an address that has expired.
  static bool _mayPass(SailException e) =>
      e.isTransient || e.status == 403 || e.metadata['storage'] == 'RequestTimeout';

  void _progress(int number, int sent) {
    _sent[number] = sent;
    final all = _sent.values.fold(0, (a, b) => a + b);
    // A part sent again does not take back what was told.
    if (all <= _reported || _stopped.isCompleted) return;
    _reported = all;
    onProgress?.call(all, source.size);
  }

  void _keep(Iterable<pb.PartAddress> parts, Duration at) {
    for (final p in parts) {
      _signed[p.number] = (address: p, at: at);
    }
  }

  bool _expired(int number) {
    final lifetime = _lifetime, at = _signed[number]?.at;
    if (at == null) return true;
    if (lifetime == null) return false;
    final margin = lifetime ~/ 4;
    const most = Duration(seconds: 30);
    return _clock.elapsed - at > lifetime - (margin > most ? most : margin);
  }

  /// The address of a part, signed after [since] and not about to expire.
  Future<pb.PartAddress> _address(int number, Duration since) async {
    while (true) {
      final known = _signed[number];
      if (known != null && known.at >= since && !_expired(number)) return known.address;
      if (_asking case final asking?) {
        await asking;
        continue;
      }
      await (_asking = _ask(number).whenComplete(() => _asking = null));
      return _signed[number]?.address ??
          (throw SailException('INTERNAL', 'crate returned no address of part $number.'));
    }
  }

  /// Gets new addresses of [number] and of the parts after it that need one,
  /// as many as crate returns at once.
  Future<void> _ask(int number) async {
    final numbers = [number];
    for (var n = _next; n <= _count && numbers.length < CrateClient.maxBatch; n++) {
      if (n != number && _expired(n)) numbers.add(n);
    }
    final at = _clock.elapsed;
    _signed.remove(number);
    _keep(await _retrying(() => _crate.getPartAddresses(_key, numbers)), at);
  }
}
