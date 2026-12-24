// This is a generated file - do not edit.
//
// Generated from crate/v1/resources.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;
import 'package:protobuf/well_known_types/google/protobuf/timestamp.pb.dart' as $0;

import 'resources.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'resources.pbenum.dart';

/// File is what crate knows of a file. The file itself is in the storage.
class File extends $pb.GeneratedMessage {
  factory File({
    $core.String? key,
    $core.String? uploader,
    $core.String? purpose,
    $core.String? name,
    $core.String? contentType,
    $fixnum.Int64? size,
    $core.String? sha256,
    FileStatus? status,
    $0.Timestamp? createTime,
    $0.Timestamp? completeTime,
    $0.Timestamp? expireTime,
  }) {
    final result = File._();
    if (key != null) result.key = key;
    if (uploader != null) result.uploader = uploader;
    if (purpose != null) result.purpose = purpose;
    if (name != null) result.name = name;
    if (contentType != null) result.contentType = contentType;
    if (size != null) result.size = size;
    if (sha256 != null) result.sha256 = sha256;
    if (status != null) result.status = status;
    if (createTime != null) result.createTime = createTime;
    if (completeTime != null) result.completeTime = completeTime;
    if (expireTime != null) result.expireTime = expireTime;
    return result;
  }

  File._();

