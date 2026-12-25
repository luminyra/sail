// This is a generated file - do not edit.
//
// Generated from bell/v1/bell.proto.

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
import 'package:protobuf/well_known_types/google/protobuf/timestamp.pb.dart' as $1;

import 'resources.pb.dart' as $0;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class SendRequest extends $pb.GeneratedMessage {
  factory SendRequest({
    $0.Recipient? recipient,
    $core.String? template,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? data,
    $core.Iterable<$0.Channel>? channels,
    $core.String? idempotencyKey,
    $core.String? locale,
    $1.Timestamp? expireTime,
  }) {
    final result = SendRequest._();
    if (recipient != null) result.recipient = recipient;
    if (template != null) result.template = template;
    if (data != null) result.data.addEntries(data);
    if (channels != null) result.channels.addAll(channels);
    if (idempotencyKey != null) result.idempotencyKey = idempotencyKey;
    if (locale != null) result.locale = locale;
    if (expireTime != null) result.expireTime = expireTime;
    return result;
  }

  SendRequest._();

  factory SendRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SendRequest()..mergeFromBuffer(data, registry);
  factory SendRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SendRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SendRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: SendRequest.$_createMessage)
    ..aOM<$0.Recipient>(1, _omitFieldNames ? '' : 'recipient',
        subBuilder: $0.Recipient.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'template')
    ..m<$core.String, $core.String>(3, _omitFieldNames ? '' : 'data',
        entryClassName: 'SendRequest.DataEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('bell.v1'))
    ..pc<$0.Channel>(4, _omitFieldNames ? '' : 'channels', $pb.PbFieldType.KE,
        valueOf: $0.Channel.valueOf,
        enumValues: $0.Channel.values,
        defaultEnumValue: $0.Channel.CHANNEL_UNSPECIFIED)
    ..aOS(5, _omitFieldNames ? '' : 'idempotencyKey')
    ..aOS(6, _omitFieldNames ? '' : 'locale')
    ..aOM<$1.Timestamp>(7, _omitFieldNames ? '' : 'expireTime',
        subBuilder: $1.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SendRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SendRequest copyWith(void Function(SendRequest) updates) =>
      super.copyWith((message) => updates(message as SendRequest)) as SendRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SendRequest() / SendRequest.new instead')
  static SendRequest create() => SendRequest._();
  static $pb.GeneratedMessage $_createMessage() => SendRequest._();
  @$core.override
  SendRequest createEmptyInstance() => SendRequest._();
  @$core.pragma('dart2js:noInline')
  static SendRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SendRequest>(SendRequest.$_createMessage);
  static SendRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $0.Recipient get recipient => $_getN(0);
  @$pb.TagNumber(1)
  set recipient($0.Recipient value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRecipient() => $_has(0);
  @$pb.TagNumber(1)
  void clearRecipient() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Recipient ensureRecipient() => $_ensure(0);

  /// The name of a template that comes with bell, or of one of the app's
  /// in the database with a live version, which comes first.
  @$pb.TagNumber(2)
  $core.String get template => $_getSZ(1);
  @$pb.TagNumber(2)
  set template($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTemplate() => $_has(1);
  @$pb.TagNumber(2)
  void clearTemplate() => $_clearField(2);

  /// The values of the template's placeholders.
  @$pb.TagNumber(3)
  $pb.PbMap<$core.String, $core.String> get data => $_getMap(2);

  /// The channels to use, in place of the template's. Each must be one of the
  /// template's.
  @$pb.TagNumber(4)
  $pb.PbList<$0.Channel> get channels => $_getList(3);

  /// Names the notification within the app: a second Send with the same key
  /// returns the first notification and sends nothing. Up to 200 bytes.
  @$pb.TagNumber(5)
  $core.String get idempotencyKey => $_getSZ(4);
  @$pb.TagNumber(5)
  set idempotencyKey($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasIdempotencyKey() => $_has(4);
  @$pb.TagNumber(5)
  void clearIdempotencyKey() => $_clearField(5);

  /// The BCP 47 tag of the language to word it in, in place of the user's.
  @$pb.TagNumber(6)
  $core.String get locale => $_getSZ(5);
  @$pb.TagNumber(6)
  set locale($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasLocale() => $_has(5);
  @$pb.TagNumber(6)
  void clearLocale() => $_clearField(6);

  /// After this time nothing more of it is sent, such as when a code stops
  /// working.
  @$pb.TagNumber(7)
  $1.Timestamp get expireTime => $_getN(6);
  @$pb.TagNumber(7)
  set expireTime($1.Timestamp value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasExpireTime() => $_has(6);
  @$pb.TagNumber(7)
  void clearExpireTime() => $_clearField(7);
  @$pb.TagNumber(7)
  $1.Timestamp ensureExpireTime() => $_ensure(6);
}

class SendResponse extends $pb.GeneratedMessage {
  factory SendResponse({
    $0.Notification? notification,
    $core.bool? duplicate,
  }) {
    final result = SendResponse._();
    if (notification != null) result.notification = notification;
    if (duplicate != null) result.duplicate = duplicate;
    return result;
  }

  SendResponse._();

  factory SendResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SendResponse()..mergeFromBuffer(data, registry);
  factory SendResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SendResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SendResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: SendResponse.$_createMessage)
    ..aOM<$0.Notification>(1, _omitFieldNames ? '' : 'notification',
        subBuilder: $0.Notification.$_createMessage)
    ..aOB(2, _omitFieldNames ? '' : 'duplicate')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SendResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SendResponse copyWith(void Function(SendResponse) updates) =>
      super.copyWith((message) => updates(message as SendResponse)) as SendResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SendResponse() / SendResponse.new instead')
  static SendResponse create() => SendResponse._();
  static $pb.GeneratedMessage $_createMessage() => SendResponse._();
  @$core.override
  SendResponse createEmptyInstance() => SendResponse._();
  @$core.pragma('dart2js:noInline')
  static SendResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SendResponse>(SendResponse.$_createMessage);
  static SendResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $0.Notification get notification => $_getN(0);
  @$pb.TagNumber(1)
  set notification($0.Notification value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasNotification() => $_has(0);
  @$pb.TagNumber(1)
  void clearNotification() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Notification ensureNotification() => $_ensure(0);

  /// Set when the idempotency key named an earlier notification, which is
  /// returned.
  @$pb.TagNumber(2)
  $core.bool get duplicate => $_getBF(1);
  @$pb.TagNumber(2)
  set duplicate($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDuplicate() => $_has(1);
  @$pb.TagNumber(2)
  void clearDuplicate() => $_clearField(2);
}

class GetNotificationRequest extends $pb.GeneratedMessage {
  factory GetNotificationRequest({
    $core.String? id,
  }) {
    final result = GetNotificationRequest._();
    if (id != null) result.id = id;
    return result;
  }

  GetNotificationRequest._();

  factory GetNotificationRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetNotificationRequest()..mergeFromBuffer(data, registry);
  factory GetNotificationRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetNotificationRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetNotificationRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: GetNotificationRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetNotificationRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetNotificationRequest copyWith(void Function(GetNotificationRequest) updates) =>
      super.copyWith((message) => updates(message as GetNotificationRequest))
          as GetNotificationRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetNotificationRequest() / GetNotificationRequest.new instead')
  static GetNotificationRequest create() => GetNotificationRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetNotificationRequest._();
  @$core.override
  GetNotificationRequest createEmptyInstance() => GetNotificationRequest._();
  @$core.pragma('dart2js:noInline')
  static GetNotificationRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GetNotificationRequest>(
          GetNotificationRequest.$_createMessage);
  static GetNotificationRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);
}

class ListInboxRequest extends $pb.GeneratedMessage {
  factory ListInboxRequest({
    $core.int? pageSize,
    $core.String? pageToken,
    $core.bool? unreadOnly,
  }) {
    final result = ListInboxRequest._();
    if (pageSize != null) result.pageSize = pageSize;
    if (pageToken != null) result.pageToken = pageToken;
    if (unreadOnly != null) result.unreadOnly = unreadOnly;
    return result;
  }

  ListInboxRequest._();

  factory ListInboxRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListInboxRequest()..mergeFromBuffer(data, registry);
  factory ListInboxRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListInboxRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListInboxRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: ListInboxRequest.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'pageSize')
    ..aOS(2, _omitFieldNames ? '' : 'pageToken')
    ..aOB(3, _omitFieldNames ? '' : 'unreadOnly')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListInboxRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListInboxRequest copyWith(void Function(ListInboxRequest) updates) =>
      super.copyWith((message) => updates(message as ListInboxRequest)) as ListInboxRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListInboxRequest() / ListInboxRequest.new instead')
  static ListInboxRequest create() => ListInboxRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListInboxRequest._();
  @$core.override
  ListInboxRequest createEmptyInstance() => ListInboxRequest._();
  @$core.pragma('dart2js:noInline')
  static ListInboxRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListInboxRequest>(ListInboxRequest.$_createMessage);
  static ListInboxRequest? _defaultInstance;

  /// At most 100; zero is 20.
  @$pb.TagNumber(1)
  $core.int get pageSize => $_getIZ(0);
  @$pb.TagNumber(1)
  set pageSize($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPageSize() => $_has(0);
  @$pb.TagNumber(1)
  void clearPageSize() => $_clearField(1);

  /// The next_page_token of the previous page.
  @$pb.TagNumber(2)
  $core.String get pageToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set pageToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPageToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearPageToken() => $_clearField(2);

  /// Lists only unread items.
  @$pb.TagNumber(3)
  $core.bool get unreadOnly => $_getBF(2);
  @$pb.TagNumber(3)
  set unreadOnly($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUnreadOnly() => $_has(2);
  @$pb.TagNumber(3)
  void clearUnreadOnly() => $_clearField(3);
}

class ListInboxResponse extends $pb.GeneratedMessage {
  factory ListInboxResponse({
    $core.Iterable<$0.InboxItem>? items,
    $core.String? nextPageToken,
    $fixnum.Int64? unreadCount,
  }) {
    final result = ListInboxResponse._();
    if (items != null) result.items.addAll(items);
    if (nextPageToken != null) result.nextPageToken = nextPageToken;
    if (unreadCount != null) result.unreadCount = unreadCount;
    return result;
  }

  ListInboxResponse._();

  factory ListInboxResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListInboxResponse()..mergeFromBuffer(data, registry);
  factory ListInboxResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListInboxResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListInboxResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: ListInboxResponse.$_createMessage)
    ..pPM<$0.InboxItem>(1, _omitFieldNames ? '' : 'items', subBuilder: $0.InboxItem.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'nextPageToken')
    ..aInt64(3, _omitFieldNames ? '' : 'unreadCount')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListInboxResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListInboxResponse copyWith(void Function(ListInboxResponse) updates) =>
      super.copyWith((message) => updates(message as ListInboxResponse)) as ListInboxResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListInboxResponse() / ListInboxResponse.new instead')
  static ListInboxResponse create() => ListInboxResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListInboxResponse._();
  @$core.override
  ListInboxResponse createEmptyInstance() => ListInboxResponse._();
  @$core.pragma('dart2js:noInline')
  static ListInboxResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListInboxResponse>(ListInboxResponse.$_createMessage);
  static ListInboxResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$0.InboxItem> get items => $_getList(0);

  /// Empty on the last page.
  @$pb.TagNumber(2)
  $core.String get nextPageToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set nextPageToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNextPageToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearNextPageToken() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get unreadCount => $_getI64(2);
  @$pb.TagNumber(3)
  set unreadCount($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUnreadCount() => $_has(2);
  @$pb.TagNumber(3)
  void clearUnreadCount() => $_clearField(3);
}

class GetUnreadCountRequest extends $pb.GeneratedMessage {
  factory GetUnreadCountRequest() => GetUnreadCountRequest._();

  GetUnreadCountRequest._();

  factory GetUnreadCountRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetUnreadCountRequest()..mergeFromBuffer(data, registry);
  factory GetUnreadCountRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetUnreadCountRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetUnreadCountRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: GetUnreadCountRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetUnreadCountRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetUnreadCountRequest copyWith(void Function(GetUnreadCountRequest) updates) =>
      super.copyWith((message) => updates(message as GetUnreadCountRequest))
          as GetUnreadCountRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetUnreadCountRequest() / GetUnreadCountRequest.new instead')
  static GetUnreadCountRequest create() => GetUnreadCountRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetUnreadCountRequest._();
  @$core.override
  GetUnreadCountRequest createEmptyInstance() => GetUnreadCountRequest._();
  @$core.pragma('dart2js:noInline')
  static GetUnreadCountRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GetUnreadCountRequest>(
          GetUnreadCountRequest.$_createMessage);
  static GetUnreadCountRequest? _defaultInstance;
}

class GetUnreadCountResponse extends $pb.GeneratedMessage {
  factory GetUnreadCountResponse({
    $fixnum.Int64? unreadCount,
  }) {
    final result = GetUnreadCountResponse._();
    if (unreadCount != null) result.unreadCount = unreadCount;
    return result;
  }

  GetUnreadCountResponse._();

  factory GetUnreadCountResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetUnreadCountResponse()..mergeFromBuffer(data, registry);
  factory GetUnreadCountResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetUnreadCountResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetUnreadCountResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: GetUnreadCountResponse.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'unreadCount')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetUnreadCountResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetUnreadCountResponse copyWith(void Function(GetUnreadCountResponse) updates) =>
      super.copyWith((message) => updates(message as GetUnreadCountResponse))
          as GetUnreadCountResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetUnreadCountResponse() / GetUnreadCountResponse.new instead')
  static GetUnreadCountResponse create() => GetUnreadCountResponse._();
  static $pb.GeneratedMessage $_createMessage() => GetUnreadCountResponse._();
  @$core.override
  GetUnreadCountResponse createEmptyInstance() => GetUnreadCountResponse._();
  @$core.pragma('dart2js:noInline')
  static GetUnreadCountResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GetUnreadCountResponse>(
          GetUnreadCountResponse.$_createMessage);
  static GetUnreadCountResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get unreadCount => $_getI64(0);
  @$pb.TagNumber(1)
  set unreadCount($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUnreadCount() => $_has(0);
  @$pb.TagNumber(1)
  void clearUnreadCount() => $_clearField(1);
}

class MarkReadRequest extends $pb.GeneratedMessage {
  factory MarkReadRequest({
    $core.Iterable<$core.String>? ids,
  }) {
    final result = MarkReadRequest._();
    if (ids != null) result.ids.addAll(ids);
    return result;
  }

  MarkReadRequest._();

  factory MarkReadRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarkReadRequest()..mergeFromBuffer(data, registry);
  factory MarkReadRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarkReadRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'MarkReadRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: MarkReadRequest.$_createMessage)
    ..pPS(1, _omitFieldNames ? '' : 'ids')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarkReadRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarkReadRequest copyWith(void Function(MarkReadRequest) updates) =>
      super.copyWith((message) => updates(message as MarkReadRequest)) as MarkReadRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MarkReadRequest() / MarkReadRequest.new instead')
  static MarkReadRequest create() => MarkReadRequest._();
  static $pb.GeneratedMessage $_createMessage() => MarkReadRequest._();
  @$core.override
  MarkReadRequest createEmptyInstance() => MarkReadRequest._();
  @$core.pragma('dart2js:noInline')
  static MarkReadRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MarkReadRequest>(MarkReadRequest.$_createMessage);
  static MarkReadRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get ids => $_getList(0);
}

class MarkAllReadRequest extends $pb.GeneratedMessage {
  factory MarkAllReadRequest({
    $1.Timestamp? before,
  }) {
    final result = MarkAllReadRequest._();
    if (before != null) result.before = before;
    return result;
  }

  MarkAllReadRequest._();

  factory MarkAllReadRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarkAllReadRequest()..mergeFromBuffer(data, registry);
  factory MarkAllReadRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarkAllReadRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'MarkAllReadRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: MarkAllReadRequest.$_createMessage)
    ..aOM<$1.Timestamp>(1, _omitFieldNames ? '' : 'before',
        subBuilder: $1.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarkAllReadRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarkAllReadRequest copyWith(void Function(MarkAllReadRequest) updates) =>
      super.copyWith((message) => updates(message as MarkAllReadRequest)) as MarkAllReadRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MarkAllReadRequest() / MarkAllReadRequest.new instead')
  static MarkAllReadRequest create() => MarkAllReadRequest._();
  static $pb.GeneratedMessage $_createMessage() => MarkAllReadRequest._();
  @$core.override
  MarkAllReadRequest createEmptyInstance() => MarkAllReadRequest._();
  @$core.pragma('dart2js:noInline')
  static MarkAllReadRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MarkAllReadRequest>(MarkAllReadRequest.$_createMessage);
  static MarkAllReadRequest? _defaultInstance;

  /// Marks only the items created up to this time, those the user has seen.
  /// Unset is every item.
  @$pb.TagNumber(1)
  $1.Timestamp get before => $_getN(0);
  @$pb.TagNumber(1)
  set before($1.Timestamp value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasBefore() => $_has(0);
  @$pb.TagNumber(1)
  void clearBefore() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.Timestamp ensureBefore() => $_ensure(0);
}

class GetPreferencesRequest extends $pb.GeneratedMessage {
  factory GetPreferencesRequest() => GetPreferencesRequest._();

  GetPreferencesRequest._();

  factory GetPreferencesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetPreferencesRequest()..mergeFromBuffer(data, registry);
  factory GetPreferencesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetPreferencesRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetPreferencesRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: GetPreferencesRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPreferencesRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPreferencesRequest copyWith(void Function(GetPreferencesRequest) updates) =>
      super.copyWith((message) => updates(message as GetPreferencesRequest))
          as GetPreferencesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetPreferencesRequest() / GetPreferencesRequest.new instead')
  static GetPreferencesRequest create() => GetPreferencesRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetPreferencesRequest._();
  @$core.override
  GetPreferencesRequest createEmptyInstance() => GetPreferencesRequest._();
  @$core.pragma('dart2js:noInline')
  static GetPreferencesRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GetPreferencesRequest>(
          GetPreferencesRequest.$_createMessage);
  static GetPreferencesRequest? _defaultInstance;
}

class UpdatePreferencesRequest extends $pb.GeneratedMessage {
  factory UpdatePreferencesRequest({
    $0.Preferences? preferences,
  }) {
    final result = UpdatePreferencesRequest._();
    if (preferences != null) result.preferences = preferences;
    return result;
  }

  UpdatePreferencesRequest._();

  factory UpdatePreferencesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdatePreferencesRequest()..mergeFromBuffer(data, registry);
  factory UpdatePreferencesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdatePreferencesRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdatePreferencesRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: UpdatePreferencesRequest.$_createMessage)
    ..aOM<$0.Preferences>(1, _omitFieldNames ? '' : 'preferences',
        subBuilder: $0.Preferences.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdatePreferencesRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdatePreferencesRequest copyWith(void Function(UpdatePreferencesRequest) updates) =>
      super.copyWith((message) => updates(message as UpdatePreferencesRequest))
          as UpdatePreferencesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UpdatePreferencesRequest() / UpdatePreferencesRequest.new instead')
  static UpdatePreferencesRequest create() => UpdatePreferencesRequest._();
  static $pb.GeneratedMessage $_createMessage() => UpdatePreferencesRequest._();
  @$core.override
  UpdatePreferencesRequest createEmptyInstance() => UpdatePreferencesRequest._();
  @$core.pragma('dart2js:noInline')
  static UpdatePreferencesRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UpdatePreferencesRequest>(
          UpdatePreferencesRequest.$_createMessage);
  static UpdatePreferencesRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $0.Preferences get preferences => $_getN(0);
  @$pb.TagNumber(1)
  set preferences($0.Preferences value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPreferences() => $_has(0);
  @$pb.TagNumber(1)
  void clearPreferences() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Preferences ensurePreferences() => $_ensure(0);
}

class CreateTemplateRequest extends $pb.GeneratedMessage {
  factory CreateTemplateRequest({
    $core.String? name,
    $0.TemplateContent? content,
  }) {
    final result = CreateTemplateRequest._();
    if (name != null) result.name = name;
    if (content != null) result.content = content;
    return result;
  }

  CreateTemplateRequest._();

  factory CreateTemplateRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateTemplateRequest()..mergeFromBuffer(data, registry);
  factory CreateTemplateRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateTemplateRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateTemplateRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: CreateTemplateRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOM<$0.TemplateContent>(2, _omitFieldNames ? '' : 'content',
        subBuilder: $0.TemplateContent.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateTemplateRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateTemplateRequest copyWith(void Function(CreateTemplateRequest) updates) =>
      super.copyWith((message) => updates(message as CreateTemplateRequest))
          as CreateTemplateRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CreateTemplateRequest() / CreateTemplateRequest.new instead')
  static CreateTemplateRequest create() => CreateTemplateRequest._();
  static $pb.GeneratedMessage $_createMessage() => CreateTemplateRequest._();
  @$core.override
  CreateTemplateRequest createEmptyInstance() => CreateTemplateRequest._();
  @$core.pragma('dart2js:noInline')
  static CreateTemplateRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CreateTemplateRequest>(
          CreateTemplateRequest.$_createMessage);
  static CreateTemplateRequest? _defaultInstance;

  /// 1 to 100 lower-case letters, digits, dots, hyphens and underscores, such
  /// as order.shipped. The name of a template that comes with bell, or a
  /// built-in one, takes its place once published.
  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $0.TemplateContent get content => $_getN(1);
  @$pb.TagNumber(2)
  set content($0.TemplateContent value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasContent() => $_has(1);
  @$pb.TagNumber(2)
  void clearContent() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.TemplateContent ensureContent() => $_ensure(1);
}

class UpdateTemplateRequest extends $pb.GeneratedMessage {
  factory UpdateTemplateRequest({
    $core.String? name,
    $fixnum.Int64? revision,
    $0.TemplateContent? content,
  }) {
    final result = UpdateTemplateRequest._();
    if (name != null) result.name = name;
    if (revision != null) result.revision = revision;
    if (content != null) result.content = content;
    return result;
  }

  UpdateTemplateRequest._();

  factory UpdateTemplateRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateTemplateRequest()..mergeFromBuffer(data, registry);
  factory UpdateTemplateRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateTemplateRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateTemplateRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: UpdateTemplateRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aInt64(2, _omitFieldNames ? '' : 'revision')
    ..aOM<$0.TemplateContent>(3, _omitFieldNames ? '' : 'content',
        subBuilder: $0.TemplateContent.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateTemplateRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateTemplateRequest copyWith(void Function(UpdateTemplateRequest) updates) =>
      super.copyWith((message) => updates(message as UpdateTemplateRequest))
          as UpdateTemplateRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UpdateTemplateRequest() / UpdateTemplateRequest.new instead')
  static UpdateTemplateRequest create() => UpdateTemplateRequest._();
  static $pb.GeneratedMessage $_createMessage() => UpdateTemplateRequest._();
  @$core.override
  UpdateTemplateRequest createEmptyInstance() => UpdateTemplateRequest._();
  @$core.pragma('dart2js:noInline')
  static UpdateTemplateRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UpdateTemplateRequest>(
          UpdateTemplateRequest.$_createMessage);
  static UpdateTemplateRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  /// The revision that was read; when the draft has changed since, the call
  /// fails with BELL_TEMPLATE_CHANGED.
  @$pb.TagNumber(2)
  $fixnum.Int64 get revision => $_getI64(1);
  @$pb.TagNumber(2)
  set revision($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRevision() => $_has(1);
  @$pb.TagNumber(2)
  void clearRevision() => $_clearField(2);

  @$pb.TagNumber(3)
  $0.TemplateContent get content => $_getN(2);
  @$pb.TagNumber(3)
  set content($0.TemplateContent value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasContent() => $_has(2);
  @$pb.TagNumber(3)
  void clearContent() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.TemplateContent ensureContent() => $_ensure(2);
}

class GetTemplateRequest extends $pb.GeneratedMessage {
  factory GetTemplateRequest({
    $core.String? name,
  }) {
    final result = GetTemplateRequest._();
    if (name != null) result.name = name;
    return result;
  }

  GetTemplateRequest._();

  factory GetTemplateRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetTemplateRequest()..mergeFromBuffer(data, registry);
  factory GetTemplateRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetTemplateRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'GetTemplateRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: GetTemplateRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetTemplateRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetTemplateRequest copyWith(void Function(GetTemplateRequest) updates) =>
      super.copyWith((message) => updates(message as GetTemplateRequest)) as GetTemplateRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetTemplateRequest() / GetTemplateRequest.new instead')
  static GetTemplateRequest create() => GetTemplateRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetTemplateRequest._();
  @$core.override
  GetTemplateRequest createEmptyInstance() => GetTemplateRequest._();
  @$core.pragma('dart2js:noInline')
  static GetTemplateRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetTemplateRequest>(GetTemplateRequest.$_createMessage);
  static GetTemplateRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);
}

class ListTemplatesRequest extends $pb.GeneratedMessage {
  factory ListTemplatesRequest({
    $core.int? pageSize,
    $core.String? pageToken,
  }) {
    final result = ListTemplatesRequest._();
    if (pageSize != null) result.pageSize = pageSize;
    if (pageToken != null) result.pageToken = pageToken;
    return result;
  }

  ListTemplatesRequest._();

  factory ListTemplatesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListTemplatesRequest()..mergeFromBuffer(data, registry);
  factory ListTemplatesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListTemplatesRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListTemplatesRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: ListTemplatesRequest.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'pageSize')
    ..aOS(2, _omitFieldNames ? '' : 'pageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListTemplatesRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListTemplatesRequest copyWith(void Function(ListTemplatesRequest) updates) =>
      super.copyWith((message) => updates(message as ListTemplatesRequest)) as ListTemplatesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListTemplatesRequest() / ListTemplatesRequest.new instead')
  static ListTemplatesRequest create() => ListTemplatesRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListTemplatesRequest._();
  @$core.override
  ListTemplatesRequest createEmptyInstance() => ListTemplatesRequest._();
  @$core.pragma('dart2js:noInline')
  static ListTemplatesRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListTemplatesRequest>(ListTemplatesRequest.$_createMessage);
  static ListTemplatesRequest? _defaultInstance;

  /// At most 100; zero is 50.
  @$pb.TagNumber(1)
  $core.int get pageSize => $_getIZ(0);
  @$pb.TagNumber(1)
  set pageSize($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPageSize() => $_has(0);
  @$pb.TagNumber(1)
  void clearPageSize() => $_clearField(1);

  /// The next_page_token of the previous page.
  @$pb.TagNumber(2)
  $core.String get pageToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set pageToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPageToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearPageToken() => $_clearField(2);
}

class ListTemplatesResponse extends $pb.GeneratedMessage {
  factory ListTemplatesResponse({
    $core.Iterable<$0.Template>? templates,
    $core.String? nextPageToken,
  }) {
    final result = ListTemplatesResponse._();
    if (templates != null) result.templates.addAll(templates);
    if (nextPageToken != null) result.nextPageToken = nextPageToken;
    return result;
  }

  ListTemplatesResponse._();

  factory ListTemplatesResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListTemplatesResponse()..mergeFromBuffer(data, registry);
  factory ListTemplatesResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListTemplatesResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListTemplatesResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: ListTemplatesResponse.$_createMessage)
    ..pPM<$0.Template>(1, _omitFieldNames ? '' : 'templates',
        subBuilder: $0.Template.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'nextPageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListTemplatesResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListTemplatesResponse copyWith(void Function(ListTemplatesResponse) updates) =>
      super.copyWith((message) => updates(message as ListTemplatesResponse))
          as ListTemplatesResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListTemplatesResponse() / ListTemplatesResponse.new instead')
  static ListTemplatesResponse create() => ListTemplatesResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListTemplatesResponse._();
  @$core.override
  ListTemplatesResponse createEmptyInstance() => ListTemplatesResponse._();
  @$core.pragma('dart2js:noInline')
  static ListTemplatesResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListTemplatesResponse>(
          ListTemplatesResponse.$_createMessage);
  static ListTemplatesResponse? _defaultInstance;

  /// Without texts and problems.
  @$pb.TagNumber(1)
  $pb.PbList<$0.Template> get templates => $_getList(0);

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

class PreviewTemplateRequest extends $pb.GeneratedMessage {
  factory PreviewTemplateRequest({
    $core.String? name,
    $core.int? version,
    $core.String? locale,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? data,
  }) {
    final result = PreviewTemplateRequest._();
    if (name != null) result.name = name;
    if (version != null) result.version = version;
    if (locale != null) result.locale = locale;
    if (data != null) result.data.addEntries(data);
    return result;
  }

  PreviewTemplateRequest._();

  factory PreviewTemplateRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PreviewTemplateRequest()..mergeFromBuffer(data, registry);
  factory PreviewTemplateRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PreviewTemplateRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PreviewTemplateRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: PreviewTemplateRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aI(2, _omitFieldNames ? '' : 'version')
    ..aOS(3, _omitFieldNames ? '' : 'locale')
    ..m<$core.String, $core.String>(4, _omitFieldNames ? '' : 'data',
        entryClassName: 'PreviewTemplateRequest.DataEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('bell.v1'))
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PreviewTemplateRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PreviewTemplateRequest copyWith(void Function(PreviewTemplateRequest) updates) =>
      super.copyWith((message) => updates(message as PreviewTemplateRequest))
          as PreviewTemplateRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PreviewTemplateRequest() / PreviewTemplateRequest.new instead')
  static PreviewTemplateRequest create() => PreviewTemplateRequest._();
  static $pb.GeneratedMessage $_createMessage() => PreviewTemplateRequest._();
  @$core.override
  PreviewTemplateRequest createEmptyInstance() => PreviewTemplateRequest._();
  @$core.pragma('dart2js:noInline')
  static PreviewTemplateRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PreviewTemplateRequest>(
          PreviewTemplateRequest.$_createMessage);
  static PreviewTemplateRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  /// A published version, or 0 for the draft.
  @$pb.TagNumber(2)
  $core.int get version => $_getIZ(1);
  @$pb.TagNumber(2)
  set version($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearVersion() => $_clearField(2);

  /// The language to word it in. Empty, or one the template does not have, is
  /// the default.
  @$pb.TagNumber(3)
  $core.String get locale => $_getSZ(2);
  @$pb.TagNumber(3)
  set locale($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLocale() => $_has(2);
  @$pb.TagNumber(3)
  void clearLocale() => $_clearField(3);

  /// Sample values of the placeholders.
  @$pb.TagNumber(4)
  $pb.PbMap<$core.String, $core.String> get data => $_getMap(3);
}

class PreviewTemplateResponse extends $pb.GeneratedMessage {
  factory PreviewTemplateResponse({
    $core.String? locale,
    $core.Iterable<$0.ChannelPreview>? channels,
    $core.Iterable<$core.String>? problems,
  }) {
    final result = PreviewTemplateResponse._();
    if (locale != null) result.locale = locale;
    if (channels != null) result.channels.addAll(channels);
    if (problems != null) result.problems.addAll(problems);
    return result;
  }

  PreviewTemplateResponse._();

  factory PreviewTemplateResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PreviewTemplateResponse()..mergeFromBuffer(data, registry);
  factory PreviewTemplateResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PreviewTemplateResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PreviewTemplateResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: PreviewTemplateResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'locale')
    ..pPM<$0.ChannelPreview>(2, _omitFieldNames ? '' : 'channels',
        subBuilder: $0.ChannelPreview.$_createMessage)
    ..pPS(3, _omitFieldNames ? '' : 'problems')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PreviewTemplateResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PreviewTemplateResponse copyWith(void Function(PreviewTemplateResponse) updates) =>
      super.copyWith((message) => updates(message as PreviewTemplateResponse))
          as PreviewTemplateResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PreviewTemplateResponse() / PreviewTemplateResponse.new instead')
  static PreviewTemplateResponse create() => PreviewTemplateResponse._();
  static $pb.GeneratedMessage $_createMessage() => PreviewTemplateResponse._();
  @$core.override
  PreviewTemplateResponse createEmptyInstance() => PreviewTemplateResponse._();
  @$core.pragma('dart2js:noInline')
  static PreviewTemplateResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PreviewTemplateResponse>(
          PreviewTemplateResponse.$_createMessage);
  static PreviewTemplateResponse? _defaultInstance;

  /// The locale it is worded in.
  @$pb.TagNumber(1)
  $core.String get locale => $_getSZ(0);
  @$pb.TagNumber(1)
  set locale($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLocale() => $_has(0);
  @$pb.TagNumber(1)
  void clearLocale() => $_clearField(1);

  /// One per channel that the template can reach.
  @$pb.TagNumber(2)
  $pb.PbList<$0.ChannelPreview> get channels => $_getList(1);

  /// What keeps the template from being published.
  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get problems => $_getList(2);
}

class PublishTemplateRequest extends $pb.GeneratedMessage {
  factory PublishTemplateRequest({
    $core.String? name,
    $fixnum.Int64? revision,
  }) {
    final result = PublishTemplateRequest._();
    if (name != null) result.name = name;
    if (revision != null) result.revision = revision;
    return result;
  }

  PublishTemplateRequest._();

  factory PublishTemplateRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PublishTemplateRequest()..mergeFromBuffer(data, registry);
  factory PublishTemplateRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PublishTemplateRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PublishTemplateRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: PublishTemplateRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aInt64(2, _omitFieldNames ? '' : 'revision')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PublishTemplateRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PublishTemplateRequest copyWith(void Function(PublishTemplateRequest) updates) =>
      super.copyWith((message) => updates(message as PublishTemplateRequest))
          as PublishTemplateRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PublishTemplateRequest() / PublishTemplateRequest.new instead')
  static PublishTemplateRequest create() => PublishTemplateRequest._();
  static $pb.GeneratedMessage $_createMessage() => PublishTemplateRequest._();
  @$core.override
  PublishTemplateRequest createEmptyInstance() => PublishTemplateRequest._();
  @$core.pragma('dart2js:noInline')
  static PublishTemplateRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PublishTemplateRequest>(
          PublishTemplateRequest.$_createMessage);
  static PublishTemplateRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  /// The revision that was previewed; when the draft has changed since, the
  /// call fails with BELL_TEMPLATE_CHANGED.
  @$pb.TagNumber(2)
  $fixnum.Int64 get revision => $_getI64(1);
  @$pb.TagNumber(2)
  set revision($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRevision() => $_has(1);
  @$pb.TagNumber(2)
  void clearRevision() => $_clearField(2);
}

class RollbackTemplateRequest extends $pb.GeneratedMessage {
  factory RollbackTemplateRequest({
    $core.String? name,
    $core.int? version,
  }) {
    final result = RollbackTemplateRequest._();
    if (name != null) result.name = name;
    if (version != null) result.version = version;
    return result;
  }

  RollbackTemplateRequest._();

  factory RollbackTemplateRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RollbackTemplateRequest()..mergeFromBuffer(data, registry);
  factory RollbackTemplateRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RollbackTemplateRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RollbackTemplateRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: RollbackTemplateRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aI(2, _omitFieldNames ? '' : 'version')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RollbackTemplateRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RollbackTemplateRequest copyWith(void Function(RollbackTemplateRequest) updates) =>
      super.copyWith((message) => updates(message as RollbackTemplateRequest))
          as RollbackTemplateRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RollbackTemplateRequest() / RollbackTemplateRequest.new instead')
  static RollbackTemplateRequest create() => RollbackTemplateRequest._();
  static $pb.GeneratedMessage $_createMessage() => RollbackTemplateRequest._();
  @$core.override
  RollbackTemplateRequest createEmptyInstance() => RollbackTemplateRequest._();
  @$core.pragma('dart2js:noInline')
  static RollbackTemplateRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RollbackTemplateRequest>(
          RollbackTemplateRequest.$_createMessage);
  static RollbackTemplateRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  /// A published version, or 0 for none.
  @$pb.TagNumber(2)
  $core.int get version => $_getIZ(1);
  @$pb.TagNumber(2)
  set version($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearVersion() => $_clearField(2);
}

class ListTemplateVersionsRequest extends $pb.GeneratedMessage {
  factory ListTemplateVersionsRequest({
    $core.String? name,
    $core.int? pageSize,
    $core.String? pageToken,
  }) {
    final result = ListTemplateVersionsRequest._();
    if (name != null) result.name = name;
    if (pageSize != null) result.pageSize = pageSize;
    if (pageToken != null) result.pageToken = pageToken;
    return result;
  }

  ListTemplateVersionsRequest._();

  factory ListTemplateVersionsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListTemplateVersionsRequest()..mergeFromBuffer(data, registry);
  factory ListTemplateVersionsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListTemplateVersionsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListTemplateVersionsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: ListTemplateVersionsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aI(2, _omitFieldNames ? '' : 'pageSize')
    ..aOS(3, _omitFieldNames ? '' : 'pageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListTemplateVersionsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListTemplateVersionsRequest copyWith(void Function(ListTemplateVersionsRequest) updates) =>
      super.copyWith((message) => updates(message as ListTemplateVersionsRequest))
          as ListTemplateVersionsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListTemplateVersionsRequest() / ListTemplateVersionsRequest.new instead')
  static ListTemplateVersionsRequest create() => ListTemplateVersionsRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListTemplateVersionsRequest._();
  @$core.override
  ListTemplateVersionsRequest createEmptyInstance() => ListTemplateVersionsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListTemplateVersionsRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListTemplateVersionsRequest>(
          ListTemplateVersionsRequest.$_createMessage);
  static ListTemplateVersionsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  /// At most 100; zero is 50.
  @$pb.TagNumber(2)
  $core.int get pageSize => $_getIZ(1);
  @$pb.TagNumber(2)
  set pageSize($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPageSize() => $_has(1);
  @$pb.TagNumber(2)
  void clearPageSize() => $_clearField(2);

  /// The next_page_token of the previous page.
  @$pb.TagNumber(3)
  $core.String get pageToken => $_getSZ(2);
  @$pb.TagNumber(3)
  set pageToken($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPageToken() => $_has(2);
  @$pb.TagNumber(3)
  void clearPageToken() => $_clearField(3);
}

class ListTemplateVersionsResponse extends $pb.GeneratedMessage {
  factory ListTemplateVersionsResponse({
    $core.Iterable<$0.TemplateVersion>? versions,
    $core.String? nextPageToken,
  }) {
    final result = ListTemplateVersionsResponse._();
    if (versions != null) result.versions.addAll(versions);
    if (nextPageToken != null) result.nextPageToken = nextPageToken;
    return result;
  }

  ListTemplateVersionsResponse._();

  factory ListTemplateVersionsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListTemplateVersionsResponse()..mergeFromBuffer(data, registry);
  factory ListTemplateVersionsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListTemplateVersionsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListTemplateVersionsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: ListTemplateVersionsResponse.$_createMessage)
    ..pPM<$0.TemplateVersion>(1, _omitFieldNames ? '' : 'versions',
        subBuilder: $0.TemplateVersion.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'nextPageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListTemplateVersionsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListTemplateVersionsResponse copyWith(void Function(ListTemplateVersionsResponse) updates) =>
      super.copyWith((message) => updates(message as ListTemplateVersionsResponse))
          as ListTemplateVersionsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListTemplateVersionsResponse() / ListTemplateVersionsResponse.new instead')
  static ListTemplateVersionsResponse create() => ListTemplateVersionsResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListTemplateVersionsResponse._();
  @$core.override
  ListTemplateVersionsResponse createEmptyInstance() => ListTemplateVersionsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListTemplateVersionsResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListTemplateVersionsResponse>(
          ListTemplateVersionsResponse.$_createMessage);
  static ListTemplateVersionsResponse? _defaultInstance;

  /// Without texts and problems.
  @$pb.TagNumber(1)
  $pb.PbList<$0.TemplateVersion> get versions => $_getList(0);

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

class GetTemplateVersionRequest extends $pb.GeneratedMessage {
  factory GetTemplateVersionRequest({
    $core.String? name,
    $core.int? version,
  }) {
    final result = GetTemplateVersionRequest._();
    if (name != null) result.name = name;
    if (version != null) result.version = version;
    return result;
  }

  GetTemplateVersionRequest._();

  factory GetTemplateVersionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetTemplateVersionRequest()..mergeFromBuffer(data, registry);
  factory GetTemplateVersionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetTemplateVersionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetTemplateVersionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: GetTemplateVersionRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aI(2, _omitFieldNames ? '' : 'version')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetTemplateVersionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetTemplateVersionRequest copyWith(void Function(GetTemplateVersionRequest) updates) =>
      super.copyWith((message) => updates(message as GetTemplateVersionRequest))
          as GetTemplateVersionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetTemplateVersionRequest() / GetTemplateVersionRequest.new instead')
  static GetTemplateVersionRequest create() => GetTemplateVersionRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetTemplateVersionRequest._();
  @$core.override
  GetTemplateVersionRequest createEmptyInstance() => GetTemplateVersionRequest._();
  @$core.pragma('dart2js:noInline')
  static GetTemplateVersionRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GetTemplateVersionRequest>(
          GetTemplateVersionRequest.$_createMessage);
  static GetTemplateVersionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get version => $_getIZ(1);
  @$pb.TagNumber(2)
  set version($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearVersion() => $_clearField(2);
}

/// NotificationService is bell's API for an app's backends. Call it with
/// Authorization: Bearer <one of the app's keys, which bell's console makes>.
/// A backend sees only its own app's notifications.
class NotificationServiceApi {
  final $pb.RpcClient _client;

  NotificationServiceApi(this._client);

  /// Send accepts a notification and returns it at once, before anything is
  /// sent: bell looks up the recipient, plans the channels and delivers in
  /// the background. Sending the same idempotency_key again returns the
  /// first notification with duplicate set.
  $async.Future<SendResponse> send($pb.ClientContext? ctx, SendRequest request) =>
      _client.invoke<SendResponse>(ctx, 'NotificationService', 'Send', request, SendResponse());

  /// GetNotification returns a notification of the caller's app, with what
  /// became of it on each channel.
  $async.Future<$0.Notification> getNotification(
          $pb.ClientContext? ctx, GetNotificationRequest request) =>
      _client.invoke<$0.Notification>(
          ctx, 'NotificationService', 'GetNotification', request, $0.Notification());
}

/// InboxService is bell's API for a signed-in user. Call it with
/// Authorization: Bearer <ward access token>, or through a gateway that signs
/// the caller's identity.
class InboxServiceApi {
  final $pb.RpcClient _client;

  InboxServiceApi(this._client);

  /// ListInbox lists the caller's inbox, newest first, with the unread count.
  $async.Future<ListInboxResponse> listInbox($pb.ClientContext? ctx, ListInboxRequest request) =>
      _client.invoke<ListInboxResponse>(
          ctx, 'InboxService', 'ListInbox', request, ListInboxResponse());

  /// GetUnreadCount counts the caller's unread items, for a badge.
  $async.Future<GetUnreadCountResponse> getUnreadCount(
          $pb.ClientContext? ctx, GetUnreadCountRequest request) =>
      _client.invoke<GetUnreadCountResponse>(
          ctx, 'InboxService', 'GetUnreadCount', request, GetUnreadCountResponse());

  /// MarkRead marks items of the caller's inbox read. IDs of no item of the
  /// caller's are ignored.
  $async.Future<GetUnreadCountResponse> markRead($pb.ClientContext? ctx, MarkReadRequest request) =>
      _client.invoke<GetUnreadCountResponse>(
          ctx, 'InboxService', 'MarkRead', request, GetUnreadCountResponse());

  /// MarkAllRead marks every item of the caller's inbox read.
  $async.Future<GetUnreadCountResponse> markAllRead(
          $pb.ClientContext? ctx, MarkAllReadRequest request) =>
      _client.invoke<GetUnreadCountResponse>(
          ctx, 'InboxService', 'MarkAllRead', request, GetUnreadCountResponse());

  /// GetPreferences returns the caller's preferences, empty until they set
  /// any.
  $async.Future<$0.Preferences> getPreferences(
          $pb.ClientContext? ctx, GetPreferencesRequest request) =>
      _client.invoke<$0.Preferences>(
          ctx, 'InboxService', 'GetPreferences', request, $0.Preferences());

  /// UpdatePreferences replaces the caller's preferences.
  $async.Future<$0.Preferences> updatePreferences(
          $pb.ClientContext? ctx, UpdatePreferencesRequest request) =>
      _client.invoke<$0.Preferences>(
          ctx, 'InboxService', 'UpdatePreferences', request, $0.Preferences());
}

/// TemplateService is bell's API for editing an app's templates in the
/// database, beside those that come with bell. Call it with
/// Authorization: Bearer <one of the app's admin keys, which bell's console
/// makes>. A caller sees only its own app's templates.
class TemplateServiceApi {
  final $pb.RpcClient _client;

  TemplateServiceApi(this._client);

  /// CreateTemplate stores a new template as a draft, which need not be
  /// complete.
  $async.Future<$0.Template> createTemplate(
          $pb.ClientContext? ctx, CreateTemplateRequest request) =>
      _client.invoke<$0.Template>(ctx, 'TemplateService', 'CreateTemplate', request, $0.Template());

  /// UpdateTemplate replaces the draft. What is live does not change.
  $async.Future<$0.Template> updateTemplate(
          $pb.ClientContext? ctx, UpdateTemplateRequest request) =>
      _client.invoke<$0.Template>(ctx, 'TemplateService', 'UpdateTemplate', request, $0.Template());

  /// GetTemplate returns a template with its draft.
  $async.Future<$0.Template> getTemplate($pb.ClientContext? ctx, GetTemplateRequest request) =>
      _client.invoke<$0.Template>(ctx, 'TemplateService', 'GetTemplate', request, $0.Template());

  /// ListTemplates lists the app's templates in the database by name.
  $async.Future<ListTemplatesResponse> listTemplates(
          $pb.ClientContext? ctx, ListTemplatesRequest request) =>
      _client.invoke<ListTemplatesResponse>(
          ctx, 'TemplateService', 'ListTemplates', request, ListTemplatesResponse());

  /// PreviewTemplate words the draft, or a version, with sample data, and
  /// sends nothing.
  $async.Future<PreviewTemplateResponse> previewTemplate(
          $pb.ClientContext? ctx, PreviewTemplateRequest request) =>
      _client.invoke<PreviewTemplateResponse>(
          ctx, 'TemplateService', 'PreviewTemplate', request, PreviewTemplateResponse());

  /// PublishTemplate makes the draft a new version, which words every
  /// notification accepted from then on; those accepted before keep theirs.
  /// Publishing a revision again makes the version it has live.
  $async.Future<$0.Template> publishTemplate(
          $pb.ClientContext? ctx, PublishTemplateRequest request) =>
      _client.invoke<$0.Template>(
          ctx, 'TemplateService', 'PublishTemplate', request, $0.Template());

  /// RollbackTemplate makes a version published before live again, or none,
  /// which gives the name back to the template that comes with bell, if any.
  $async.Future<$0.Template> rollbackTemplate(
          $pb.ClientContext? ctx, RollbackTemplateRequest request) =>
      _client.invoke<$0.Template>(
          ctx, 'TemplateService', 'RollbackTemplate', request, $0.Template());

  /// ListTemplateVersions lists the published versions, the newest first.
  $async.Future<ListTemplateVersionsResponse> listTemplateVersions(
          $pb.ClientContext? ctx, ListTemplateVersionsRequest request) =>
      _client.invoke<ListTemplateVersionsResponse>(
          ctx, 'TemplateService', 'ListTemplateVersions', request, ListTemplateVersionsResponse());

  /// GetTemplateVersion returns a published version.
  $async.Future<$0.TemplateVersion> getTemplateVersion(
          $pb.ClientContext? ctx, GetTemplateVersionRequest request) =>
      _client.invoke<$0.TemplateVersion>(
          ctx, 'TemplateService', 'GetTemplateVersion', request, $0.TemplateVersion());
}

const $core.bool _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
