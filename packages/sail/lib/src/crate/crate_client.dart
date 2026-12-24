import 'dart:async';

import 'package:fixnum/fixnum.dart';
import 'package:http/http.dart' as http;

import '../client_info.dart';
import '../connection.dart';
import '../proto/crate/v1/crate.pb.dart';
import '../proto/crate/v1/resources.pb.dart' as pb;
import '../service_http.dart';
import '../upgrades.dart';
import '../watch.dart';
import 'file_upload.dart';

/// crate's `File`. `package:sail/sail.dart` exports it under this name, since
/// `File` is dart:io's; `package:sail/crate.dart` has it as `File` too.
typedef CrateFile = pb.File;

/// crate's `Download`, where a file can be read, under a name of its own.
typedef CrateDownload = pb.Download;

/// crate's files for a signed-in user: what they upload, where files are,
/// and which are theirs.
///
/// Files go straight to the app's storage and come from there, at addresses
/// that crate signed, never through crate or a gateway, and never with the
/// user's token. The address of a file is all it takes to read it: keep the
/// file's key, not its address, and do not log addresses.
class CrateClient {
  /// Creates a client of crate at [baseUrl], such as
  /// `https://api.example.com/crate`, that authenticates with the access
  /// tokens of [token]. [uploadClient] sends the files, a client of its own
  /// unless given.
  ///
  /// A part of an upload that fails is sent up to [attempts] times, after
  /// [retryDelay], doubled each time. One of which nothing moves for
  /// [stallTimeout] counts as failed, except in a browser, which does not
  /// tell.
  CrateClient({
    required this.baseUrl,
    required TokenSource token,
    Reauthenticate? reauthenticate,
    this.attempts = 5,
    this.retryDelay = const Duration(milliseconds: 500),
    this.stallTimeout = const Duration(minutes: 1),
    http.Client? httpClient,
    http.Client? uploadClient,
    String? language,
    ClientInfo? client,
    Upgrades? upgrades,
  }) : _http = ServiceHttp(
         baseUrl: baseUrl,
         client: httpClient ?? http.Client(),
         token: token,
         reauthenticate: reauthenticate,
         language: language,
         info: client,
         upgrades: upgrades,
       ),
       _upload = uploadClient ?? httpClient ?? http.Client();

  /// crate's HTTP address.
  final Uri baseUrl;

  /// How often a part, or a call of an upload, is tried.
  final int attempts;

  /// The wait before the first retry.
  final Duration retryDelay;

  /// How long a part may stand still.
  final Duration stallTimeout;

  /// The most keys or part numbers that crate takes in one call.
  static const maxBatch = 100;

  final ServiceHttp _http;
  final http.Client _upload;
  final _uploads = <FileUpload, Future<CrateFile>>{};

  /// A key is `<uploader>/<random>`: two segments.
  static String _file(String key, [String verb = '']) =>
      '/v1/files/${key.split('/').map(segment).join('/')}$verb';

  /// Uploads a file and returns it once it can be downloaded: asks crate for
  /// it, sends its bytes straight to the storage, [parallel] parts at a time,
  /// and completes it.
  ///
  /// [purpose] is one of those in crate's configuration, which say who may
  /// upload what. [sha256], in Base64, makes the storage refuse other
  /// content; crate drops it for a file large enough to go in parts. [name]
  /// is what browsers save the file as.
  ///
  /// [onProgress] hears how many bytes were sent, never less than before; in
  /// a browser after each part. Completing [cancel] ends the upload with an
  /// [UploadCanceledException]:
  ///
  /// ```dart
  /// final cancel = Completer<void>();
  /// final file = await sail.crate.upload(
  ///   UploadSource(await video.length(), video.openRead),
  ///   purpose: 'video',
  ///   contentType: 'video/mp4',
  ///   onProgress: (sent, total) => setState(() => done = sent / total),
  ///   cancel: cancel.future, // cancel.complete() on a tap
  /// );
  /// ```
  ///
  /// A part that fails is sent again, to a new address, as is one whose
  /// address expired. An upload that fails for good or is canceled is deleted
  /// at crate. What crate refuses comes as its reason, such as
  /// `CRATE_TOO_LARGE`; what the storage refuses as `UPLOAD_FAILED`.
  Future<CrateFile> upload(
    UploadSource source, {
    required String purpose,
    required String contentType,
    String name = '',
    String sha256 = '',
    int parallel = 3,
    void Function(int sent, int total)? onProgress,
    Future<void>? cancel,
  }) {
    if (parallel < 1) throw ArgumentError.value(parallel, 'parallel', 'must be at least 1');
    final upload = FileUpload(
      this,
      _upload,
      source,
      purpose: purpose,
      contentType: contentType,
      name: name,
      sha256: sha256,
      parallel: parallel,
      onProgress: onProgress,
    );
    unawaited(cancel?.then((_) => upload.cancel(), onError: (Object _) => upload.cancel()));
    return _uploads[upload] = upload.run().whenComplete(() {
      // Not its value, which is this very future.
      _uploads.remove(upload);
    });
  }