  factory File.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      File()..mergeFromBuffer(data, registry);
  factory File.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      File()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'File',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'crate.v1'),
      createEmptyInstance: File.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'key')
    ..aOS(2, _omitFieldNames ? '' : 'uploader')
    ..aOS(3, _omitFieldNames ? '' : 'purpose')
    ..aOS(4, _omitFieldNames ? '' : 'name')
    ..aOS(5, _omitFieldNames ? '' : 'contentType')
    ..aInt64(6, _omitFieldNames ? '' : 'size')
    ..aOS(7, _omitFieldNames ? '' : 'sha256')
    ..aE<FileStatus>(8, _omitFieldNames ? '' : 'status', enumValues: FileStatus.values)
    ..aOM<$0.Timestamp>(9, _omitFieldNames ? '' : 'createTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOM<$0.Timestamp>(10, _omitFieldNames ? '' : 'completeTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOM<$0.Timestamp>(11, _omitFieldNames ? '' : 'expireTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  File clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  File copyWith(void Function(File) updates) =>
      super.copyWith((message) => updates(message as File)) as File;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use File() / File.new instead')
  static File create() => File._();
  static $pb.GeneratedMessage $_createMessage() => File._();
  @$core.override
  File createEmptyInstance() => File._();
  @$core.pragma('dart2js:noInline')
  static File getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<File>(File.$_createMessage);
  static File? _defaultInstance;

  /// Names the file within the app: <uploader>/<random>. The random part
  /// cannot be guessed.
  @$pb.TagNumber(1)
  $core.String get key => $_getSZ(0);
  @$pb.TagNumber(1)
  set key($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearKey() => $_clearField(1);

  /// The ID of the user or machine that the file belongs to, or "backend" for
  /// a file of the app itself.
  @$pb.TagNumber(2)
  $core.String get uploader => $_getSZ(1);
  @$pb.TagNumber(2)
  set uploader($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUploader() => $_has(1);
  @$pb.TagNumber(2)
  void clearUploader() => $_clearField(2);

  /// The purpose that the upload named.
  @$pb.TagNumber(3)
  $core.String get purpose => $_getSZ(2);
  @$pb.TagNumber(3)
  set purpose($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPurpose() => $_has(2);
  @$pb.TagNumber(3)
  void clearPurpose() => $_clearField(3);

  /// The file's name, when its uploader gave one.
  @$pb.TagNumber(4)
  $core.String get name => $_getSZ(3);
  @$pb.TagNumber(4)
  set name($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasName() => $_has(3);
  @$pb.TagNumber(4)
  void clearName() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get contentType => $_getSZ(4);
  @$pb.TagNumber(5)
  set contentType($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasContentType() => $_has(4);
  @$pb.TagNumber(5)
  void clearContentType() => $_clearField(5);

  /// In bytes.
  @$pb.TagNumber(6)
  $fixnum.Int64 get size => $_getI64(5);
  @$pb.TagNumber(6)
  set size($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSize() => $_has(5);
  @$pb.TagNumber(6)
  void clearSize() => $_clearField(6);

  /// The Base64 SHA-256 that the storage checked. Empty when the uploader gave
  /// none, or the file was sent in several parts, which storages do not check
  /// as a whole.
  @$pb.TagNumber(7)
  $core.String get sha256 => $_getSZ(6);
  @$pb.TagNumber(7)
  set sha256($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSha256() => $_has(6);
  @$pb.TagNumber(7)
  void clearSha256() => $_clearField(7);

  @$pb.TagNumber(8)
  FileStatus get status => $_getN(7);
  @$pb.TagNumber(8)
  set status(FileStatus value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasStatus() => $_has(7);
  @$pb.TagNumber(8)
  void clearStatus() => $_clearField(8);

  @$pb.TagNumber(9)
  $0.Timestamp get createTime => $_getN(8);
  @$pb.TagNumber(9)
  set createTime($0.Timestamp value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasCreateTime() => $_has(8);
  @$pb.TagNumber(9)
  void clearCreateTime() => $_clearField(9);
  @$pb.TagNumber(9)
  $0.Timestamp ensureCreateTime() => $_ensure(8);

  /// When the upload was completed.
  @$pb.TagNumber(10)
  $0.Timestamp get completeTime => $_getN(9);
  @$pb.TagNumber(10)
  set completeTime($0.Timestamp value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasCompleteTime() => $_has(9);
  @$pb.TagNumber(10)
  void clearCompleteTime() => $_clearField(10);
  @$pb.TagNumber(10)
  $0.Timestamp ensureCompleteTime() => $_ensure(9);

  /// When crate deletes the file by itself: the end of its purpose's
  /// retention, or, while it is pending, of the time to complete it.
  @$pb.TagNumber(11)
  $0.Timestamp get expireTime => $_getN(10);
  @$pb.TagNumber(11)
  set expireTime($0.Timestamp value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasExpireTime() => $_has(10);
  @$pb.TagNumber(11)
  void clearExpireTime() => $_clearField(11);
  @$pb.TagNumber(11)
  $0.Timestamp ensureExpireTime() => $_ensure(10);
}

/// PartAddress is where to send one part of a file. Whoever holds it can use
/// it until it expires: do not log it.
class PartAddress extends $pb.GeneratedMessage {
  factory PartAddress({
    $core.int? number,
    $fixnum.Int64? offset,
    $fixnum.Int64? size,
    $core.String? method,
    $core.String? url,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? headers,
    $0.Timestamp? expireTime,
  }) {
    final result = PartAddress._();
    if (number != null) result.number = number;
    if (offset != null) result.offset = offset;
    if (size != null) result.size = size;
    if (method != null) result.method = method;
    if (url != null) result.url = url;
    if (headers != null) result.headers.addEntries(headers);
    if (expireTime != null) result.expireTime = expireTime;
    return result;
  }

  PartAddress._();

  factory PartAddress.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PartAddress()..mergeFromBuffer(data, registry);
  factory PartAddress.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PartAddress()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'PartAddress',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'crate.v1'),
      createEmptyInstance: PartAddress.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'number')
    ..aInt64(2, _omitFieldNames ? '' : 'offset')
    ..aInt64(3, _omitFieldNames ? '' : 'size')
    ..aOS(4, _omitFieldNames ? '' : 'method')
    ..aOS(5, _omitFieldNames ? '' : 'url')
    ..m<$core.String, $core.String>(6, _omitFieldNames ? '' : 'headers',
        entryClassName: 'PartAddress.HeadersEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('crate.v1'))
    ..aOM<$0.Timestamp>(7, _omitFieldNames ? '' : 'expireTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PartAddress clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PartAddress copyWith(void Function(PartAddress) updates) =>
      super.copyWith((message) => updates(message as PartAddress)) as PartAddress;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PartAddress() / PartAddress.new instead')
  static PartAddress create() => PartAddress._();
  static $pb.GeneratedMessage $_createMessage() => PartAddress._();
  @$core.override
  PartAddress createEmptyInstance() => PartAddress._();
  @$core.pragma('dart2js:noInline')
  static PartAddress getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PartAddress>(PartAddress.$_createMessage);
  static PartAddress? _defaultInstance;

  /// The part's number, from 1.
  @$pb.TagNumber(1)
  $core.int get number => $_getIZ(0);
  @$pb.TagNumber(1)
  set number($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNumber() => $_has(0);
  @$pb.TagNumber(1)
  void clearNumber() => $_clearField(1);

  /// The bytes of the file that the part holds: size bytes from offset.
  @$pb.TagNumber(2)
  $fixnum.Int64 get offset => $_getI64(1);
  @$pb.TagNumber(2)
  set offset($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOffset() => $_has(1);
  @$pb.TagNumber(2)
  void clearOffset() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get size => $_getI64(2);
  @$pb.TagNumber(3)
  set size($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSize() => $_has(2);
  @$pb.TagNumber(3)
  void clearSize() => $_clearField(3);

  /// The HTTP request to make, with the bytes as its body.
  @$pb.TagNumber(4)
  $core.String get method => $_getSZ(3);
  @$pb.TagNumber(4)
  set method($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMethod() => $_has(3);
  @$pb.TagNumber(4)
  void clearMethod() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get url => $_getSZ(4);
  @$pb.TagNumber(5)
  set url($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasUrl() => $_has(4);
  @$pb.TagNumber(5)
  void clearUrl() => $_clearField(5);

  /// Headers to send with exactly these values. A browser sets Content-Length
  /// by itself and refuses to have it set.
  @$pb.TagNumber(6)
  $pb.PbMap<$core.String, $core.String> get headers => $_getMap(5);

  @$pb.TagNumber(7)
  $0.Timestamp get expireTime => $_getN(6);
  @$pb.TagNumber(7)
  set expireTime($0.Timestamp value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasExpireTime() => $_has(6);
  @$pb.TagNumber(7)
  void clearExpireTime() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.Timestamp ensureExpireTime() => $_ensure(6);
}

/// Download is where a completed file is.
class Download extends $pb.GeneratedMessage {
  factory Download({
    File? file,
    $core.String? url,
    $0.Timestamp? expireTime,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? variantUrls,
  }) {
    final result = Download._();
    if (file != null) result.file = file;
    if (url != null) result.url = url;
    if (expireTime != null) result.expireTime = expireTime;
    if (variantUrls != null) result.variantUrls.addEntries(variantUrls);
    return result;
  }

  Download._();

  factory Download.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Download()..mergeFromBuffer(data, registry);
  factory Download.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Download()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Download',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'crate.v1'),
      createEmptyInstance: Download.$_createMessage)
    ..aOM<File>(1, _omitFieldNames ? '' : 'file', subBuilder: File.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'url')
    ..aOM<$0.Timestamp>(3, _omitFieldNames ? '' : 'expireTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..m<$core.String, $core.String>(4, _omitFieldNames ? '' : 'variantUrls',
        entryClassName: 'Download.VariantUrlsEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('crate.v1'))
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Download clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Download copyWith(void Function(Download) updates) =>
      super.copyWith((message) => updates(message as Download)) as Download;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Download() / Download.new instead')
  static Download create() => Download._();
  static $pb.GeneratedMessage $_createMessage() => Download._();
  @$core.override
  Download createEmptyInstance() => Download._();
  @$core.pragma('dart2js:noInline')
  static Download getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Download>(Download.$_createMessage);
  static Download? _defaultInstance;

  @$pb.TagNumber(1)
  File get file => $_getN(0);
  @$pb.TagNumber(1)
  set file(File value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasFile() => $_has(0);
  @$pb.TagNumber(1)
  void clearFile() => $_clearField(1);
  @$pb.TagNumber(1)
  File ensureFile() => $_ensure(0);

  /// Answers a GET until expire_time. The same for a while, so that clients
  /// can cache the file. Whoever holds it can use it.
  @$pb.TagNumber(2)
  $core.String get url => $_getSZ(1);
  @$pb.TagNumber(2)
  set url($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUrl() => $_has(1);
  @$pb.TagNumber(2)
  void clearUrl() => $_clearField(2);

  @$pb.TagNumber(3)
  $0.Timestamp get expireTime => $_getN(2);
  @$pb.TagNumber(3)
  set expireTime($0.Timestamp value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasExpireTime() => $_has(2);
  @$pb.TagNumber(3)
  void clearExpireTime() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.Timestamp ensureExpireTime() => $_ensure(2);

  /// The addresses of the variants asked for, by name, which expire at the
  /// same time. A variant that the file's purpose does not have, or of a file
  /// that is no image, is left out.
  @$pb.TagNumber(4)
  $pb.PbMap<$core.String, $core.String> get variantUrls => $_getMap(3);
}

const $core.bool _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
