// This is a generated file - do not edit.
//
// Generated from crate/v1/crate.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'resources.pb.dart' as $0;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class CreateUploadRequest extends $pb.GeneratedMessage {
  factory CreateUploadRequest({
    $core.String? purpose,
    $core.String? contentType,
    $fixnum.Int64? size,
    $core.String? sha256,
    $core.String? name,
  }) {
    final result = CreateUploadRequest._();
    if (purpose != null) result.purpose = purpose;
    if (contentType != null) result.contentType = contentType;
    if (size != null) result.size = size;
    if (sha256 != null) result.sha256 = sha256;
    if (name != null) result.name = name;
    return result;
  }

  CreateUploadRequest._();

  factory CreateUploadRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateUploadRequest()..mergeFromBuffer(data, registry);
  factory CreateUploadRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateUploadRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'CreateUploadRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'crate.v1'),
      createEmptyInstance: CreateUploadRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'purpose')
    ..aOS(2, _omitFieldNames ? '' : 'contentType')
    ..aInt64(3, _omitFieldNames ? '' : 'size')
    ..aOS(4, _omitFieldNames ? '' : 'sha256')
    ..aOS(5, _omitFieldNames ? '' : 'name')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateUploadRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateUploadRequest copyWith(void Function(CreateUploadRequest) updates) =>
      super.copyWith((message) => updates(message as CreateUploadRequest)) as CreateUploadRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CreateUploadRequest() / CreateUploadRequest.new instead')
  static CreateUploadRequest create() => CreateUploadRequest._();
  static $pb.GeneratedMessage $_createMessage() => CreateUploadRequest._();
  @$core.override
  CreateUploadRequest createEmptyInstance() => CreateUploadRequest._();
  @$core.pragma('dart2js:noInline')
  static CreateUploadRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateUploadRequest>(CreateUploadRequest.$_createMessage);
  static CreateUploadRequest? _defaultInstance;

  /// One of the app's purposes in crate's configuration.
  @$pb.TagNumber(1)
  $core.String get purpose => $_getSZ(0);
  @$pb.TagNumber(1)
  set purpose($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPurpose() => $_has(0);
  @$pb.TagNumber(1)
  void clearPurpose() => $_clearField(1);

  /// Without parameters, such as image/png. The purpose must take it.
  @$pb.TagNumber(2)
  $core.String get contentType => $_getSZ(1);
  @$pb.TagNumber(2)
  set contentType($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasContentType() => $_has(1);
  @$pb.TagNumber(2)
  void clearContentType() => $_clearField(2);

  /// The exact size in bytes.
  @$pb.TagNumber(3)
  $fixnum.Int64 get size => $_getI64(2);
  @$pb.TagNumber(3)
  set size($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSize() => $_has(2);
  @$pb.TagNumber(3)
  void clearSize() => $_clearField(3);

  /// Optional: the Base64 SHA-256 of the file. The storage then refuses other
  /// content. It is dropped when the file is sent in several parts.
  @$pb.TagNumber(4)
  $core.String get sha256 => $_getSZ(3);
  @$pb.TagNumber(4)
  set sha256($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSha256() => $_has(3);
  @$pb.TagNumber(4)
  void clearSha256() => $_clearField(4);

  /// Optional: the file's name, up to 255 bytes, under which browsers save it.
  @$pb.TagNumber(5)
  $core.String get name => $_getSZ(4);
  @$pb.TagNumber(5)
  set name($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasName() => $_has(4);
  @$pb.TagNumber(5)
  void clearName() => $_clearField(5);
}

class BackendServiceCreateUploadRequest extends $pb.GeneratedMessage {
  factory BackendServiceCreateUploadRequest({
    $core.String? uploader,
    $core.String? purpose,
    $core.String? contentType,
    $fixnum.Int64? size,
    $core.String? sha256,
    $core.String? name,
  }) {
    final result = BackendServiceCreateUploadRequest._();
    if (uploader != null) result.uploader = uploader;
    if (purpose != null) result.purpose = purpose;
    if (contentType != null) result.contentType = contentType;
    if (size != null) result.size = size;
    if (sha256 != null) result.sha256 = sha256;
    if (name != null) result.name = name;
    return result;
  }

  BackendServiceCreateUploadRequest._();

  factory BackendServiceCreateUploadRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BackendServiceCreateUploadRequest()..mergeFromBuffer(data, registry);
  factory BackendServiceCreateUploadRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BackendServiceCreateUploadRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BackendServiceCreateUploadRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'crate.v1'),
      createEmptyInstance: BackendServiceCreateUploadRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'uploader')
    ..aOS(2, _omitFieldNames ? '' : 'purpose')
    ..aOS(3, _omitFieldNames ? '' : 'contentType')
    ..aInt64(4, _omitFieldNames ? '' : 'size')
    ..aOS(5, _omitFieldNames ? '' : 'sha256')
    ..aOS(6, _omitFieldNames ? '' : 'name')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BackendServiceCreateUploadRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BackendServiceCreateUploadRequest copyWith(
          void Function(BackendServiceCreateUploadRequest) updates) =>
      super.copyWith((message) => updates(message as BackendServiceCreateUploadRequest))
          as BackendServiceCreateUploadRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BackendServiceCreateUploadRequest() / BackendServiceCreateUploadRequest.new instead')
  static BackendServiceCreateUploadRequest create() => BackendServiceCreateUploadRequest._();
  static $pb.GeneratedMessage $_createMessage() => BackendServiceCreateUploadRequest._();
  @$core.override
  BackendServiceCreateUploadRequest createEmptyInstance() => BackendServiceCreateUploadRequest._();
  @$core.pragma('dart2js:noInline')
  static BackendServiceCreateUploadRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<BackendServiceCreateUploadRequest>(
          BackendServiceCreateUploadRequest.$_createMessage);
  static BackendServiceCreateUploadRequest? _defaultInstance;

  /// The ID of the user or machine that the file belongs to. Empty means the
  /// app itself: the file's uploader is then "backend".
  @$pb.TagNumber(1)
  $core.String get uploader => $_getSZ(0);
  @$pb.TagNumber(1)
  set uploader($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUploader() => $_has(0);
  @$pb.TagNumber(1)
  void clearUploader() => $_clearField(1);

  /// One of the app's purposes in crate's configuration.
  @$pb.TagNumber(2)
  $core.String get purpose => $_getSZ(1);
  @$pb.TagNumber(2)
  set purpose($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPurpose() => $_has(1);
  @$pb.TagNumber(2)
  void clearPurpose() => $_clearField(2);

  /// Without parameters, such as image/png. The purpose must take it.
  @$pb.TagNumber(3)
  $core.String get contentType => $_getSZ(2);
  @$pb.TagNumber(3)
  set contentType($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasContentType() => $_has(2);
  @$pb.TagNumber(3)
  void clearContentType() => $_clearField(3);

  /// The exact size in bytes.
  @$pb.TagNumber(4)
  $fixnum.Int64 get size => $_getI64(3);
  @$pb.TagNumber(4)
  set size($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSize() => $_has(3);
  @$pb.TagNumber(4)
  void clearSize() => $_clearField(4);

  /// Optional: the Base64 SHA-256 of the file. The storage then refuses other
  /// content. It is dropped when the file is sent in several parts.
  @$pb.TagNumber(5)
  $core.String get sha256 => $_getSZ(4);
  @$pb.TagNumber(5)
  set sha256($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSha256() => $_has(4);
  @$pb.TagNumber(5)
  void clearSha256() => $_clearField(5);

  /// Optional: the file's name, up to 255 bytes, under which browsers save it.
  @$pb.TagNumber(6)
  $core.String get name => $_getSZ(5);
  @$pb.TagNumber(6)
  set name($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasName() => $_has(5);
  @$pb.TagNumber(6)
  void clearName() => $_clearField(6);
}

class CreateUploadResponse extends $pb.GeneratedMessage {
  factory CreateUploadResponse({
    $0.File? file,
    $core.int? partCount,
    $fixnum.Int64? partSize,
    $core.Iterable<$0.PartAddress>? parts,
  }) {
    final result = CreateUploadResponse._();
    if (file != null) result.file = file;
    if (partCount != null) result.partCount = partCount;
    if (partSize != null) result.partSize = partSize;
    if (parts != null) result.parts.addAll(parts);
    return result;
  }

  CreateUploadResponse._();

  factory CreateUploadResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateUploadResponse()..mergeFromBuffer(data, registry);
  factory CreateUploadResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateUploadResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'CreateUploadResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'crate.v1'),
      createEmptyInstance: CreateUploadResponse.$_createMessage)
    ..aOM<$0.File>(1, _omitFieldNames ? '' : 'file', subBuilder: $0.File.$_createMessage)
    ..aI(2, _omitFieldNames ? '' : 'partCount')
    ..aInt64(3, _omitFieldNames ? '' : 'partSize')
    ..pPM<$0.PartAddress>(4, _omitFieldNames ? '' : 'parts',
        subBuilder: $0.PartAddress.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateUploadResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateUploadResponse copyWith(void Function(CreateUploadResponse) updates) =>
      super.copyWith((message) => updates(message as CreateUploadResponse)) as CreateUploadResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CreateUploadResponse() / CreateUploadResponse.new instead')
  static CreateUploadResponse create() => CreateUploadResponse._();
  static $pb.GeneratedMessage $_createMessage() => CreateUploadResponse._();
  @$core.override
  CreateUploadResponse createEmptyInstance() => CreateUploadResponse._();
  @$core.pragma('dart2js:noInline')
  static CreateUploadResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateUploadResponse>(CreateUploadResponse.$_createMessage);
  static CreateUploadResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $0.File get file => $_getN(0);
  @$pb.TagNumber(1)
  set file($0.File value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasFile() => $_has(0);
  @$pb.TagNumber(1)
  void clearFile() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.File ensureFile() => $_ensure(0);

  /// How many parts the file is sent in. Each but the last has part_size
  /// bytes.
  @$pb.TagNumber(2)
  $core.int get partCount => $_getIZ(1);
  @$pb.TagNumber(2)
  set partCount($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPartCount() => $_has(1);
  @$pb.TagNumber(2)
  void clearPartCount() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get partSize => $_getI64(2);
  @$pb.TagNumber(3)
  set partSize($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPartSize() => $_has(2);
  @$pb.TagNumber(3)
  void clearPartSize() => $_clearField(3);

  /// The addresses of the first parts, up to 100.
  @$pb.TagNumber(4)
  $pb.PbList<$0.PartAddress> get parts => $_getList(3);
}

class GetPartAddressesRequest extends $pb.GeneratedMessage {
  factory GetPartAddressesRequest({
    $core.String? key,
    $core.Iterable<$core.int>? numbers,
  }) {
    final result = GetPartAddressesRequest._();
    if (key != null) result.key = key;
    if (numbers != null) result.numbers.addAll(numbers);
    return result;
  }

  GetPartAddressesRequest._();

  factory GetPartAddressesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetPartAddressesRequest()..mergeFromBuffer(data, registry);
  factory GetPartAddressesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetPartAddressesRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetPartAddressesRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'crate.v1'),
      createEmptyInstance: GetPartAddressesRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'key')
    ..p<$core.int>(2, _omitFieldNames ? '' : 'numbers', $pb.PbFieldType.K3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPartAddressesRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPartAddressesRequest copyWith(void Function(GetPartAddressesRequest) updates) =>
      super.copyWith((message) => updates(message as GetPartAddressesRequest))
          as GetPartAddressesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetPartAddressesRequest() / GetPartAddressesRequest.new instead')
  static GetPartAddressesRequest create() => GetPartAddressesRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetPartAddressesRequest._();
  @$core.override
  GetPartAddressesRequest createEmptyInstance() => GetPartAddressesRequest._();
  @$core.pragma('dart2js:noInline')
  static GetPartAddressesRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GetPartAddressesRequest>(
          GetPartAddressesRequest.$_createMessage);
  static GetPartAddressesRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get key => $_getSZ(0);
  @$pb.TagNumber(1)
  set key($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearKey() => $_clearField(1);

  /// The numbers of the parts, from 1, at most 100.
  @$pb.TagNumber(2)
  $pb.PbList<$core.int> get numbers => $_getList(1);
}

class GetPartAddressesResponse extends $pb.GeneratedMessage {
  factory GetPartAddressesResponse({
    $core.Iterable<$0.PartAddress>? parts,
  }) {
    final result = GetPartAddressesResponse._();
    if (parts != null) result.parts.addAll(parts);
    return result;
  }

  GetPartAddressesResponse._();

  factory GetPartAddressesResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetPartAddressesResponse()..mergeFromBuffer(data, registry);
  factory GetPartAddressesResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetPartAddressesResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetPartAddressesResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'crate.v1'),
      createEmptyInstance: GetPartAddressesResponse.$_createMessage)
    ..pPM<$0.PartAddress>(1, _omitFieldNames ? '' : 'parts',
        subBuilder: $0.PartAddress.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPartAddressesResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPartAddressesResponse copyWith(void Function(GetPartAddressesResponse) updates) =>
      super.copyWith((message) => updates(message as GetPartAddressesResponse))
          as GetPartAddressesResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetPartAddressesResponse() / GetPartAddressesResponse.new instead')
  static GetPartAddressesResponse create() => GetPartAddressesResponse._();
  static $pb.GeneratedMessage $_createMessage() => GetPartAddressesResponse._();
  @$core.override
  GetPartAddressesResponse createEmptyInstance() => GetPartAddressesResponse._();
  @$core.pragma('dart2js:noInline')
  static GetPartAddressesResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GetPartAddressesResponse>(
          GetPartAddressesResponse.$_createMessage);
  static GetPartAddressesResponse? _defaultInstance;

  /// In the order asked for.
  @$pb.TagNumber(1)
  $pb.PbList<$0.PartAddress> get parts => $_getList(0);
}

class CompleteUploadRequest extends $pb.GeneratedMessage {
  factory CompleteUploadRequest({
    $core.String? key,
  }) {
    final result = CompleteUploadRequest._();
    if (key != null) result.key = key;
    return result;
  }

  CompleteUploadRequest._();

  factory CompleteUploadRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CompleteUploadRequest()..mergeFromBuffer(data, registry);
  factory CompleteUploadRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CompleteUploadRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CompleteUploadRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'crate.v1'),
      createEmptyInstance: CompleteUploadRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'key')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CompleteUploadRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CompleteUploadRequest copyWith(void Function(CompleteUploadRequest) updates) =>
      super.copyWith((message) => updates(message as CompleteUploadRequest))
          as CompleteUploadRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CompleteUploadRequest() / CompleteUploadRequest.new instead')
  static CompleteUploadRequest create() => CompleteUploadRequest._();
  static $pb.GeneratedMessage $_createMessage() => CompleteUploadRequest._();
  @$core.override
  CompleteUploadRequest createEmptyInstance() => CompleteUploadRequest._();
  @$core.pragma('dart2js:noInline')
  static CompleteUploadRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CompleteUploadRequest>(
          CompleteUploadRequest.$_createMessage);
  static CompleteUploadRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get key => $_getSZ(0);
  @$pb.TagNumber(1)
  set key($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearKey() => $_clearField(1);
}

class GetDownloadURLsRequest extends $pb.GeneratedMessage {
  factory GetDownloadURLsRequest({
    $core.Iterable<$core.String>? keys,
    $core.Iterable<$core.String>? variants,
  }) {
    final result = GetDownloadURLsRequest._();
    if (keys != null) result.keys.addAll(keys);
    if (variants != null) result.variants.addAll(variants);
    return result;
  }

  GetDownloadURLsRequest._();

  factory GetDownloadURLsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetDownloadURLsRequest()..mergeFromBuffer(data, registry);
  factory GetDownloadURLsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetDownloadURLsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetDownloadURLsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'crate.v1'),
      createEmptyInstance: GetDownloadURLsRequest.$_createMessage)
    ..pPS(1, _omitFieldNames ? '' : 'keys')
    ..pPS(2, _omitFieldNames ? '' : 'variants')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetDownloadURLsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetDownloadURLsRequest copyWith(void Function(GetDownloadURLsRequest) updates) =>
      super.copyWith((message) => updates(message as GetDownloadURLsRequest))
          as GetDownloadURLsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetDownloadURLsRequest() / GetDownloadURLsRequest.new instead')
  static GetDownloadURLsRequest create() => GetDownloadURLsRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetDownloadURLsRequest._();
  @$core.override
  GetDownloadURLsRequest createEmptyInstance() => GetDownloadURLsRequest._();
  @$core.pragma('dart2js:noInline')
  static GetDownloadURLsRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GetDownloadURLsRequest>(
          GetDownloadURLsRequest.$_createMessage);
  static GetDownloadURLsRequest? _defaultInstance;

  /// At most 100.
  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get keys => $_getList(0);

  /// The names of variants of images to return as well, as the app's purposes
  /// in crate's configuration define them, at most 10.
  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get variants => $_getList(1);
}

class GetDownloadURLsResponse extends $pb.GeneratedMessage {
  factory GetDownloadURLsResponse({
    $core.Iterable<$0.Download>? downloads,
  }) {
    final result = GetDownloadURLsResponse._();
    if (downloads != null) result.downloads.addAll(downloads);
    return result;
  }

  GetDownloadURLsResponse._();

  factory GetDownloadURLsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetDownloadURLsResponse()..mergeFromBuffer(data, registry);
  factory GetDownloadURLsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetDownloadURLsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetDownloadURLsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'crate.v1'),
      createEmptyInstance: GetDownloadURLsResponse.$_createMessage)
    ..pPM<$0.Download>(1, _omitFieldNames ? '' : 'downloads',
        subBuilder: $0.Download.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetDownloadURLsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetDownloadURLsResponse copyWith(void Function(GetDownloadURLsResponse) updates) =>
      super.copyWith((message) => updates(message as GetDownloadURLsResponse))
          as GetDownloadURLsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetDownloadURLsResponse() / GetDownloadURLsResponse.new instead')
  static GetDownloadURLsResponse create() => GetDownloadURLsResponse._();
  static $pb.GeneratedMessage $_createMessage() => GetDownloadURLsResponse._();
  @$core.override
  GetDownloadURLsResponse createEmptyInstance() => GetDownloadURLsResponse._();
  @$core.pragma('dart2js:noInline')
  static GetDownloadURLsResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GetDownloadURLsResponse>(
          GetDownloadURLsResponse.$_createMessage);
  static GetDownloadURLsResponse? _defaultInstance;

  /// In the order of the keys, each once.
  @$pb.TagNumber(1)
  $pb.PbList<$0.Download> get downloads => $_getList(0);
}

class ListFilesRequest extends $pb.GeneratedMessage {
  factory ListFilesRequest({
    $core.String? purpose,
    $core.int? pageSize,
    $core.String? pageToken,
  }) {
    final result = ListFilesRequest._();
    if (purpose != null) result.purpose = purpose;
    if (pageSize != null) result.pageSize = pageSize;
    if (pageToken != null) result.pageToken = pageToken;
    return result;
  }

  ListFilesRequest._();

  factory ListFilesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListFilesRequest()..mergeFromBuffer(data, registry);
  factory ListFilesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListFilesRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListFilesRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'crate.v1'),
      createEmptyInstance: ListFilesRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'purpose')
    ..aI(2, _omitFieldNames ? '' : 'pageSize')
    ..aOS(3, _omitFieldNames ? '' : 'pageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListFilesRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListFilesRequest copyWith(void Function(ListFilesRequest) updates) =>
      super.copyWith((message) => updates(message as ListFilesRequest)) as ListFilesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListFilesRequest() / ListFilesRequest.new instead')
  static ListFilesRequest create() => ListFilesRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListFilesRequest._();
  @$core.override
  ListFilesRequest createEmptyInstance() => ListFilesRequest._();
  @$core.pragma('dart2js:noInline')
  static ListFilesRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListFilesRequest>(ListFilesRequest.$_createMessage);
  static ListFilesRequest? _defaultInstance;

  /// Optional: only files of this purpose.
  @$pb.TagNumber(1)
  $core.String get purpose => $_getSZ(0);
  @$pb.TagNumber(1)
  set purpose($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPurpose() => $_has(0);
  @$pb.TagNumber(1)
  void clearPurpose() => $_clearField(1);

  /// At most 200; 50 when zero.
  @$pb.TagNumber(2)
  $core.int get pageSize => $_getIZ(1);
  @$pb.TagNumber(2)
  set pageSize($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPageSize() => $_has(1);
  @$pb.TagNumber(2)
  void clearPageSize() => $_clearField(2);

  /// The next_page_token of the last page.
  @$pb.TagNumber(3)
  $core.String get pageToken => $_getSZ(2);
  @$pb.TagNumber(3)
  set pageToken($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPageToken() => $_has(2);
  @$pb.TagNumber(3)
  void clearPageToken() => $_clearField(3);
}

class BackendServiceListFilesRequest extends $pb.GeneratedMessage {
  factory BackendServiceListFilesRequest({
    $core.String? uploader,
    $core.String? purpose,
    $core.int? pageSize,
    $core.String? pageToken,
  }) {
    final result = BackendServiceListFilesRequest._();
    if (uploader != null) result.uploader = uploader;
    if (purpose != null) result.purpose = purpose;
    if (pageSize != null) result.pageSize = pageSize;
    if (pageToken != null) result.pageToken = pageToken;
    return result;
  }

  BackendServiceListFilesRequest._();

  factory BackendServiceListFilesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BackendServiceListFilesRequest()..mergeFromBuffer(data, registry);
  factory BackendServiceListFilesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BackendServiceListFilesRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BackendServiceListFilesRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'crate.v1'),
      createEmptyInstance: BackendServiceListFilesRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'uploader')
    ..aOS(2, _omitFieldNames ? '' : 'purpose')
    ..aI(3, _omitFieldNames ? '' : 'pageSize')
    ..aOS(4, _omitFieldNames ? '' : 'pageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BackendServiceListFilesRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BackendServiceListFilesRequest copyWith(void Function(BackendServiceListFilesRequest) updates) =>
      super.copyWith((message) => updates(message as BackendServiceListFilesRequest))
          as BackendServiceListFilesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BackendServiceListFilesRequest() / BackendServiceListFilesRequest.new instead')
  static BackendServiceListFilesRequest create() => BackendServiceListFilesRequest._();
  static $pb.GeneratedMessage $_createMessage() => BackendServiceListFilesRequest._();
  @$core.override
  BackendServiceListFilesRequest createEmptyInstance() => BackendServiceListFilesRequest._();
  @$core.pragma('dart2js:noInline')
  static BackendServiceListFilesRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<BackendServiceListFilesRequest>(
          BackendServiceListFilesRequest.$_createMessage);
  static BackendServiceListFilesRequest? _defaultInstance;

  /// The user or machine, or "backend". Empty lists the whole app's files.
  @$pb.TagNumber(1)
  $core.String get uploader => $_getSZ(0);
  @$pb.TagNumber(1)
  set uploader($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUploader() => $_has(0);
  @$pb.TagNumber(1)
  void clearUploader() => $_clearField(1);

  /// Optional: only files of this purpose.
  @$pb.TagNumber(2)
  $core.String get purpose => $_getSZ(1);
  @$pb.TagNumber(2)
  set purpose($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPurpose() => $_has(1);
  @$pb.TagNumber(2)
  void clearPurpose() => $_clearField(2);

  /// At most 200; 50 when zero.
  @$pb.TagNumber(3)
  $core.int get pageSize => $_getIZ(2);
  @$pb.TagNumber(3)
  set pageSize($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPageSize() => $_has(2);
  @$pb.TagNumber(3)
  void clearPageSize() => $_clearField(3);

  /// The next_page_token of the last page.
  @$pb.TagNumber(4)
  $core.String get pageToken => $_getSZ(3);
  @$pb.TagNumber(4)
  set pageToken($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPageToken() => $_has(3);
  @$pb.TagNumber(4)
  void clearPageToken() => $_clearField(4);
}

class ListFilesResponse extends $pb.GeneratedMessage {
  factory ListFilesResponse({
    $core.Iterable<$0.File>? files,
    $core.String? nextPageToken,
  }) {
    final result = ListFilesResponse._();
    if (files != null) result.files.addAll(files);
    if (nextPageToken != null) result.nextPageToken = nextPageToken;
    return result;
  }

  ListFilesResponse._();

  factory ListFilesResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListFilesResponse()..mergeFromBuffer(data, registry);
  factory ListFilesResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListFilesResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListFilesResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'crate.v1'),
      createEmptyInstance: ListFilesResponse.$_createMessage)
    ..pPM<$0.File>(1, _omitFieldNames ? '' : 'files', subBuilder: $0.File.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'nextPageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListFilesResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListFilesResponse copyWith(void Function(ListFilesResponse) updates) =>
      super.copyWith((message) => updates(message as ListFilesResponse)) as ListFilesResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListFilesResponse() / ListFilesResponse.new instead')
  static ListFilesResponse create() => ListFilesResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListFilesResponse._();
  @$core.override
  ListFilesResponse createEmptyInstance() => ListFilesResponse._();
  @$core.pragma('dart2js:noInline')
  static ListFilesResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListFilesResponse>(ListFilesResponse.$_createMessage);
  static ListFilesResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$0.File> get files => $_getList(0);

  /// Empty on the last page.
  @$pb.TagNumber(2)
  $core.String get nextPageToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set nextPageToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNextPageToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearNextPageToken() => $_clearField(2);
}

class GetFileRequest extends $pb.GeneratedMessage {
  factory GetFileRequest({
    $core.String? key,
  }) {
    final result = GetFileRequest._();
    if (key != null) result.key = key;
    return result;
  }

  GetFileRequest._();

  factory GetFileRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetFileRequest()..mergeFromBuffer(data, registry);
  factory GetFileRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetFileRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'GetFileRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'crate.v1'),
      createEmptyInstance: GetFileRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'key')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetFileRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetFileRequest copyWith(void Function(GetFileRequest) updates) =>
      super.copyWith((message) => updates(message as GetFileRequest)) as GetFileRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetFileRequest() / GetFileRequest.new instead')
  static GetFileRequest create() => GetFileRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetFileRequest._();
  @$core.override
  GetFileRequest createEmptyInstance() => GetFileRequest._();
  @$core.pragma('dart2js:noInline')
  static GetFileRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetFileRequest>(GetFileRequest.$_createMessage);
  static GetFileRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get key => $_getSZ(0);
  @$pb.TagNumber(1)
  set key($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearKey() => $_clearField(1);
}

class DeleteFileRequest extends $pb.GeneratedMessage {
  factory DeleteFileRequest({
    $core.String? key,
  }) {
    final result = DeleteFileRequest._();
    if (key != null) result.key = key;
    return result;
  }

  DeleteFileRequest._();

  factory DeleteFileRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteFileRequest()..mergeFromBuffer(data, registry);
  factory DeleteFileRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteFileRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'DeleteFileRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'crate.v1'),
      createEmptyInstance: DeleteFileRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'key')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteFileRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteFileRequest copyWith(void Function(DeleteFileRequest) updates) =>
      super.copyWith((message) => updates(message as DeleteFileRequest)) as DeleteFileRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DeleteFileRequest() / DeleteFileRequest.new instead')
  static DeleteFileRequest create() => DeleteFileRequest._();
  static $pb.GeneratedMessage $_createMessage() => DeleteFileRequest._();
  @$core.override
  DeleteFileRequest createEmptyInstance() => DeleteFileRequest._();
  @$core.pragma('dart2js:noInline')
  static DeleteFileRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteFileRequest>(DeleteFileRequest.$_createMessage);
  static DeleteFileRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get key => $_getSZ(0);
  @$pb.TagNumber(1)
  set key($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearKey() => $_clearField(1);
}

class DeleteFileResponse extends $pb.GeneratedMessage {
  factory DeleteFileResponse() => DeleteFileResponse._();

  DeleteFileResponse._();

  factory DeleteFileResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteFileResponse()..mergeFromBuffer(data, registry);
  factory DeleteFileResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteFileResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'DeleteFileResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'crate.v1'),
      createEmptyInstance: DeleteFileResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteFileResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteFileResponse copyWith(void Function(DeleteFileResponse) updates) =>
      super.copyWith((message) => updates(message as DeleteFileResponse)) as DeleteFileResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DeleteFileResponse() / DeleteFileResponse.new instead')
  static DeleteFileResponse create() => DeleteFileResponse._();
  static $pb.GeneratedMessage $_createMessage() => DeleteFileResponse._();
  @$core.override
  DeleteFileResponse createEmptyInstance() => DeleteFileResponse._();
  @$core.pragma('dart2js:noInline')
  static DeleteFileResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteFileResponse>(DeleteFileResponse.$_createMessage);
  static DeleteFileResponse? _defaultInstance;
}

class GetUsageRequest extends $pb.GeneratedMessage {
  factory GetUsageRequest({
    $core.String? uploader,
  }) {
    final result = GetUsageRequest._();
    if (uploader != null) result.uploader = uploader;
    return result;
  }

  GetUsageRequest._();

  factory GetUsageRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetUsageRequest()..mergeFromBuffer(data, registry);
  factory GetUsageRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetUsageRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'GetUsageRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'crate.v1'),
      createEmptyInstance: GetUsageRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'uploader')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetUsageRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetUsageRequest copyWith(void Function(GetUsageRequest) updates) =>
      super.copyWith((message) => updates(message as GetUsageRequest)) as GetUsageRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetUsageRequest() / GetUsageRequest.new instead')
  static GetUsageRequest create() => GetUsageRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetUsageRequest._();
  @$core.override
  GetUsageRequest createEmptyInstance() => GetUsageRequest._();
  @$core.pragma('dart2js:noInline')
  static GetUsageRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetUsageRequest>(GetUsageRequest.$_createMessage);
  static GetUsageRequest? _defaultInstance;

  /// The user or machine, or "backend". Empty means the whole app.
  @$pb.TagNumber(1)
  $core.String get uploader => $_getSZ(0);
  @$pb.TagNumber(1)
  set uploader($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUploader() => $_has(0);
  @$pb.TagNumber(1)
  void clearUploader() => $_clearField(1);
}

/// Usage is how much completed files hold. Pending uploads do not count.
class Usage extends $pb.GeneratedMessage {
  factory Usage({
    $fixnum.Int64? files,
    $fixnum.Int64? bytes,
  }) {
    final result = Usage._();
    if (files != null) result.files = files;
    if (bytes != null) result.bytes = bytes;
    return result;
  }

  Usage._();

  factory Usage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Usage()..mergeFromBuffer(data, registry);
  factory Usage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Usage()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Usage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'crate.v1'),
      createEmptyInstance: Usage.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'files')
    ..aInt64(2, _omitFieldNames ? '' : 'bytes')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Usage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Usage copyWith(void Function(Usage) updates) =>
      super.copyWith((message) => updates(message as Usage)) as Usage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Usage() / Usage.new instead')
  static Usage create() => Usage._();
  static $pb.GeneratedMessage $_createMessage() => Usage._();
  @$core.override
  Usage createEmptyInstance() => Usage._();
  @$core.pragma('dart2js:noInline')
  static Usage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Usage>(Usage.$_createMessage);
  static Usage? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get files => $_getI64(0);
  @$pb.TagNumber(1)
  set files($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasFiles() => $_has(0);
  @$pb.TagNumber(1)
  void clearFiles() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get bytes => $_getI64(1);
  @$pb.TagNumber(2)
  set bytes($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasBytes() => $_has(1);
  @$pb.TagNumber(2)
  void clearBytes() => $_clearField(2);
}

/// FileService is crate's API for an app's signed-in users and machines. Call
/// it with Authorization: Bearer <ward access token>, or through a gateway that
/// signs the caller's identity. A caller reaches the files of the app that they
/// signed in to, and no others.
///
/// To upload a file:
///
///  1. CreateUpload returns the file's key and the addresses of its parts. A
///     small file has one part.
///  2. Send the bytes of each part to its address, straight to the storage.
///     When the response holds fewer addresses than part_count, or one has
///     expired, GetPartAddresses returns more.
///  3. CompleteUpload checks that the file is there. From then on it can be
///     downloaded.
class FileServiceApi {
  final $pb.RpcClient _client;

  FileServiceApi(this._client);

  /// CreateUpload allows the caller to upload one file of exactly this type
  /// and size, if the purpose takes it from them and their daily limits allow.
  $async.Future<CreateUploadResponse> createUpload(
          $pb.ClientContext? ctx, CreateUploadRequest request) =>
      _client.invoke<CreateUploadResponse>(
          ctx, 'FileService', 'CreateUpload', request, CreateUploadResponse());

  /// GetPartAddresses returns new addresses of parts of a pending upload of
  /// the caller's.
  $async.Future<GetPartAddressesResponse> getPartAddresses(
          $pb.ClientContext? ctx, GetPartAddressesRequest request) =>
      _client.invoke<GetPartAddressesResponse>(
          ctx, 'FileService', 'GetPartAddresses', request, GetPartAddressesResponse());

  /// CompleteUpload checks that the storage holds the file that was announced
  /// and makes it available. Calling it again changes nothing.
  $async.Future<$0.File> completeUpload($pb.ClientContext? ctx, CompleteUploadRequest request) =>
      _client.invoke<$0.File>(ctx, 'FileService', 'CompleteUpload', request, $0.File());

  /// GetDownloadURLs returns the addresses of completed files: the caller's
  /// own, and those of purposes whose downloads are open to the app. Keys that
  /// name no such file are left out.
  $async.Future<GetDownloadURLsResponse> getDownloadURLs(
          $pb.ClientContext? ctx, GetDownloadURLsRequest request) =>
      _client.invoke<GetDownloadURLsResponse>(
          ctx, 'FileService', 'GetDownloadURLs', request, GetDownloadURLsResponse());

  /// ListFiles lists the caller's completed files, the last completed first.
  $async.Future<ListFilesResponse> listFiles($pb.ClientContext? ctx, ListFilesRequest request) =>
      _client.invoke<ListFilesResponse>(
          ctx, 'FileService', 'ListFiles', request, ListFilesResponse());

  /// DeleteFile deletes a file of the caller's, completed or not. Deleting one
  /// that is gone succeeds.
  $async.Future<DeleteFileResponse> deleteFile($pb.ClientContext? ctx, DeleteFileRequest request) =>
      _client.invoke<DeleteFileResponse>(
          ctx, 'FileService', 'DeleteFile', request, DeleteFileResponse());
}

/// BackendService is crate's API for an app's backends. Call it with
/// Authorization: Bearer <one of the app's keys in crate's configuration>. It
/// reaches every file of that app and none of another. Keep it off the public
/// gateway.
class BackendServiceApi {
  final $pb.RpcClient _client;

  BackendServiceApi(this._client);

  /// CreateUpload allows an upload on behalf of a user or machine, or for the
  /// app itself, of any purpose. Daily limits do not apply. The backend, or
  /// whoever it gives the addresses to, sends the parts; the backend or the
  /// uploader completes the upload.
  $async.Future<CreateUploadResponse> createUpload(
          $pb.ClientContext? ctx, BackendServiceCreateUploadRequest request) =>
      _client.invoke<CreateUploadResponse>(
          ctx, 'BackendService', 'CreateUpload', request, CreateUploadResponse());

  /// GetPartAddresses returns new addresses of parts of a pending upload.
  $async.Future<GetPartAddressesResponse> getPartAddresses(
          $pb.ClientContext? ctx, GetPartAddressesRequest request) =>
      _client.invoke<GetPartAddressesResponse>(
          ctx, 'BackendService', 'GetPartAddresses', request, GetPartAddressesResponse());

  /// CompleteUpload checks that the storage holds the file that was announced
  /// and makes it available. Calling it again changes nothing.
  $async.Future<$0.File> completeUpload($pb.ClientContext? ctx, CompleteUploadRequest request) =>
      _client.invoke<$0.File>(ctx, 'BackendService', 'CompleteUpload', request, $0.File());

  /// GetFile returns a file, pending or completed.
  $async.Future<$0.File> getFile($pb.ClientContext? ctx, GetFileRequest request) =>
      _client.invoke<$0.File>(ctx, 'BackendService', 'GetFile', request, $0.File());

  /// ListFiles lists completed files, of one uploader or of the whole app, the
  /// last completed first.
  $async.Future<ListFilesResponse> listFiles(
          $pb.ClientContext? ctx, BackendServiceListFilesRequest request) =>
      _client.invoke<ListFilesResponse>(
          ctx, 'BackendService', 'ListFiles', request, ListFilesResponse());

  /// GetDownloadURLs returns the addresses of completed files of any purpose,
  /// for the backend to give to whom it likes. Keys that name no completed
  /// file are left out.
  $async.Future<GetDownloadURLsResponse> getDownloadURLs(
          $pb.ClientContext? ctx, GetDownloadURLsRequest request) =>
      _client.invoke<GetDownloadURLsResponse>(
          ctx, 'BackendService', 'GetDownloadURLs', request, GetDownloadURLsResponse());

  /// DeleteFile deletes a file, completed or not. Deleting one that is gone
  /// succeeds.
  $async.Future<DeleteFileResponse> deleteFile($pb.ClientContext? ctx, DeleteFileRequest request) =>
      _client.invoke<DeleteFileResponse>(
          ctx, 'BackendService', 'DeleteFile', request, DeleteFileResponse());

  /// GetUsage returns how much one uploader, or the whole app, holds.
  $async.Future<Usage> getUsage($pb.ClientContext? ctx, GetUsageRequest request) =>
      _client.invoke<Usage>(ctx, 'BackendService', 'GetUsage', request, Usage());
}

const $core.bool _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