  /// Ends every [upload] that is under way, as on signing out, and waits for
  /// crate to forget them.
  Future<void> cancelUploads() async {
    await Future.wait([
      for (final MapEntry(key: upload, value: file) in _uploads.entries.toList())
        () async {
          upload.cancel();
          try {
            await file;
          } on Object {
            // Its caller hears of it.
          }
          await upload.discarded;
        }(),
    ]);
  }

  // The calls that upload is made of.

  /// Allows one file of exactly this type and size, and returns its key and
  /// the addresses of its first parts. [upload] does this and the rest.
  Future<CreateUploadResponse> createUpload({
    required String purpose,
    required String contentType,
    required int size,
    String name = '',
    String sha256 = '',
  }) => _http.call(
    'POST',
    '/v1/files/uploads',
    CreateUploadRequest(
      purpose: purpose,
      contentType: contentType,
      size: Int64(size),
      name: name,
      sha256: sha256,
    ),
    CreateUploadResponse(),
  );

  /// Returns new addresses of parts of a pending upload, at most [maxBatch].
  Future<List<pb.PartAddress>> getPartAddresses(String key, Iterable<int> numbers) async =>
      (await _http.call(
        'POST',
        _file(key, ':partAddresses'),
        GetPartAddressesRequest(numbers: numbers),
        GetPartAddressesResponse(),
      )).parts;

  /// Makes a file available once all of its parts were sent. Completing it
  /// again changes nothing. Fails with `CRATE_NOT_UPLOADED` while a part is
  /// missing.
  Future<CrateFile> completeUpload(String key) =>
      _http.call('POST', _file(key, ':complete'), CompleteUploadRequest(), pb.File());

  // Files.

  /// Returns where completed files are, at most [maxBatch] in a call, in the
  /// order of [keys]. Those that the user may not read, or that are gone, are
  /// left out. An address works until its `expireTime` and stays the same for
  /// a while, so that it can be cached. [variants] names smaller versions of
  /// images, as the purpose defines them, for `variantUrls`.
  Future<List<CrateDownload>> getDownloadUrls(
    Iterable<String> keys, {
    Iterable<String> variants = const [],
  }) async => (await _http.call(
    'POST',
    '/v1/files/downloads',
    GetDownloadURLsRequest(keys: keys, variants: variants),
    GetDownloadURLsResponse(),
  )).downloads;

  /// Lists the user's own completed files, the last completed first, a page
  /// at a time, all or those of one [purpose].
  Future<ListFilesResponse> listFiles({
    String purpose = '',
    int pageSize = 0,
    String pageToken = '',
  }) => _http.call(
    'GET',
    '/v1/files',
    ListFilesRequest(
      purpose: purpose.isEmpty ? null : purpose,
      pageSize: pageSize == 0 ? null : pageSize,
      pageToken: pageToken.isEmpty ? null : pageToken,
    ),
    ListFilesResponse(),
  );

  /// Every completed file of the user's, fetching pages as needed.
  Stream<CrateFile> files({String purpose = '', int pageSize = 100}) => pages(
    (token) => listFiles(purpose: purpose, pageSize: pageSize, pageToken: token),
    (r) => (r.files, r.nextPageToken),
  );

  /// Deletes a file of the user's, completed or not. Deleting one that is
  /// gone succeeds. Addresses given out before may work until they expire.
  Future<void> deleteFile(String key) =>
      _http.call('DELETE', _file(key), DeleteFileRequest(), DeleteFileResponse());

  /// Ends the uploads and closes the HTTP clients.
  Future<void> close() async {
    await cancelUploads();
    _http.close();
    _upload.close();
  }
}
