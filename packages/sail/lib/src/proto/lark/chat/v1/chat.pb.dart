// This is a generated file - do not edit.
//
// Generated from lark/chat/v1/chat.proto.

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

import 'chat.pbenum.dart';
import 'resources.pb.dart' as $0;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'chat.pbenum.dart';

class SendMessageRequest extends $pb.GeneratedMessage {
  factory SendMessageRequest({
    $fixnum.Int64? conversationId,
    $core.String? peerId,
    $core.String? clientMsgId,
    $0.MessageKind? kind,
    $core.String? text,
    $0.Attachment? attachment,
    $0.Custom? custom,
    $core.Iterable<$core.String>? mentions,
    $core.bool? mentionAll,
    $fixnum.Int64? replyToSeq,
  }) {
    final result = SendMessageRequest._();
    if (conversationId != null) result.conversationId = conversationId;
    if (peerId != null) result.peerId = peerId;
    if (clientMsgId != null) result.clientMsgId = clientMsgId;
    if (kind != null) result.kind = kind;
    if (text != null) result.text = text;
    if (attachment != null) result.attachment = attachment;
    if (custom != null) result.custom = custom;
    if (mentions != null) result.mentions.addAll(mentions);
    if (mentionAll != null) result.mentionAll = mentionAll;
    if (replyToSeq != null) result.replyToSeq = replyToSeq;
    return result;
  }

  SendMessageRequest._();

  factory SendMessageRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SendMessageRequest()..mergeFromBuffer(data, registry);
  factory SendMessageRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SendMessageRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SendMessageRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: SendMessageRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..aOS(2, _omitFieldNames ? '' : 'peerId')
    ..aOS(3, _omitFieldNames ? '' : 'clientMsgId')
    ..aE<$0.MessageKind>(4, _omitFieldNames ? '' : 'kind', enumValues: $0.MessageKind.values)
    ..aOS(5, _omitFieldNames ? '' : 'text')
    ..aOM<$0.Attachment>(6, _omitFieldNames ? '' : 'attachment',
        subBuilder: $0.Attachment.$_createMessage)
    ..aOM<$0.Custom>(7, _omitFieldNames ? '' : 'custom', subBuilder: $0.Custom.$_createMessage)
    ..pPS(8, _omitFieldNames ? '' : 'mentions')
    ..aOB(9, _omitFieldNames ? '' : 'mentionAll')
    ..aInt64(10, _omitFieldNames ? '' : 'replyToSeq')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SendMessageRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SendMessageRequest copyWith(void Function(SendMessageRequest) updates) =>
      super.copyWith((message) => updates(message as SendMessageRequest)) as SendMessageRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SendMessageRequest() / SendMessageRequest.new instead')
  static SendMessageRequest create() => SendMessageRequest._();
  static $pb.GeneratedMessage $_createMessage() => SendMessageRequest._();
  @$core.override
  SendMessageRequest createEmptyInstance() => SendMessageRequest._();
  @$core.pragma('dart2js:noInline')
  static SendMessageRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SendMessageRequest>(SendMessageRequest.$_createMessage);
  static SendMessageRequest? _defaultInstance;

  /// The conversation, or 0 with peer_id.
  @$pb.TagNumber(1)
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);

  /// The other user of a direct conversation, instead of conversation_id.
  @$pb.TagNumber(2)
  $core.String get peerId => $_getSZ(1);
  @$pb.TagNumber(2)
  set peerId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPeerId() => $_has(1);
  @$pb.TagNumber(2)
  void clearPeerId() => $_clearField(2);

  /// The sender's ID of the message, such as a UUID, at most 64 characters.
  /// Required: a retry with the same ID returns the first message.
  @$pb.TagNumber(3)
  $core.String get clientMsgId => $_getSZ(2);
  @$pb.TagNumber(3)
  set clientMsgId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasClientMsgId() => $_has(2);
  @$pb.TagNumber(3)
  void clearClientMsgId() => $_clearField(3);

  /// TEXT, IMAGE, FILE, AUDIO, VIDEO or CUSTOM.
  @$pb.TagNumber(4)
  $0.MessageKind get kind => $_getN(3);
  @$pb.TagNumber(4)
  set kind($0.MessageKind value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasKind() => $_has(3);
  @$pb.TagNumber(4)
  void clearKind() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get text => $_getSZ(4);
  @$pb.TagNumber(5)
  set text($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasText() => $_has(4);
  @$pb.TagNumber(5)
  void clearText() => $_clearField(5);

  @$pb.TagNumber(6)
  $0.Attachment get attachment => $_getN(5);
  @$pb.TagNumber(6)
  set attachment($0.Attachment value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasAttachment() => $_has(5);
  @$pb.TagNumber(6)
  void clearAttachment() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.Attachment ensureAttachment() => $_ensure(5);

  @$pb.TagNumber(7)
  $0.Custom get custom => $_getN(6);
  @$pb.TagNumber(7)
  set custom($0.Custom value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasCustom() => $_has(6);
  @$pb.TagNumber(7)
  void clearCustom() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.Custom ensureCustom() => $_ensure(6);

  /// The IDs of the users, or agents, the message addresses, in the form of
  /// user IDs, at most messages.max_mentions after repeats are dropped. They
  /// need not be members. Any kind may mention.
  @$pb.TagNumber(8)
  $pb.PbList<$core.String> get mentions => $_getList(7);

  /// Address every member of a group. The owner and admins only, unless
  /// the app lets every member; not in direct conversations.
  /// With strict_mentions in the app, every ID must be a member's.
  @$pb.TagNumber(9)
  $core.bool get mentionAll => $_getBF(8);
  @$pb.TagNumber(9)
  set mentionAll($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(9)
  $core.bool hasMentionAll() => $_has(8);
  @$pb.TagNumber(9)
  void clearMentionAll() => $_clearField(9);

  /// The seq of an earlier message of the conversation, of TEXT to CUSTOM
  /// kind and not recalled, that this one answers.
  @$pb.TagNumber(10)
  $fixnum.Int64 get replyToSeq => $_getI64(9);
  @$pb.TagNumber(10)
  set replyToSeq($fixnum.Int64 value) => $_setInt64(9, value);
  @$pb.TagNumber(10)
  $core.bool hasReplyToSeq() => $_has(9);
  @$pb.TagNumber(10)
  void clearReplyToSeq() => $_clearField(10);
}

class SendMessageResponse extends $pb.GeneratedMessage {
  factory SendMessageResponse({
    $0.Message? message,
    $core.bool? duplicate,
  }) {
    final result = SendMessageResponse._();
    if (message != null) result.message = message;
    if (duplicate != null) result.duplicate = duplicate;
    return result;
  }

  SendMessageResponse._();

  factory SendMessageResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SendMessageResponse()..mergeFromBuffer(data, registry);
  factory SendMessageResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SendMessageResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SendMessageResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: SendMessageResponse.$_createMessage)
    ..aOM<$0.Message>(1, _omitFieldNames ? '' : 'message', subBuilder: $0.Message.$_createMessage)
    ..aOB(2, _omitFieldNames ? '' : 'duplicate')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SendMessageResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SendMessageResponse copyWith(void Function(SendMessageResponse) updates) =>
      super.copyWith((message) => updates(message as SendMessageResponse)) as SendMessageResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SendMessageResponse() / SendMessageResponse.new instead')
  static SendMessageResponse create() => SendMessageResponse._();
  static $pb.GeneratedMessage $_createMessage() => SendMessageResponse._();
  @$core.override
  SendMessageResponse createEmptyInstance() => SendMessageResponse._();
  @$core.pragma('dart2js:noInline')
  static SendMessageResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SendMessageResponse>(SendMessageResponse.$_createMessage);
  static SendMessageResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $0.Message get message => $_getN(0);
  @$pb.TagNumber(1)
  set message($0.Message value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMessage() => $_has(0);
  @$pb.TagNumber(1)
  void clearMessage() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Message ensureMessage() => $_ensure(0);

  /// The message was sent before with the same client_msg_id.
  @$pb.TagNumber(2)
  $core.bool get duplicate => $_getBF(1);
  @$pb.TagNumber(2)
  set duplicate($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDuplicate() => $_has(1);
  @$pb.TagNumber(2)
  void clearDuplicate() => $_clearField(2);
}

class PullMessagesRequest extends $pb.GeneratedMessage {
  factory PullMessagesRequest({
    $fixnum.Int64? conversationId,
    $fixnum.Int64? fromSeq,
    $core.int? limit,
    Direction? direction,
  }) {
    final result = PullMessagesRequest._();
    if (conversationId != null) result.conversationId = conversationId;
    if (fromSeq != null) result.fromSeq = fromSeq;
    if (limit != null) result.limit = limit;
    if (direction != null) result.direction = direction;
    return result;
  }

  PullMessagesRequest._();

  factory PullMessagesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PullMessagesRequest()..mergeFromBuffer(data, registry);
  factory PullMessagesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PullMessagesRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'PullMessagesRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: PullMessagesRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..aInt64(2, _omitFieldNames ? '' : 'fromSeq')
    ..aI(3, _omitFieldNames ? '' : 'limit')
    ..aE<Direction>(4, _omitFieldNames ? '' : 'direction', enumValues: Direction.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PullMessagesRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PullMessagesRequest copyWith(void Function(PullMessagesRequest) updates) =>
      super.copyWith((message) => updates(message as PullMessagesRequest)) as PullMessagesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PullMessagesRequest() / PullMessagesRequest.new instead')
  static PullMessagesRequest create() => PullMessagesRequest._();
  static $pb.GeneratedMessage $_createMessage() => PullMessagesRequest._();
  @$core.override
  PullMessagesRequest createEmptyInstance() => PullMessagesRequest._();
  @$core.pragma('dart2js:noInline')
  static PullMessagesRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PullMessagesRequest>(PullMessagesRequest.$_createMessage);
  static PullMessagesRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);

  /// The first seq to return, inclusive.
  @$pb.TagNumber(2)
  $fixnum.Int64 get fromSeq => $_getI64(1);
  @$pb.TagNumber(2)
  set fromSeq($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFromSeq() => $_has(1);
  @$pb.TagNumber(2)
  void clearFromSeq() => $_clearField(2);

  /// At most 200; 0 means 50.
  @$pb.TagNumber(3)
  $core.int get limit => $_getIZ(2);
  @$pb.TagNumber(3)
  set limit($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLimit() => $_has(2);
  @$pb.TagNumber(3)
  void clearLimit() => $_clearField(3);

  @$pb.TagNumber(4)
  Direction get direction => $_getN(3);
  @$pb.TagNumber(4)
  set direction(Direction value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasDirection() => $_has(3);
  @$pb.TagNumber(4)
  void clearDirection() => $_clearField(4);
}

class PullMessagesResponse extends $pb.GeneratedMessage {
  factory PullMessagesResponse({
    $core.Iterable<$0.Message>? messages,
    $fixnum.Int64? maxSeq,
    $core.bool? hasMore,
  }) {
    final result = PullMessagesResponse._();
    if (messages != null) result.messages.addAll(messages);
    if (maxSeq != null) result.maxSeq = maxSeq;
    if (hasMore != null) result.hasMore = hasMore;
    return result;
  }

  PullMessagesResponse._();

  factory PullMessagesResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PullMessagesResponse()..mergeFromBuffer(data, registry);
  factory PullMessagesResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PullMessagesResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'PullMessagesResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: PullMessagesResponse.$_createMessage)
    ..pPM<$0.Message>(1, _omitFieldNames ? '' : 'messages', subBuilder: $0.Message.$_createMessage)
    ..aInt64(2, _omitFieldNames ? '' : 'maxSeq')
    ..aOB(3, _omitFieldNames ? '' : 'hasMore')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PullMessagesResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PullMessagesResponse copyWith(void Function(PullMessagesResponse) updates) =>
      super.copyWith((message) => updates(message as PullMessagesResponse)) as PullMessagesResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PullMessagesResponse() / PullMessagesResponse.new instead')
  static PullMessagesResponse create() => PullMessagesResponse._();
  static $pb.GeneratedMessage $_createMessage() => PullMessagesResponse._();
  @$core.override
  PullMessagesResponse createEmptyInstance() => PullMessagesResponse._();
  @$core.pragma('dart2js:noInline')
  static PullMessagesResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PullMessagesResponse>(PullMessagesResponse.$_createMessage);
  static PullMessagesResponse? _defaultInstance;

  /// In the order asked for.
  @$pb.TagNumber(1)
  $pb.PbList<$0.Message> get messages => $_getList(0);

  @$pb.TagNumber(2)
  $fixnum.Int64 get maxSeq => $_getI64(1);
  @$pb.TagNumber(2)
  set maxSeq($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMaxSeq() => $_has(1);
  @$pb.TagNumber(2)
  void clearMaxSeq() => $_clearField(2);

  /// More messages lie beyond the last one in the direction asked for.
  @$pb.TagNumber(3)
  $core.bool get hasMore => $_getBF(2);
  @$pb.TagNumber(3)
  set hasMore($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasHasMore() => $_has(2);
  @$pb.TagNumber(3)
  void clearHasMore() => $_clearField(3);
}

class SearchMessagesRequest extends $pb.GeneratedMessage {
  factory SearchMessagesRequest({
    $core.String? query,
    $fixnum.Int64? conversationId,
    $core.String? senderId,
    $core.Iterable<$0.MessageKind>? kinds,
    $1.Timestamp? startTime,
    $1.Timestamp? endTime,
    $core.int? pageSize,
    $core.String? pageToken,
  }) {
    final result = SearchMessagesRequest._();
    if (query != null) result.query = query;
    if (conversationId != null) result.conversationId = conversationId;
    if (senderId != null) result.senderId = senderId;
    if (kinds != null) result.kinds.addAll(kinds);
    if (startTime != null) result.startTime = startTime;
    if (endTime != null) result.endTime = endTime;
    if (pageSize != null) result.pageSize = pageSize;
    if (pageToken != null) result.pageToken = pageToken;
    return result;
  }

  SearchMessagesRequest._();

  factory SearchMessagesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SearchMessagesRequest()..mergeFromBuffer(data, registry);
  factory SearchMessagesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SearchMessagesRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SearchMessagesRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: SearchMessagesRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'query')
    ..aInt64(2, _omitFieldNames ? '' : 'conversationId')
    ..aOS(3, _omitFieldNames ? '' : 'senderId')
    ..pc<$0.MessageKind>(4, _omitFieldNames ? '' : 'kinds', $pb.PbFieldType.KE,
        valueOf: $0.MessageKind.valueOf,
        enumValues: $0.MessageKind.values,
        defaultEnumValue: $0.MessageKind.MESSAGE_KIND_UNSPECIFIED)
    ..aOM<$1.Timestamp>(5, _omitFieldNames ? '' : 'startTime',
        subBuilder: $1.Timestamp.$_createMessage)
    ..aOM<$1.Timestamp>(6, _omitFieldNames ? '' : 'endTime',
        subBuilder: $1.Timestamp.$_createMessage)
    ..aI(7, _omitFieldNames ? '' : 'pageSize')
    ..aOS(8, _omitFieldNames ? '' : 'pageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SearchMessagesRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SearchMessagesRequest copyWith(void Function(SearchMessagesRequest) updates) =>
      super.copyWith((message) => updates(message as SearchMessagesRequest))
          as SearchMessagesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SearchMessagesRequest() / SearchMessagesRequest.new instead')
  static SearchMessagesRequest create() => SearchMessagesRequest._();
  static $pb.GeneratedMessage $_createMessage() => SearchMessagesRequest._();
  @$core.override
  SearchMessagesRequest createEmptyInstance() => SearchMessagesRequest._();
  @$core.pragma('dart2js:noInline')
  static SearchMessagesRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SearchMessagesRequest>(
          SearchMessagesRequest.$_createMessage);
  static SearchMessagesRequest? _defaultInstance;

  /// The words to find, at most 200 characters. A message matches when its
  /// text, caption, file name and fallback text together have every word, in
  /// any order. A run of Chinese, Japanese or Korean
  /// characters must appear as it is written. Case, accents, full-width
  /// forms and English plurals make no difference; everything but letters
  /// and digits separates words.
  @$pb.TagNumber(1)
  $core.String get query => $_getSZ(0);
  @$pb.TagNumber(1)
  set query($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasQuery() => $_has(0);
  @$pb.TagNumber(1)
  void clearQuery() => $_clearField(1);

  /// Search this conversation alone, or, with 0, all of the caller's.
  @$pb.TagNumber(2)
  $fixnum.Int64 get conversationId => $_getI64(1);
  @$pb.TagNumber(2)
  set conversationId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasConversationId() => $_has(1);
  @$pb.TagNumber(2)
  void clearConversationId() => $_clearField(2);

  /// Find only the messages of this sender.
  @$pb.TagNumber(3)
  $core.String get senderId => $_getSZ(2);
  @$pb.TagNumber(3)
  set senderId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSenderId() => $_has(2);
  @$pb.TagNumber(3)
  void clearSenderId() => $_clearField(3);

  /// Find only messages of these kinds, TEXT to CUSTOM; empty finds all of
  /// them.
  @$pb.TagNumber(4)
  $pb.PbList<$0.MessageKind> get kinds => $_getList(3);

  /// Find only messages sent at or after start_time and before end_time.
  @$pb.TagNumber(5)
  $1.Timestamp get startTime => $_getN(4);
  @$pb.TagNumber(5)
  set startTime($1.Timestamp value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasStartTime() => $_has(4);
  @$pb.TagNumber(5)
  void clearStartTime() => $_clearField(5);
  @$pb.TagNumber(5)
  $1.Timestamp ensureStartTime() => $_ensure(4);

  @$pb.TagNumber(6)
  $1.Timestamp get endTime => $_getN(5);
  @$pb.TagNumber(6)
  set endTime($1.Timestamp value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasEndTime() => $_has(5);
  @$pb.TagNumber(6)
  void clearEndTime() => $_clearField(6);
  @$pb.TagNumber(6)
  $1.Timestamp ensureEndTime() => $_ensure(5);

  /// At most 50; 0 means 20.
  @$pb.TagNumber(7)
  $core.int get pageSize => $_getIZ(6);
  @$pb.TagNumber(7)
  set pageSize($core.int value) => $_setSignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasPageSize() => $_has(6);
  @$pb.TagNumber(7)
  void clearPageSize() => $_clearField(7);

  /// From the previous page. Page tokens hold no query: pass the same
  /// request with each.
  @$pb.TagNumber(8)
  $core.String get pageToken => $_getSZ(7);
  @$pb.TagNumber(8)
  set pageToken($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasPageToken() => $_has(7);
  @$pb.TagNumber(8)
  void clearPageToken() => $_clearField(8);
}

class SearchMessagesResponse extends $pb.GeneratedMessage {
  factory SearchMessagesResponse({
    $core.Iterable<SearchHit>? hits,
    $core.String? nextPageToken,
  }) {
    final result = SearchMessagesResponse._();
    if (hits != null) result.hits.addAll(hits);
    if (nextPageToken != null) result.nextPageToken = nextPageToken;
    return result;
  }

  SearchMessagesResponse._();

  factory SearchMessagesResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SearchMessagesResponse()..mergeFromBuffer(data, registry);
  factory SearchMessagesResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SearchMessagesResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SearchMessagesResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: SearchMessagesResponse.$_createMessage)
    ..pPM<SearchHit>(1, _omitFieldNames ? '' : 'hits', subBuilder: SearchHit.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'nextPageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SearchMessagesResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SearchMessagesResponse copyWith(void Function(SearchMessagesResponse) updates) =>
      super.copyWith((message) => updates(message as SearchMessagesResponse))
          as SearchMessagesResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SearchMessagesResponse() / SearchMessagesResponse.new instead')
  static SearchMessagesResponse create() => SearchMessagesResponse._();
  static $pb.GeneratedMessage $_createMessage() => SearchMessagesResponse._();
  @$core.override
  SearchMessagesResponse createEmptyInstance() => SearchMessagesResponse._();
  @$core.pragma('dart2js:noInline')
  static SearchMessagesResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SearchMessagesResponse>(
          SearchMessagesResponse.$_createMessage);
  static SearchMessagesResponse? _defaultInstance;

  /// The newest first, by message_id.
  @$pb.TagNumber(1)
  $pb.PbList<SearchHit> get hits => $_getList(0);

  @$pb.TagNumber(2)
  $core.String get nextPageToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set nextPageToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNextPageToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearNextPageToken() => $_clearField(2);
}

/// SearchHit is a message that matches, as it reads now, edits included.
class SearchHit extends $pb.GeneratedMessage {
  factory SearchHit({
    $0.Message? message,
    $core.Iterable<Highlight>? highlights,
  }) {
    final result = SearchHit._();
    if (message != null) result.message = message;
    if (highlights != null) result.highlights.addAll(highlights);
    return result;
  }

  SearchHit._();

  factory SearchHit.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SearchHit()..mergeFromBuffer(data, registry);
  factory SearchHit.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SearchHit()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SearchHit',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: SearchHit.$_createMessage)
    ..aOM<$0.Message>(1, _omitFieldNames ? '' : 'message', subBuilder: $0.Message.$_createMessage)
    ..pPM<Highlight>(2, _omitFieldNames ? '' : 'highlights', subBuilder: Highlight.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SearchHit clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SearchHit copyWith(void Function(SearchHit) updates) =>
      super.copyWith((message) => updates(message as SearchHit)) as SearchHit;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SearchHit() / SearchHit.new instead')
  static SearchHit create() => SearchHit._();
  static $pb.GeneratedMessage $_createMessage() => SearchHit._();
  @$core.override
  SearchHit createEmptyInstance() => SearchHit._();
  @$core.pragma('dart2js:noInline')
  static SearchHit getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SearchHit>(SearchHit.$_createMessage);
  static SearchHit? _defaultInstance;

  @$pb.TagNumber(1)
  $0.Message get message => $_getN(0);
  @$pb.TagNumber(1)
  set message($0.Message value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMessage() => $_has(0);
  @$pb.TagNumber(1)
  void clearMessage() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Message ensureMessage() => $_ensure(0);

  /// Where the words are, in the order of the fields and of their text, not
  /// overlapping.
  @$pb.TagNumber(2)
  $pb.PbList<Highlight> get highlights => $_getList(1);
}

/// Highlight is a matched range of a field: from start, inclusive, to end,
/// exclusive, in UTF-16 code units, which strings of Dart, JavaScript, Java
/// and Kotlin are indexed by.
class Highlight extends $pb.GeneratedMessage {
  factory Highlight({
    SearchField? field_1,
    $core.int? start,
    $core.int? end,
  }) {
    final result = Highlight._();
    if (field_1 != null) result.field_1 = field_1;
    if (start != null) result.start = start;
    if (end != null) result.end = end;
    return result;
  }

  Highlight._();

  factory Highlight.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Highlight()..mergeFromBuffer(data, registry);
  factory Highlight.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Highlight()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Highlight',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: Highlight.$_createMessage)
    ..aE<SearchField>(1, _omitFieldNames ? '' : 'field', enumValues: SearchField.values)
    ..aI(2, _omitFieldNames ? '' : 'start')
    ..aI(3, _omitFieldNames ? '' : 'end')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Highlight clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Highlight copyWith(void Function(Highlight) updates) =>
      super.copyWith((message) => updates(message as Highlight)) as Highlight;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Highlight() / Highlight.new instead')
  static Highlight create() => Highlight._();
  static $pb.GeneratedMessage $_createMessage() => Highlight._();
  @$core.override
  Highlight createEmptyInstance() => Highlight._();
  @$core.pragma('dart2js:noInline')
  static Highlight getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Highlight>(Highlight.$_createMessage);
  static Highlight? _defaultInstance;

  @$pb.TagNumber(1)
  SearchField get field_1 => $_getN(0);
  @$pb.TagNumber(1)
  set field_1(SearchField value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasField_1() => $_has(0);
  @$pb.TagNumber(1)
  void clearField_1() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get start => $_getIZ(1);
  @$pb.TagNumber(2)
  set start($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasStart() => $_has(1);
  @$pb.TagNumber(2)
  void clearStart() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get end => $_getIZ(2);
  @$pb.TagNumber(3)
  set end($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEnd() => $_has(2);
  @$pb.TagNumber(3)
  void clearEnd() => $_clearField(3);
}

class MarkReadRequest extends $pb.GeneratedMessage {
  factory MarkReadRequest({
    $fixnum.Int64? conversationId,
    $fixnum.Int64? seq,
  }) {
    final result = MarkReadRequest._();
    if (conversationId != null) result.conversationId = conversationId;
    if (seq != null) result.seq = seq;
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
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: MarkReadRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..aInt64(2, _omitFieldNames ? '' : 'seq')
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
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);

  /// The highest seq read; 0 means the conversation's newest.
  @$pb.TagNumber(2)
  $fixnum.Int64 get seq => $_getI64(1);
  @$pb.TagNumber(2)
  set seq($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSeq() => $_has(1);
  @$pb.TagNumber(2)
  void clearSeq() => $_clearField(2);
}

class MarkReadResponse extends $pb.GeneratedMessage {
  factory MarkReadResponse({
    $fixnum.Int64? readSeq,
    $fixnum.Int64? unreadCount,
  }) {
    final result = MarkReadResponse._();
    if (readSeq != null) result.readSeq = readSeq;
    if (unreadCount != null) result.unreadCount = unreadCount;
    return result;
  }

  MarkReadResponse._();

  factory MarkReadResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarkReadResponse()..mergeFromBuffer(data, registry);
  factory MarkReadResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarkReadResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'MarkReadResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: MarkReadResponse.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'readSeq')
    ..aInt64(2, _omitFieldNames ? '' : 'unreadCount')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarkReadResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarkReadResponse copyWith(void Function(MarkReadResponse) updates) =>
      super.copyWith((message) => updates(message as MarkReadResponse)) as MarkReadResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MarkReadResponse() / MarkReadResponse.new instead')
  static MarkReadResponse create() => MarkReadResponse._();
  static $pb.GeneratedMessage $_createMessage() => MarkReadResponse._();
  @$core.override
  MarkReadResponse createEmptyInstance() => MarkReadResponse._();
  @$core.pragma('dart2js:noInline')
  static MarkReadResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MarkReadResponse>(MarkReadResponse.$_createMessage);
  static MarkReadResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get readSeq => $_getI64(0);
  @$pb.TagNumber(1)
  set readSeq($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasReadSeq() => $_has(0);
  @$pb.TagNumber(1)
  void clearReadSeq() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get unreadCount => $_getI64(1);
  @$pb.TagNumber(2)
  set unreadCount($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUnreadCount() => $_has(1);
  @$pb.TagNumber(2)
  void clearUnreadCount() => $_clearField(2);
}

class MarkUnreadRequest extends $pb.GeneratedMessage {
  factory MarkUnreadRequest({
    $fixnum.Int64? conversationId,
  }) {
    final result = MarkUnreadRequest._();
    if (conversationId != null) result.conversationId = conversationId;
    return result;
  }

  MarkUnreadRequest._();

  factory MarkUnreadRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarkUnreadRequest()..mergeFromBuffer(data, registry);
  factory MarkUnreadRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarkUnreadRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'MarkUnreadRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: MarkUnreadRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarkUnreadRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarkUnreadRequest copyWith(void Function(MarkUnreadRequest) updates) =>
      super.copyWith((message) => updates(message as MarkUnreadRequest)) as MarkUnreadRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MarkUnreadRequest() / MarkUnreadRequest.new instead')
  static MarkUnreadRequest create() => MarkUnreadRequest._();
  static $pb.GeneratedMessage $_createMessage() => MarkUnreadRequest._();
  @$core.override
  MarkUnreadRequest createEmptyInstance() => MarkUnreadRequest._();
  @$core.pragma('dart2js:noInline')
  static MarkUnreadRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MarkUnreadRequest>(MarkUnreadRequest.$_createMessage);
  static MarkUnreadRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);
}

class MarkUnreadResponse extends $pb.GeneratedMessage {
  factory MarkUnreadResponse() => MarkUnreadResponse._();

  MarkUnreadResponse._();

  factory MarkUnreadResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarkUnreadResponse()..mergeFromBuffer(data, registry);
  factory MarkUnreadResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarkUnreadResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'MarkUnreadResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: MarkUnreadResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarkUnreadResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarkUnreadResponse copyWith(void Function(MarkUnreadResponse) updates) =>
      super.copyWith((message) => updates(message as MarkUnreadResponse)) as MarkUnreadResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MarkUnreadResponse() / MarkUnreadResponse.new instead')
  static MarkUnreadResponse create() => MarkUnreadResponse._();
  static $pb.GeneratedMessage $_createMessage() => MarkUnreadResponse._();
  @$core.override
  MarkUnreadResponse createEmptyInstance() => MarkUnreadResponse._();
  @$core.pragma('dart2js:noInline')
  static MarkUnreadResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MarkUnreadResponse>(MarkUnreadResponse.$_createMessage);
  static MarkUnreadResponse? _defaultInstance;
}

class ClearHistoryRequest extends $pb.GeneratedMessage {
  factory ClearHistoryRequest({
    $fixnum.Int64? conversationId,
    $fixnum.Int64? throughSeq,
  }) {
    final result = ClearHistoryRequest._();
    if (conversationId != null) result.conversationId = conversationId;
    if (throughSeq != null) result.throughSeq = throughSeq;
    return result;
  }

  ClearHistoryRequest._();

  factory ClearHistoryRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ClearHistoryRequest()..mergeFromBuffer(data, registry);
  factory ClearHistoryRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ClearHistoryRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ClearHistoryRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: ClearHistoryRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..aInt64(2, _omitFieldNames ? '' : 'throughSeq')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClearHistoryRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClearHistoryRequest copyWith(void Function(ClearHistoryRequest) updates) =>
      super.copyWith((message) => updates(message as ClearHistoryRequest)) as ClearHistoryRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ClearHistoryRequest() / ClearHistoryRequest.new instead')
  static ClearHistoryRequest create() => ClearHistoryRequest._();
  static $pb.GeneratedMessage $_createMessage() => ClearHistoryRequest._();
  @$core.override
  ClearHistoryRequest createEmptyInstance() => ClearHistoryRequest._();
  @$core.pragma('dart2js:noInline')
  static ClearHistoryRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ClearHistoryRequest>(ClearHistoryRequest.$_createMessage);
  static ClearHistoryRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);

  /// The last sequence number to clear, at most the conversation's max_seq.
  @$pb.TagNumber(2)
  $fixnum.Int64 get throughSeq => $_getI64(1);
  @$pb.TagNumber(2)
  set throughSeq($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasThroughSeq() => $_has(1);
  @$pb.TagNumber(2)
  void clearThroughSeq() => $_clearField(2);
}

class ClearHistoryResponse extends $pb.GeneratedMessage {
  factory ClearHistoryResponse({
    $fixnum.Int64? clearedThrough,
    $fixnum.Int64? readSeq,
    $fixnum.Int64? unreadCount,
  }) {
    final result = ClearHistoryResponse._();
    if (clearedThrough != null) result.clearedThrough = clearedThrough;
    if (readSeq != null) result.readSeq = readSeq;
    if (unreadCount != null) result.unreadCount = unreadCount;
    return result;
  }

  ClearHistoryResponse._();

  factory ClearHistoryResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ClearHistoryResponse()..mergeFromBuffer(data, registry);
  factory ClearHistoryResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ClearHistoryResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ClearHistoryResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: ClearHistoryResponse.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'clearedThrough')
    ..aInt64(2, _omitFieldNames ? '' : 'readSeq')
    ..aInt64(3, _omitFieldNames ? '' : 'unreadCount')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClearHistoryResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClearHistoryResponse copyWith(void Function(ClearHistoryResponse) updates) =>
      super.copyWith((message) => updates(message as ClearHistoryResponse)) as ClearHistoryResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ClearHistoryResponse() / ClearHistoryResponse.new instead')
  static ClearHistoryResponse create() => ClearHistoryResponse._();
  static $pb.GeneratedMessage $_createMessage() => ClearHistoryResponse._();
  @$core.override
  ClearHistoryResponse createEmptyInstance() => ClearHistoryResponse._();
  @$core.pragma('dart2js:noInline')
  static ClearHistoryResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ClearHistoryResponse>(ClearHistoryResponse.$_createMessage);
  static ClearHistoryResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get clearedThrough => $_getI64(0);
  @$pb.TagNumber(1)
  set clearedThrough($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasClearedThrough() => $_has(0);
  @$pb.TagNumber(1)
  void clearClearedThrough() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get readSeq => $_getI64(1);
  @$pb.TagNumber(2)
  set readSeq($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasReadSeq() => $_has(1);
  @$pb.TagNumber(2)
  void clearReadSeq() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get unreadCount => $_getI64(2);
  @$pb.TagNumber(3)
  set unreadCount($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUnreadCount() => $_has(2);
  @$pb.TagNumber(3)
  void clearUnreadCount() => $_clearField(3);
}

class TypingRequest extends $pb.GeneratedMessage {
  factory TypingRequest({
    $fixnum.Int64? conversationId,
    $core.bool? typing,
  }) {
    final result = TypingRequest._();
    if (conversationId != null) result.conversationId = conversationId;
    if (typing != null) result.typing = typing;
    return result;
  }

  TypingRequest._();

  factory TypingRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TypingRequest()..mergeFromBuffer(data, registry);
  factory TypingRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TypingRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'TypingRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: TypingRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..aOB(2, _omitFieldNames ? '' : 'typing')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TypingRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TypingRequest copyWith(void Function(TypingRequest) updates) =>
      super.copyWith((message) => updates(message as TypingRequest)) as TypingRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TypingRequest() / TypingRequest.new instead')
  static TypingRequest create() => TypingRequest._();
  static $pb.GeneratedMessage $_createMessage() => TypingRequest._();
  @$core.override
  TypingRequest createEmptyInstance() => TypingRequest._();
  @$core.pragma('dart2js:noInline')
  static TypingRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TypingRequest>(TypingRequest.$_createMessage);
  static TypingRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);

  /// false when the user stopped typing without sending.
  @$pb.TagNumber(2)
  $core.bool get typing => $_getBF(1);
  @$pb.TagNumber(2)
  set typing($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTyping() => $_has(1);
  @$pb.TagNumber(2)
  void clearTyping() => $_clearField(2);
}

class TypingResponse extends $pb.GeneratedMessage {
  factory TypingResponse() => TypingResponse._();

  TypingResponse._();

  factory TypingResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TypingResponse()..mergeFromBuffer(data, registry);
  factory TypingResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TypingResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'TypingResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: TypingResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TypingResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TypingResponse copyWith(void Function(TypingResponse) updates) =>
      super.copyWith((message) => updates(message as TypingResponse)) as TypingResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TypingResponse() / TypingResponse.new instead')
  static TypingResponse create() => TypingResponse._();
  static $pb.GeneratedMessage $_createMessage() => TypingResponse._();
  @$core.override
  TypingResponse createEmptyInstance() => TypingResponse._();
  @$core.pragma('dart2js:noInline')
  static TypingResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TypingResponse>(TypingResponse.$_createMessage);
  static TypingResponse? _defaultInstance;
}

class SyncRequest extends $pb.GeneratedMessage {
  factory SyncRequest({
    $core.String? cursor,
    $core.int? limit,
  }) {
    final result = SyncRequest._();
    if (cursor != null) result.cursor = cursor;
    if (limit != null) result.limit = limit;
    return result;
  }

  SyncRequest._();

  factory SyncRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SyncRequest()..mergeFromBuffer(data, registry);
  factory SyncRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SyncRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SyncRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: SyncRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'cursor')
    ..aI(2, _omitFieldNames ? '' : 'limit')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SyncRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SyncRequest copyWith(void Function(SyncRequest) updates) =>
      super.copyWith((message) => updates(message as SyncRequest)) as SyncRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SyncRequest() / SyncRequest.new instead')
  static SyncRequest create() => SyncRequest._();
  static $pb.GeneratedMessage $_createMessage() => SyncRequest._();
  @$core.override
  SyncRequest createEmptyInstance() => SyncRequest._();
  @$core.pragma('dart2js:noInline')
  static SyncRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SyncRequest>(SyncRequest.$_createMessage);
  static SyncRequest? _defaultInstance;

  /// The cursor from the previous SyncResponse; empty starts from now.
  @$pb.TagNumber(1)
  $core.String get cursor => $_getSZ(0);
  @$pb.TagNumber(1)
  set cursor($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCursor() => $_has(0);
  @$pb.TagNumber(1)
  void clearCursor() => $_clearField(1);

  /// Entries of each list per call, at most 500; 0 means 200.
  @$pb.TagNumber(2)
  $core.int get limit => $_getIZ(1);
  @$pb.TagNumber(2)
  set limit($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLimit() => $_has(1);
  @$pb.TagNumber(2)
  void clearLimit() => $_clearField(2);
}

class SyncResponse extends $pb.GeneratedMessage {
  factory SyncResponse({
    $core.Iterable<$0.Change>? changes,
    $core.Iterable<$0.ConversationActivity>? conversations,
    $core.String? cursor,
    $core.bool? hasMore,
  }) {
    final result = SyncResponse._();
    if (changes != null) result.changes.addAll(changes);
    if (conversations != null) result.conversations.addAll(conversations);
    if (cursor != null) result.cursor = cursor;
    if (hasMore != null) result.hasMore = hasMore;
    return result;
  }

  SyncResponse._();

  factory SyncResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SyncResponse()..mergeFromBuffer(data, registry);
  factory SyncResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SyncResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SyncResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: SyncResponse.$_createMessage)
    ..pPM<$0.Change>(1, _omitFieldNames ? '' : 'changes', subBuilder: $0.Change.$_createMessage)
    ..pPM<$0.ConversationActivity>(2, _omitFieldNames ? '' : 'conversations',
        subBuilder: $0.ConversationActivity.$_createMessage)
    ..aOS(3, _omitFieldNames ? '' : 'cursor')
    ..aOB(4, _omitFieldNames ? '' : 'hasMore')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SyncResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SyncResponse copyWith(void Function(SyncResponse) updates) =>
      super.copyWith((message) => updates(message as SyncResponse)) as SyncResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SyncResponse() / SyncResponse.new instead')
  static SyncResponse create() => SyncResponse._();
  static $pb.GeneratedMessage $_createMessage() => SyncResponse._();
  @$core.override
  SyncResponse createEmptyInstance() => SyncResponse._();
  @$core.pragma('dart2js:noInline')
  static SyncResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SyncResponse>(SyncResponse.$_createMessage);
  static SyncResponse? _defaultInstance;

  /// The user's changes since the cursor, in order.
  @$pb.TagNumber(1)
  $pb.PbList<$0.Change> get changes => $_getList(0);

  /// The user's conversations with activity since the cursor: pull each from
  /// the client's last seq up to max_seq.
  @$pb.TagNumber(2)
  $pb.PbList<$0.ConversationActivity> get conversations => $_getList(1);

  /// Pass it to the next Sync.
  @$pb.TagNumber(3)
  $core.String get cursor => $_getSZ(2);
  @$pb.TagNumber(3)
  set cursor($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCursor() => $_has(2);
  @$pb.TagNumber(3)
  void clearCursor() => $_clearField(3);

  /// Call Sync again at once with the new cursor.
  @$pb.TagNumber(4)
  $core.bool get hasMore => $_getBF(3);
  @$pb.TagNumber(4)
  set hasMore($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasHasMore() => $_has(3);
  @$pb.TagNumber(4)
  void clearHasMore() => $_clearField(4);
}

class RecallMessageRequest extends $pb.GeneratedMessage {
  factory RecallMessageRequest({
    $fixnum.Int64? conversationId,
    $fixnum.Int64? seq,
  }) {
    final result = RecallMessageRequest._();
    if (conversationId != null) result.conversationId = conversationId;
    if (seq != null) result.seq = seq;
    return result;
  }

  RecallMessageRequest._();

  factory RecallMessageRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RecallMessageRequest()..mergeFromBuffer(data, registry);
  factory RecallMessageRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RecallMessageRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RecallMessageRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: RecallMessageRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..aInt64(2, _omitFieldNames ? '' : 'seq')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RecallMessageRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RecallMessageRequest copyWith(void Function(RecallMessageRequest) updates) =>
      super.copyWith((message) => updates(message as RecallMessageRequest)) as RecallMessageRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RecallMessageRequest() / RecallMessageRequest.new instead')
  static RecallMessageRequest create() => RecallMessageRequest._();
  static $pb.GeneratedMessage $_createMessage() => RecallMessageRequest._();
  @$core.override
  RecallMessageRequest createEmptyInstance() => RecallMessageRequest._();
  @$core.pragma('dart2js:noInline')
  static RecallMessageRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RecallMessageRequest>(RecallMessageRequest.$_createMessage);
  static RecallMessageRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get seq => $_getI64(1);
  @$pb.TagNumber(2)
  set seq($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSeq() => $_has(1);
  @$pb.TagNumber(2)
  void clearSeq() => $_clearField(2);
}

class RecallMessageResponse extends $pb.GeneratedMessage {
  factory RecallMessageResponse({
    $0.Message? event,
  }) {
    final result = RecallMessageResponse._();
    if (event != null) result.event = event;
    return result;
  }

  RecallMessageResponse._();

  factory RecallMessageResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RecallMessageResponse()..mergeFromBuffer(data, registry);
  factory RecallMessageResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RecallMessageResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RecallMessageResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: RecallMessageResponse.$_createMessage)
    ..aOM<$0.Message>(1, _omitFieldNames ? '' : 'event', subBuilder: $0.Message.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RecallMessageResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RecallMessageResponse copyWith(void Function(RecallMessageResponse) updates) =>
      super.copyWith((message) => updates(message as RecallMessageResponse))
          as RecallMessageResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RecallMessageResponse() / RecallMessageResponse.new instead')
  static RecallMessageResponse create() => RecallMessageResponse._();
  static $pb.GeneratedMessage $_createMessage() => RecallMessageResponse._();
  @$core.override
  RecallMessageResponse createEmptyInstance() => RecallMessageResponse._();
  @$core.pragma('dart2js:noInline')
  static RecallMessageResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RecallMessageResponse>(
          RecallMessageResponse.$_createMessage);
  static RecallMessageResponse? _defaultInstance;

  /// The RECALL event.
  @$pb.TagNumber(1)
  $0.Message get event => $_getN(0);
  @$pb.TagNumber(1)
  set event($0.Message value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasEvent() => $_has(0);
  @$pb.TagNumber(1)
  void clearEvent() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Message ensureEvent() => $_ensure(0);
}

class EditMessageRequest extends $pb.GeneratedMessage {
  factory EditMessageRequest({
    $fixnum.Int64? conversationId,
    $fixnum.Int64? seq,
    $core.String? text,
    $core.Iterable<$core.String>? mentions,
    $core.bool? mentionAll,
  }) {
    final result = EditMessageRequest._();
    if (conversationId != null) result.conversationId = conversationId;
    if (seq != null) result.seq = seq;
    if (text != null) result.text = text;
    if (mentions != null) result.mentions.addAll(mentions);
    if (mentionAll != null) result.mentionAll = mentionAll;
    return result;
  }

  EditMessageRequest._();

  factory EditMessageRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EditMessageRequest()..mergeFromBuffer(data, registry);
  factory EditMessageRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EditMessageRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'EditMessageRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: EditMessageRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..aInt64(2, _omitFieldNames ? '' : 'seq')
    ..aOS(3, _omitFieldNames ? '' : 'text')
    ..pPS(4, _omitFieldNames ? '' : 'mentions')
    ..aOB(5, _omitFieldNames ? '' : 'mentionAll')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EditMessageRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EditMessageRequest copyWith(void Function(EditMessageRequest) updates) =>
      super.copyWith((message) => updates(message as EditMessageRequest)) as EditMessageRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use EditMessageRequest() / EditMessageRequest.new instead')
  static EditMessageRequest create() => EditMessageRequest._();
  static $pb.GeneratedMessage $_createMessage() => EditMessageRequest._();
  @$core.override
  EditMessageRequest createEmptyInstance() => EditMessageRequest._();
  @$core.pragma('dart2js:noInline')
  static EditMessageRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<EditMessageRequest>(EditMessageRequest.$_createMessage);
  static EditMessageRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get seq => $_getI64(1);
  @$pb.TagNumber(2)
  set seq($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSeq() => $_has(1);
  @$pb.TagNumber(2)
  void clearSeq() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get text => $_getSZ(2);
  @$pb.TagNumber(3)
  set text($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasText() => $_has(2);
  @$pb.TagNumber(3)
  void clearText() => $_clearField(3);

  /// The message's mentions after the edit, as in SendMessageRequest. They
  /// replace its mentions: an edit without them leaves the message
  /// mentioning no one.
  @$pb.TagNumber(4)
  $pb.PbList<$core.String> get mentions => $_getList(3);

  @$pb.TagNumber(5)
  $core.bool get mentionAll => $_getBF(4);
  @$pb.TagNumber(5)
  set mentionAll($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasMentionAll() => $_has(4);
  @$pb.TagNumber(5)
  void clearMentionAll() => $_clearField(5);
}

class EditMessageResponse extends $pb.GeneratedMessage {
  factory EditMessageResponse({
    $0.Message? event,
  }) {
    final result = EditMessageResponse._();
    if (event != null) result.event = event;
    return result;
  }

  EditMessageResponse._();

  factory EditMessageResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EditMessageResponse()..mergeFromBuffer(data, registry);
  factory EditMessageResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EditMessageResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'EditMessageResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: EditMessageResponse.$_createMessage)
    ..aOM<$0.Message>(1, _omitFieldNames ? '' : 'event', subBuilder: $0.Message.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EditMessageResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EditMessageResponse copyWith(void Function(EditMessageResponse) updates) =>
      super.copyWith((message) => updates(message as EditMessageResponse)) as EditMessageResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use EditMessageResponse() / EditMessageResponse.new instead')
  static EditMessageResponse create() => EditMessageResponse._();
  static $pb.GeneratedMessage $_createMessage() => EditMessageResponse._();
  @$core.override
  EditMessageResponse createEmptyInstance() => EditMessageResponse._();
  @$core.pragma('dart2js:noInline')
  static EditMessageResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<EditMessageResponse>(EditMessageResponse.$_createMessage);
  static EditMessageResponse? _defaultInstance;

  /// The EDIT event.
  @$pb.TagNumber(1)
  $0.Message get event => $_getN(0);
  @$pb.TagNumber(1)
  set event($0.Message value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasEvent() => $_has(0);
  @$pb.TagNumber(1)
  void clearEvent() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Message ensureEvent() => $_ensure(0);
}

class AddReactionRequest extends $pb.GeneratedMessage {
  factory AddReactionRequest({
    $fixnum.Int64? conversationId,
    $fixnum.Int64? seq,
    $core.String? emoji,
  }) {
    final result = AddReactionRequest._();
    if (conversationId != null) result.conversationId = conversationId;
    if (seq != null) result.seq = seq;
    if (emoji != null) result.emoji = emoji;
    return result;
  }

  AddReactionRequest._();

  factory AddReactionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AddReactionRequest()..mergeFromBuffer(data, registry);
  factory AddReactionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AddReactionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'AddReactionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: AddReactionRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..aInt64(2, _omitFieldNames ? '' : 'seq')
    ..aOS(3, _omitFieldNames ? '' : 'emoji')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddReactionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddReactionRequest copyWith(void Function(AddReactionRequest) updates) =>
      super.copyWith((message) => updates(message as AddReactionRequest)) as AddReactionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AddReactionRequest() / AddReactionRequest.new instead')
  static AddReactionRequest create() => AddReactionRequest._();
  static $pb.GeneratedMessage $_createMessage() => AddReactionRequest._();
  @$core.override
  AddReactionRequest createEmptyInstance() => AddReactionRequest._();
  @$core.pragma('dart2js:noInline')
  static AddReactionRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AddReactionRequest>(AddReactionRequest.$_createMessage);
  static AddReactionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);

  /// The message, which the caller can read and nobody recalled.
  @$pb.TagNumber(2)
  $fixnum.Int64 get seq => $_getI64(1);
  @$pb.TagNumber(2)
  set seq($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSeq() => $_has(1);
  @$pb.TagNumber(2)
  void clearSeq() => $_clearField(2);

  /// One emoji, with or without its variation selectors.
  @$pb.TagNumber(3)
  $core.String get emoji => $_getSZ(2);
  @$pb.TagNumber(3)
  set emoji($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEmoji() => $_has(2);
  @$pb.TagNumber(3)
  void clearEmoji() => $_clearField(3);
}

class AddReactionResponse extends $pb.GeneratedMessage {
  factory AddReactionResponse({
    $0.Message? event,
    $core.Iterable<$0.ReactionCount>? reactions,
  }) {
    final result = AddReactionResponse._();
    if (event != null) result.event = event;
    if (reactions != null) result.reactions.addAll(reactions);
    return result;
  }

  AddReactionResponse._();

  factory AddReactionResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AddReactionResponse()..mergeFromBuffer(data, registry);
  factory AddReactionResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AddReactionResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'AddReactionResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: AddReactionResponse.$_createMessage)
    ..aOM<$0.Message>(1, _omitFieldNames ? '' : 'event', subBuilder: $0.Message.$_createMessage)
    ..pPM<$0.ReactionCount>(2, _omitFieldNames ? '' : 'reactions',
        subBuilder: $0.ReactionCount.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddReactionResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddReactionResponse copyWith(void Function(AddReactionResponse) updates) =>
      super.copyWith((message) => updates(message as AddReactionResponse)) as AddReactionResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AddReactionResponse() / AddReactionResponse.new instead')
  static AddReactionResponse create() => AddReactionResponse._();
  static $pb.GeneratedMessage $_createMessage() => AddReactionResponse._();
  @$core.override
  AddReactionResponse createEmptyInstance() => AddReactionResponse._();
  @$core.pragma('dart2js:noInline')
  static AddReactionResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AddReactionResponse>(AddReactionResponse.$_createMessage);
  static AddReactionResponse? _defaultInstance;

  /// The REACTION event; absent when the caller's emoji was there already.
  @$pb.TagNumber(1)
  $0.Message get event => $_getN(0);
  @$pb.TagNumber(1)
  set event($0.Message value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasEvent() => $_has(0);
  @$pb.TagNumber(1)
  void clearEvent() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Message ensureEvent() => $_ensure(0);

  /// The message's reactions now.
  @$pb.TagNumber(2)
  $pb.PbList<$0.ReactionCount> get reactions => $_getList(1);
}

class RemoveReactionRequest extends $pb.GeneratedMessage {
  factory RemoveReactionRequest({
    $fixnum.Int64? conversationId,
    $fixnum.Int64? seq,
    $core.String? emoji,
  }) {
    final result = RemoveReactionRequest._();
    if (conversationId != null) result.conversationId = conversationId;
    if (seq != null) result.seq = seq;
    if (emoji != null) result.emoji = emoji;
    return result;
  }

  RemoveReactionRequest._();

  factory RemoveReactionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveReactionRequest()..mergeFromBuffer(data, registry);
  factory RemoveReactionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveReactionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RemoveReactionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: RemoveReactionRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..aInt64(2, _omitFieldNames ? '' : 'seq')
    ..aOS(3, _omitFieldNames ? '' : 'emoji')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveReactionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveReactionRequest copyWith(void Function(RemoveReactionRequest) updates) =>
      super.copyWith((message) => updates(message as RemoveReactionRequest))
          as RemoveReactionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RemoveReactionRequest() / RemoveReactionRequest.new instead')
  static RemoveReactionRequest create() => RemoveReactionRequest._();
  static $pb.GeneratedMessage $_createMessage() => RemoveReactionRequest._();
  @$core.override
  RemoveReactionRequest createEmptyInstance() => RemoveReactionRequest._();
  @$core.pragma('dart2js:noInline')
  static RemoveReactionRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RemoveReactionRequest>(
          RemoveReactionRequest.$_createMessage);
  static RemoveReactionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get seq => $_getI64(1);
  @$pb.TagNumber(2)
  set seq($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSeq() => $_has(1);
  @$pb.TagNumber(2)
  void clearSeq() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get emoji => $_getSZ(2);
  @$pb.TagNumber(3)
  set emoji($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEmoji() => $_has(2);
  @$pb.TagNumber(3)
  void clearEmoji() => $_clearField(3);
}

class RemoveReactionResponse extends $pb.GeneratedMessage {
  factory RemoveReactionResponse({
    $0.Message? event,
    $core.Iterable<$0.ReactionCount>? reactions,
  }) {
    final result = RemoveReactionResponse._();
    if (event != null) result.event = event;
    if (reactions != null) result.reactions.addAll(reactions);
    return result;
  }

  RemoveReactionResponse._();

  factory RemoveReactionResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveReactionResponse()..mergeFromBuffer(data, registry);
  factory RemoveReactionResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveReactionResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RemoveReactionResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: RemoveReactionResponse.$_createMessage)
    ..aOM<$0.Message>(1, _omitFieldNames ? '' : 'event', subBuilder: $0.Message.$_createMessage)
    ..pPM<$0.ReactionCount>(2, _omitFieldNames ? '' : 'reactions',
        subBuilder: $0.ReactionCount.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveReactionResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveReactionResponse copyWith(void Function(RemoveReactionResponse) updates) =>
      super.copyWith((message) => updates(message as RemoveReactionResponse))
          as RemoveReactionResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RemoveReactionResponse() / RemoveReactionResponse.new instead')
  static RemoveReactionResponse create() => RemoveReactionResponse._();
  static $pb.GeneratedMessage $_createMessage() => RemoveReactionResponse._();
  @$core.override
  RemoveReactionResponse createEmptyInstance() => RemoveReactionResponse._();
  @$core.pragma('dart2js:noInline')
  static RemoveReactionResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RemoveReactionResponse>(
          RemoveReactionResponse.$_createMessage);
  static RemoveReactionResponse? _defaultInstance;

  /// The REACTION event; absent when the caller's emoji was not there.
  @$pb.TagNumber(1)
  $0.Message get event => $_getN(0);
  @$pb.TagNumber(1)
  set event($0.Message value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasEvent() => $_has(0);
  @$pb.TagNumber(1)
  void clearEvent() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Message ensureEvent() => $_ensure(0);

  /// The message's reactions now.
  @$pb.TagNumber(2)
  $pb.PbList<$0.ReactionCount> get reactions => $_getList(1);
}

class ListReactionsRequest extends $pb.GeneratedMessage {
  factory ListReactionsRequest({
    $fixnum.Int64? conversationId,
    $fixnum.Int64? seq,
    $core.String? emoji,
    $core.int? pageSize,
    $core.String? pageToken,
  }) {
    final result = ListReactionsRequest._();
    if (conversationId != null) result.conversationId = conversationId;
    if (seq != null) result.seq = seq;
    if (emoji != null) result.emoji = emoji;
    if (pageSize != null) result.pageSize = pageSize;
    if (pageToken != null) result.pageToken = pageToken;
    return result;
  }

  ListReactionsRequest._();

  factory ListReactionsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListReactionsRequest()..mergeFromBuffer(data, registry);
  factory ListReactionsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListReactionsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListReactionsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: ListReactionsRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..aInt64(2, _omitFieldNames ? '' : 'seq')
    ..aOS(3, _omitFieldNames ? '' : 'emoji')
    ..aI(4, _omitFieldNames ? '' : 'pageSize')
    ..aOS(5, _omitFieldNames ? '' : 'pageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListReactionsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListReactionsRequest copyWith(void Function(ListReactionsRequest) updates) =>
      super.copyWith((message) => updates(message as ListReactionsRequest)) as ListReactionsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListReactionsRequest() / ListReactionsRequest.new instead')
  static ListReactionsRequest create() => ListReactionsRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListReactionsRequest._();
  @$core.override
  ListReactionsRequest createEmptyInstance() => ListReactionsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListReactionsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListReactionsRequest>(ListReactionsRequest.$_createMessage);
  static ListReactionsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get seq => $_getI64(1);
  @$pb.TagNumber(2)
  set seq($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSeq() => $_has(1);
  @$pb.TagNumber(2)
  void clearSeq() => $_clearField(2);

  /// List this emoji alone; empty lists all of them.
  @$pb.TagNumber(3)
  $core.String get emoji => $_getSZ(2);
  @$pb.TagNumber(3)
  set emoji($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEmoji() => $_has(2);
  @$pb.TagNumber(3)
  void clearEmoji() => $_clearField(3);

  /// At most 200; 0 means 50.
  @$pb.TagNumber(4)
  $core.int get pageSize => $_getIZ(3);
  @$pb.TagNumber(4)
  set pageSize($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPageSize() => $_has(3);
  @$pb.TagNumber(4)
  void clearPageSize() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get pageToken => $_getSZ(4);
  @$pb.TagNumber(5)
  set pageToken($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasPageToken() => $_has(4);
  @$pb.TagNumber(5)
  void clearPageToken() => $_clearField(5);
}

class ListReactionsResponse extends $pb.GeneratedMessage {
  factory ListReactionsResponse({
    $core.Iterable<$0.Reaction>? reactions,
    $core.String? nextPageToken,
  }) {
    final result = ListReactionsResponse._();
    if (reactions != null) result.reactions.addAll(reactions);
    if (nextPageToken != null) result.nextPageToken = nextPageToken;
    return result;
  }

  ListReactionsResponse._();

  factory ListReactionsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListReactionsResponse()..mergeFromBuffer(data, registry);
  factory ListReactionsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListReactionsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListReactionsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: ListReactionsResponse.$_createMessage)
    ..pPM<$0.Reaction>(1, _omitFieldNames ? '' : 'reactions',
        subBuilder: $0.Reaction.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'nextPageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListReactionsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListReactionsResponse copyWith(void Function(ListReactionsResponse) updates) =>
      super.copyWith((message) => updates(message as ListReactionsResponse))
          as ListReactionsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListReactionsResponse() / ListReactionsResponse.new instead')
  static ListReactionsResponse create() => ListReactionsResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListReactionsResponse._();
  @$core.override
  ListReactionsResponse createEmptyInstance() => ListReactionsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListReactionsResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListReactionsResponse>(
          ListReactionsResponse.$_createMessage);
  static ListReactionsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$0.Reaction> get reactions => $_getList(0);

  @$pb.TagNumber(2)
  $core.String get nextPageToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set nextPageToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNextPageToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearNextPageToken() => $_clearField(2);
}

class CreateDirectConversationRequest extends $pb.GeneratedMessage {
  factory CreateDirectConversationRequest({
    $core.String? peerId,
  }) {
    final result = CreateDirectConversationRequest._();
    if (peerId != null) result.peerId = peerId;
    return result;
  }

  CreateDirectConversationRequest._();

  factory CreateDirectConversationRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateDirectConversationRequest()..mergeFromBuffer(data, registry);
  factory CreateDirectConversationRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateDirectConversationRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateDirectConversationRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: CreateDirectConversationRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'peerId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateDirectConversationRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateDirectConversationRequest copyWith(
          void Function(CreateDirectConversationRequest) updates) =>
      super.copyWith((message) => updates(message as CreateDirectConversationRequest))
          as CreateDirectConversationRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateDirectConversationRequest() / CreateDirectConversationRequest.new instead')
  static CreateDirectConversationRequest create() => CreateDirectConversationRequest._();
  static $pb.GeneratedMessage $_createMessage() => CreateDirectConversationRequest._();
  @$core.override
  CreateDirectConversationRequest createEmptyInstance() => CreateDirectConversationRequest._();
  @$core.pragma('dart2js:noInline')
  static CreateDirectConversationRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CreateDirectConversationRequest>(
          CreateDirectConversationRequest.$_createMessage);
  static CreateDirectConversationRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get peerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set peerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPeerId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPeerId() => $_clearField(1);
}

class CreateGroupRequest extends $pb.GeneratedMessage {
  factory CreateGroupRequest({
    $core.String? name,
    $core.String? avatarKey,
    $core.Iterable<$core.String>? memberIds,
    $core.String? clientGroupId,
  }) {
    final result = CreateGroupRequest._();
    if (name != null) result.name = name;
    if (avatarKey != null) result.avatarKey = avatarKey;
    if (memberIds != null) result.memberIds.addAll(memberIds);
    if (clientGroupId != null) result.clientGroupId = clientGroupId;
    return result;
  }

  CreateGroupRequest._();

  factory CreateGroupRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateGroupRequest()..mergeFromBuffer(data, registry);
  factory CreateGroupRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateGroupRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'CreateGroupRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: CreateGroupRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOS(2, _omitFieldNames ? '' : 'avatarKey')
    ..pPS(3, _omitFieldNames ? '' : 'memberIds')
    ..aOS(4, _omitFieldNames ? '' : 'clientGroupId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateGroupRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateGroupRequest copyWith(void Function(CreateGroupRequest) updates) =>
      super.copyWith((message) => updates(message as CreateGroupRequest)) as CreateGroupRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CreateGroupRequest() / CreateGroupRequest.new instead')
  static CreateGroupRequest create() => CreateGroupRequest._();
  static $pb.GeneratedMessage $_createMessage() => CreateGroupRequest._();
  @$core.override
  CreateGroupRequest createEmptyInstance() => CreateGroupRequest._();
  @$core.pragma('dart2js:noInline')
  static CreateGroupRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateGroupRequest>(CreateGroupRequest.$_createMessage);
  static CreateGroupRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get avatarKey => $_getSZ(1);
  @$pb.TagNumber(2)
  set avatarKey($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAvatarKey() => $_has(1);
  @$pb.TagNumber(2)
  void clearAvatarKey() => $_clearField(2);

  /// The other members; the caller is the owner.
  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get memberIds => $_getList(2);

  /// The caller's ID of the group, such as a UUID, at most 64 characters,
  /// which makes creating it idempotent: while the group exists, creating
  /// with the same ID returns it as it is now, whatever the other fields
  /// say. If the caller left it, that fails with LARK_NOT_MEMBER, and once
  /// it is disbanded with LARK_GROUP_DISBANDED, for
  /// groups.client_id_retention. Empty makes a new group each time.
  @$pb.TagNumber(4)
  $core.String get clientGroupId => $_getSZ(3);
  @$pb.TagNumber(4)
  set clientGroupId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasClientGroupId() => $_has(3);
  @$pb.TagNumber(4)
  void clearClientGroupId() => $_clearField(4);
}

class GetConversationRequest extends $pb.GeneratedMessage {
  factory GetConversationRequest({
    $fixnum.Int64? conversationId,
    $core.bool? includeSummary,
  }) {
    final result = GetConversationRequest._();
    if (conversationId != null) result.conversationId = conversationId;
    if (includeSummary != null) result.includeSummary = includeSummary;
    return result;
  }

  GetConversationRequest._();

  factory GetConversationRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetConversationRequest()..mergeFromBuffer(data, registry);
  factory GetConversationRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetConversationRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetConversationRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: GetConversationRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..aOB(2, _omitFieldNames ? '' : 'includeSummary')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetConversationRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetConversationRequest copyWith(void Function(GetConversationRequest) updates) =>
      super.copyWith((message) => updates(message as GetConversationRequest))
          as GetConversationRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetConversationRequest() / GetConversationRequest.new instead')
  static GetConversationRequest create() => GetConversationRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetConversationRequest._();
  @$core.override
  GetConversationRequest createEmptyInstance() => GetConversationRequest._();
  @$core.pragma('dart2js:noInline')
  static GetConversationRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GetConversationRequest>(
          GetConversationRequest.$_createMessage);
  static GetConversationRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);

  /// Add the conversation's summary.
  @$pb.TagNumber(2)
  $core.bool get includeSummary => $_getBF(1);
  @$pb.TagNumber(2)
  set includeSummary($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIncludeSummary() => $_has(1);
  @$pb.TagNumber(2)
  void clearIncludeSummary() => $_clearField(2);
}

class ListConversationsRequest extends $pb.GeneratedMessage {
  factory ListConversationsRequest({
    $core.int? pageSize,
    $core.String? pageToken,
    ConversationOrder? order,
    $core.bool? includeSummary,
    $core.String? attributeKey,
    $core.String? attributeValue,
  }) {
    final result = ListConversationsRequest._();
    if (pageSize != null) result.pageSize = pageSize;
    if (pageToken != null) result.pageToken = pageToken;
    if (order != null) result.order = order;
    if (includeSummary != null) result.includeSummary = includeSummary;
    if (attributeKey != null) result.attributeKey = attributeKey;
    if (attributeValue != null) result.attributeValue = attributeValue;
    return result;
  }

  ListConversationsRequest._();

  factory ListConversationsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListConversationsRequest()..mergeFromBuffer(data, registry);
  factory ListConversationsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListConversationsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListConversationsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: ListConversationsRequest.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'pageSize')
    ..aOS(2, _omitFieldNames ? '' : 'pageToken')
    ..aE<ConversationOrder>(3, _omitFieldNames ? '' : 'order', enumValues: ConversationOrder.values)
    ..aOB(4, _omitFieldNames ? '' : 'includeSummary')
    ..aOS(5, _omitFieldNames ? '' : 'attributeKey')
    ..aOS(6, _omitFieldNames ? '' : 'attributeValue')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListConversationsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListConversationsRequest copyWith(void Function(ListConversationsRequest) updates) =>
      super.copyWith((message) => updates(message as ListConversationsRequest))
          as ListConversationsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListConversationsRequest() / ListConversationsRequest.new instead')
  static ListConversationsRequest create() => ListConversationsRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListConversationsRequest._();
  @$core.override
  ListConversationsRequest createEmptyInstance() => ListConversationsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListConversationsRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListConversationsRequest>(
          ListConversationsRequest.$_createMessage);
  static ListConversationsRequest? _defaultInstance;

  /// At most 200; 0 means 50.
  @$pb.TagNumber(1)
  $core.int get pageSize => $_getIZ(0);
  @$pb.TagNumber(1)
  set pageSize($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPageSize() => $_has(0);
  @$pb.TagNumber(1)
  void clearPageSize() => $_clearField(1);

  /// From the previous page, of the same order.
  @$pb.TagNumber(2)
  $core.String get pageToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set pageToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPageToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearPageToken() => $_clearField(2);

  @$pb.TagNumber(3)
  ConversationOrder get order => $_getN(2);
  @$pb.TagNumber(3)
  set order(ConversationOrder value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasOrder() => $_has(2);
  @$pb.TagNumber(3)
  void clearOrder() => $_clearField(3);

  /// Add each conversation's summary, read for the page at once.
  @$pb.TagNumber(4)
  $core.bool get includeSummary => $_getBF(3);
  @$pb.TagNumber(4)
  set includeSummary($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasIncludeSummary() => $_has(3);
  @$pb.TagNumber(4)
  void clearIncludeSummary() => $_clearField(4);

  /// List only the conversations with this attribute, set with
  /// attribute_value: such as attribute_key "agent" and attribute_value
  /// "helper". Page tokens hold no filter: pass the same one on each page.
  @$pb.TagNumber(5)
  $core.String get attributeKey => $_getSZ(4);
  @$pb.TagNumber(5)
  set attributeKey($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAttributeKey() => $_has(4);
  @$pb.TagNumber(5)
  void clearAttributeKey() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get attributeValue => $_getSZ(5);
  @$pb.TagNumber(6)
  set attributeValue($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasAttributeValue() => $_has(5);
  @$pb.TagNumber(6)
  void clearAttributeValue() => $_clearField(6);
}

class ListConversationsResponse extends $pb.GeneratedMessage {
  factory ListConversationsResponse({
    $core.Iterable<$0.Conversation>? conversations,
    $core.String? nextPageToken,
  }) {
    final result = ListConversationsResponse._();
    if (conversations != null) result.conversations.addAll(conversations);
    if (nextPageToken != null) result.nextPageToken = nextPageToken;
    return result;
  }

  ListConversationsResponse._();

  factory ListConversationsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListConversationsResponse()..mergeFromBuffer(data, registry);
  factory ListConversationsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListConversationsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListConversationsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: ListConversationsResponse.$_createMessage)
    ..pPM<$0.Conversation>(1, _omitFieldNames ? '' : 'conversations',
        subBuilder: $0.Conversation.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'nextPageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListConversationsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListConversationsResponse copyWith(void Function(ListConversationsResponse) updates) =>
      super.copyWith((message) => updates(message as ListConversationsResponse))
          as ListConversationsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListConversationsResponse() / ListConversationsResponse.new instead')
  static ListConversationsResponse create() => ListConversationsResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListConversationsResponse._();
  @$core.override
  ListConversationsResponse createEmptyInstance() => ListConversationsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListConversationsResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListConversationsResponse>(
          ListConversationsResponse.$_createMessage);
  static ListConversationsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$0.Conversation> get conversations => $_getList(0);

  @$pb.TagNumber(2)
  $core.String get nextPageToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set nextPageToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNextPageToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearNextPageToken() => $_clearField(2);
}

class UpdateGroupRequest extends $pb.GeneratedMessage {
  factory UpdateGroupRequest({
    $fixnum.Int64? conversationId,
    $core.String? name,
    $core.String? avatarKey,
  }) {
    final result = UpdateGroupRequest._();
    if (conversationId != null) result.conversationId = conversationId;
    if (name != null) result.name = name;
    if (avatarKey != null) result.avatarKey = avatarKey;
    return result;
  }

  UpdateGroupRequest._();

  factory UpdateGroupRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateGroupRequest()..mergeFromBuffer(data, registry);
  factory UpdateGroupRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateGroupRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'UpdateGroupRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: UpdateGroupRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'avatarKey')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateGroupRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateGroupRequest copyWith(void Function(UpdateGroupRequest) updates) =>
      super.copyWith((message) => updates(message as UpdateGroupRequest)) as UpdateGroupRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UpdateGroupRequest() / UpdateGroupRequest.new instead')
  static UpdateGroupRequest create() => UpdateGroupRequest._();
  static $pb.GeneratedMessage $_createMessage() => UpdateGroupRequest._();
  @$core.override
  UpdateGroupRequest createEmptyInstance() => UpdateGroupRequest._();
  @$core.pragma('dart2js:noInline')
  static UpdateGroupRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateGroupRequest>(UpdateGroupRequest.$_createMessage);
  static UpdateGroupRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);

  /// Unset leaves it as it is.
  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get avatarKey => $_getSZ(2);
  @$pb.TagNumber(3)
  set avatarKey($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAvatarKey() => $_has(2);
  @$pb.TagNumber(3)
  void clearAvatarKey() => $_clearField(3);
}

class DisbandGroupRequest extends $pb.GeneratedMessage {
  factory DisbandGroupRequest({
    $fixnum.Int64? conversationId,
  }) {
    final result = DisbandGroupRequest._();
    if (conversationId != null) result.conversationId = conversationId;
    return result;
  }

  DisbandGroupRequest._();

  factory DisbandGroupRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DisbandGroupRequest()..mergeFromBuffer(data, registry);
  factory DisbandGroupRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DisbandGroupRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'DisbandGroupRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: DisbandGroupRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DisbandGroupRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DisbandGroupRequest copyWith(void Function(DisbandGroupRequest) updates) =>
      super.copyWith((message) => updates(message as DisbandGroupRequest)) as DisbandGroupRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DisbandGroupRequest() / DisbandGroupRequest.new instead')
  static DisbandGroupRequest create() => DisbandGroupRequest._();
  static $pb.GeneratedMessage $_createMessage() => DisbandGroupRequest._();
  @$core.override
  DisbandGroupRequest createEmptyInstance() => DisbandGroupRequest._();
  @$core.pragma('dart2js:noInline')
  static DisbandGroupRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DisbandGroupRequest>(DisbandGroupRequest.$_createMessage);
  static DisbandGroupRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);
}

class DisbandGroupResponse extends $pb.GeneratedMessage {
  factory DisbandGroupResponse() => DisbandGroupResponse._();

  DisbandGroupResponse._();

  factory DisbandGroupResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DisbandGroupResponse()..mergeFromBuffer(data, registry);
  factory DisbandGroupResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DisbandGroupResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'DisbandGroupResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: DisbandGroupResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DisbandGroupResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DisbandGroupResponse copyWith(void Function(DisbandGroupResponse) updates) =>
      super.copyWith((message) => updates(message as DisbandGroupResponse)) as DisbandGroupResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DisbandGroupResponse() / DisbandGroupResponse.new instead')
  static DisbandGroupResponse create() => DisbandGroupResponse._();
  static $pb.GeneratedMessage $_createMessage() => DisbandGroupResponse._();
  @$core.override
  DisbandGroupResponse createEmptyInstance() => DisbandGroupResponse._();
  @$core.pragma('dart2js:noInline')
  static DisbandGroupResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DisbandGroupResponse>(DisbandGroupResponse.$_createMessage);
  static DisbandGroupResponse? _defaultInstance;
}

class HideConversationRequest extends $pb.GeneratedMessage {
  factory HideConversationRequest({
    $fixnum.Int64? conversationId,
  }) {
    final result = HideConversationRequest._();
    if (conversationId != null) result.conversationId = conversationId;
    return result;
  }

  HideConversationRequest._();

  factory HideConversationRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HideConversationRequest()..mergeFromBuffer(data, registry);
  factory HideConversationRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HideConversationRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HideConversationRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: HideConversationRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HideConversationRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HideConversationRequest copyWith(void Function(HideConversationRequest) updates) =>
      super.copyWith((message) => updates(message as HideConversationRequest))
          as HideConversationRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use HideConversationRequest() / HideConversationRequest.new instead')
  static HideConversationRequest create() => HideConversationRequest._();
  static $pb.GeneratedMessage $_createMessage() => HideConversationRequest._();
  @$core.override
  HideConversationRequest createEmptyInstance() => HideConversationRequest._();
  @$core.pragma('dart2js:noInline')
  static HideConversationRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<HideConversationRequest>(
          HideConversationRequest.$_createMessage);
  static HideConversationRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);
}

class HideConversationResponse extends $pb.GeneratedMessage {
  factory HideConversationResponse() => HideConversationResponse._();

  HideConversationResponse._();

  factory HideConversationResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HideConversationResponse()..mergeFromBuffer(data, registry);
  factory HideConversationResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HideConversationResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HideConversationResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: HideConversationResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HideConversationResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HideConversationResponse copyWith(void Function(HideConversationResponse) updates) =>
      super.copyWith((message) => updates(message as HideConversationResponse))
          as HideConversationResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use HideConversationResponse() / HideConversationResponse.new instead')
  static HideConversationResponse create() => HideConversationResponse._();
  static $pb.GeneratedMessage $_createMessage() => HideConversationResponse._();
  @$core.override
  HideConversationResponse createEmptyInstance() => HideConversationResponse._();
  @$core.pragma('dart2js:noInline')
  static HideConversationResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<HideConversationResponse>(
          HideConversationResponse.$_createMessage);
  static HideConversationResponse? _defaultInstance;
}

class UnhideConversationRequest extends $pb.GeneratedMessage {
  factory UnhideConversationRequest({
    $fixnum.Int64? conversationId,
  }) {
    final result = UnhideConversationRequest._();
    if (conversationId != null) result.conversationId = conversationId;
    return result;
  }

  UnhideConversationRequest._();

  factory UnhideConversationRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UnhideConversationRequest()..mergeFromBuffer(data, registry);
  factory UnhideConversationRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UnhideConversationRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UnhideConversationRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: UnhideConversationRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnhideConversationRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnhideConversationRequest copyWith(void Function(UnhideConversationRequest) updates) =>
      super.copyWith((message) => updates(message as UnhideConversationRequest))
          as UnhideConversationRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UnhideConversationRequest() / UnhideConversationRequest.new instead')
  static UnhideConversationRequest create() => UnhideConversationRequest._();
  static $pb.GeneratedMessage $_createMessage() => UnhideConversationRequest._();
  @$core.override
  UnhideConversationRequest createEmptyInstance() => UnhideConversationRequest._();
  @$core.pragma('dart2js:noInline')
  static UnhideConversationRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UnhideConversationRequest>(
          UnhideConversationRequest.$_createMessage);
  static UnhideConversationRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);
}

class UnhideConversationResponse extends $pb.GeneratedMessage {
  factory UnhideConversationResponse() => UnhideConversationResponse._();

  UnhideConversationResponse._();

  factory UnhideConversationResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UnhideConversationResponse()..mergeFromBuffer(data, registry);
  factory UnhideConversationResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UnhideConversationResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UnhideConversationResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: UnhideConversationResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnhideConversationResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnhideConversationResponse copyWith(void Function(UnhideConversationResponse) updates) =>
      super.copyWith((message) => updates(message as UnhideConversationResponse))
          as UnhideConversationResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UnhideConversationResponse() / UnhideConversationResponse.new instead')
  static UnhideConversationResponse create() => UnhideConversationResponse._();
  static $pb.GeneratedMessage $_createMessage() => UnhideConversationResponse._();
  @$core.override
  UnhideConversationResponse createEmptyInstance() => UnhideConversationResponse._();
  @$core.pragma('dart2js:noInline')
  static UnhideConversationResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UnhideConversationResponse>(
          UnhideConversationResponse.$_createMessage);
  static UnhideConversationResponse? _defaultInstance;
}

class SetMutedRequest extends $pb.GeneratedMessage {
  factory SetMutedRequest({
    $fixnum.Int64? conversationId,
    $core.bool? muted,
  }) {
    final result = SetMutedRequest._();
    if (conversationId != null) result.conversationId = conversationId;
    if (muted != null) result.muted = muted;
    return result;
  }

  SetMutedRequest._();

  factory SetMutedRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetMutedRequest()..mergeFromBuffer(data, registry);
  factory SetMutedRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetMutedRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SetMutedRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: SetMutedRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..aOB(2, _omitFieldNames ? '' : 'muted')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetMutedRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetMutedRequest copyWith(void Function(SetMutedRequest) updates) =>
      super.copyWith((message) => updates(message as SetMutedRequest)) as SetMutedRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SetMutedRequest() / SetMutedRequest.new instead')
  static SetMutedRequest create() => SetMutedRequest._();
  static $pb.GeneratedMessage $_createMessage() => SetMutedRequest._();
  @$core.override
  SetMutedRequest createEmptyInstance() => SetMutedRequest._();
  @$core.pragma('dart2js:noInline')
  static SetMutedRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetMutedRequest>(SetMutedRequest.$_createMessage);
  static SetMutedRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get muted => $_getBF(1);
  @$pb.TagNumber(2)
  set muted($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMuted() => $_has(1);
  @$pb.TagNumber(2)
  void clearMuted() => $_clearField(2);
}

class SetMutedResponse extends $pb.GeneratedMessage {
  factory SetMutedResponse() => SetMutedResponse._();

  SetMutedResponse._();

  factory SetMutedResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetMutedResponse()..mergeFromBuffer(data, registry);
  factory SetMutedResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetMutedResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SetMutedResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: SetMutedResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetMutedResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetMutedResponse copyWith(void Function(SetMutedResponse) updates) =>
      super.copyWith((message) => updates(message as SetMutedResponse)) as SetMutedResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SetMutedResponse() / SetMutedResponse.new instead')
  static SetMutedResponse create() => SetMutedResponse._();
  static $pb.GeneratedMessage $_createMessage() => SetMutedResponse._();
  @$core.override
  SetMutedResponse createEmptyInstance() => SetMutedResponse._();
  @$core.pragma('dart2js:noInline')
  static SetMutedResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetMutedResponse>(SetMutedResponse.$_createMessage);
  static SetMutedResponse? _defaultInstance;
}

class SetPinnedRequest extends $pb.GeneratedMessage {
  factory SetPinnedRequest({
    $fixnum.Int64? conversationId,
    $core.bool? pinned,
  }) {
    final result = SetPinnedRequest._();
    if (conversationId != null) result.conversationId = conversationId;
    if (pinned != null) result.pinned = pinned;
    return result;
  }

  SetPinnedRequest._();

  factory SetPinnedRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetPinnedRequest()..mergeFromBuffer(data, registry);
  factory SetPinnedRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetPinnedRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SetPinnedRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: SetPinnedRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..aOB(2, _omitFieldNames ? '' : 'pinned')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetPinnedRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetPinnedRequest copyWith(void Function(SetPinnedRequest) updates) =>
      super.copyWith((message) => updates(message as SetPinnedRequest)) as SetPinnedRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SetPinnedRequest() / SetPinnedRequest.new instead')
  static SetPinnedRequest create() => SetPinnedRequest._();
  static $pb.GeneratedMessage $_createMessage() => SetPinnedRequest._();
  @$core.override
  SetPinnedRequest createEmptyInstance() => SetPinnedRequest._();
  @$core.pragma('dart2js:noInline')
  static SetPinnedRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetPinnedRequest>(SetPinnedRequest.$_createMessage);
  static SetPinnedRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get pinned => $_getBF(1);
  @$pb.TagNumber(2)
  set pinned($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPinned() => $_has(1);
  @$pb.TagNumber(2)
  void clearPinned() => $_clearField(2);
}

class SetPinnedResponse extends $pb.GeneratedMessage {
  factory SetPinnedResponse({
    $1.Timestamp? pinTime,
  }) {
    final result = SetPinnedResponse._();
    if (pinTime != null) result.pinTime = pinTime;
    return result;
  }

  SetPinnedResponse._();

  factory SetPinnedResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetPinnedResponse()..mergeFromBuffer(data, registry);
  factory SetPinnedResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetPinnedResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SetPinnedResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: SetPinnedResponse.$_createMessage)
    ..aOM<$1.Timestamp>(1, _omitFieldNames ? '' : 'pinTime',
        subBuilder: $1.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetPinnedResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetPinnedResponse copyWith(void Function(SetPinnedResponse) updates) =>
      super.copyWith((message) => updates(message as SetPinnedResponse)) as SetPinnedResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SetPinnedResponse() / SetPinnedResponse.new instead')
  static SetPinnedResponse create() => SetPinnedResponse._();
  static $pb.GeneratedMessage $_createMessage() => SetPinnedResponse._();
  @$core.override
  SetPinnedResponse createEmptyInstance() => SetPinnedResponse._();
  @$core.pragma('dart2js:noInline')
  static SetPinnedResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetPinnedResponse>(SetPinnedResponse.$_createMessage);
  static SetPinnedResponse? _defaultInstance;

  /// Unset when not pinned.
  @$pb.TagNumber(1)
  $1.Timestamp get pinTime => $_getN(0);
  @$pb.TagNumber(1)
  set pinTime($1.Timestamp value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPinTime() => $_has(0);
  @$pb.TagNumber(1)
  void clearPinTime() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.Timestamp ensurePinTime() => $_ensure(0);
}

class ListMembersRequest extends $pb.GeneratedMessage {
  factory ListMembersRequest({
    $fixnum.Int64? conversationId,
    $core.int? pageSize,
    $core.String? pageToken,
  }) {
    final result = ListMembersRequest._();
    if (conversationId != null) result.conversationId = conversationId;
    if (pageSize != null) result.pageSize = pageSize;
    if (pageToken != null) result.pageToken = pageToken;
    return result;
  }

  ListMembersRequest._();

  factory ListMembersRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListMembersRequest()..mergeFromBuffer(data, registry);
  factory ListMembersRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListMembersRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListMembersRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: ListMembersRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..aI(2, _omitFieldNames ? '' : 'pageSize')
    ..aOS(3, _omitFieldNames ? '' : 'pageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListMembersRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListMembersRequest copyWith(void Function(ListMembersRequest) updates) =>
      super.copyWith((message) => updates(message as ListMembersRequest)) as ListMembersRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListMembersRequest() / ListMembersRequest.new instead')
  static ListMembersRequest create() => ListMembersRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListMembersRequest._();
  @$core.override
  ListMembersRequest createEmptyInstance() => ListMembersRequest._();
  @$core.pragma('dart2js:noInline')
  static ListMembersRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListMembersRequest>(ListMembersRequest.$_createMessage);
  static ListMembersRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);

  /// At most 500; 0 means 100.
  @$pb.TagNumber(2)
  $core.int get pageSize => $_getIZ(1);
  @$pb.TagNumber(2)
  set pageSize($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPageSize() => $_has(1);
  @$pb.TagNumber(2)
  void clearPageSize() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get pageToken => $_getSZ(2);
  @$pb.TagNumber(3)
  set pageToken($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPageToken() => $_has(2);
  @$pb.TagNumber(3)
  void clearPageToken() => $_clearField(3);
}

class ListMembersResponse extends $pb.GeneratedMessage {
  factory ListMembersResponse({
    $core.Iterable<$0.Member>? members,
    $core.String? nextPageToken,
  }) {
    final result = ListMembersResponse._();
    if (members != null) result.members.addAll(members);
    if (nextPageToken != null) result.nextPageToken = nextPageToken;
    return result;
  }

  ListMembersResponse._();

  factory ListMembersResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListMembersResponse()..mergeFromBuffer(data, registry);
  factory ListMembersResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListMembersResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListMembersResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: ListMembersResponse.$_createMessage)
    ..pPM<$0.Member>(1, _omitFieldNames ? '' : 'members', subBuilder: $0.Member.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'nextPageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListMembersResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListMembersResponse copyWith(void Function(ListMembersResponse) updates) =>
      super.copyWith((message) => updates(message as ListMembersResponse)) as ListMembersResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListMembersResponse() / ListMembersResponse.new instead')
  static ListMembersResponse create() => ListMembersResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListMembersResponse._();
  @$core.override
  ListMembersResponse createEmptyInstance() => ListMembersResponse._();
  @$core.pragma('dart2js:noInline')
  static ListMembersResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListMembersResponse>(ListMembersResponse.$_createMessage);
  static ListMembersResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$0.Member> get members => $_getList(0);

  @$pb.TagNumber(2)
  $core.String get nextPageToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set nextPageToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNextPageToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearNextPageToken() => $_clearField(2);
}

class AddMembersRequest extends $pb.GeneratedMessage {
  factory AddMembersRequest({
    $fixnum.Int64? conversationId,
    $core.Iterable<$core.String>? userIds,
  }) {
    final result = AddMembersRequest._();
    if (conversationId != null) result.conversationId = conversationId;
    if (userIds != null) result.userIds.addAll(userIds);
    return result;
  }

  AddMembersRequest._();

  factory AddMembersRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AddMembersRequest()..mergeFromBuffer(data, registry);
  factory AddMembersRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AddMembersRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'AddMembersRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: AddMembersRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..pPS(2, _omitFieldNames ? '' : 'userIds')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddMembersRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddMembersRequest copyWith(void Function(AddMembersRequest) updates) =>
      super.copyWith((message) => updates(message as AddMembersRequest)) as AddMembersRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AddMembersRequest() / AddMembersRequest.new instead')
  static AddMembersRequest create() => AddMembersRequest._();
  static $pb.GeneratedMessage $_createMessage() => AddMembersRequest._();
  @$core.override
  AddMembersRequest createEmptyInstance() => AddMembersRequest._();
  @$core.pragma('dart2js:noInline')
  static AddMembersRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AddMembersRequest>(AddMembersRequest.$_createMessage);
  static AddMembersRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get userIds => $_getList(1);
}

class AddMembersResponse extends $pb.GeneratedMessage {
  factory AddMembersResponse({
    $core.Iterable<$core.String>? addedIds,
  }) {
    final result = AddMembersResponse._();
    if (addedIds != null) result.addedIds.addAll(addedIds);
    return result;
  }

  AddMembersResponse._();

  factory AddMembersResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AddMembersResponse()..mergeFromBuffer(data, registry);
  factory AddMembersResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AddMembersResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'AddMembersResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: AddMembersResponse.$_createMessage)
    ..pPS(1, _omitFieldNames ? '' : 'addedIds')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddMembersResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddMembersResponse copyWith(void Function(AddMembersResponse) updates) =>
      super.copyWith((message) => updates(message as AddMembersResponse)) as AddMembersResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AddMembersResponse() / AddMembersResponse.new instead')
  static AddMembersResponse create() => AddMembersResponse._();
  static $pb.GeneratedMessage $_createMessage() => AddMembersResponse._();
  @$core.override
  AddMembersResponse createEmptyInstance() => AddMembersResponse._();
  @$core.pragma('dart2js:noInline')
  static AddMembersResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AddMembersResponse>(AddMembersResponse.$_createMessage);
  static AddMembersResponse? _defaultInstance;

  /// The users who were not members yet.
  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get addedIds => $_getList(0);
}

class RemoveMemberRequest extends $pb.GeneratedMessage {
  factory RemoveMemberRequest({
    $fixnum.Int64? conversationId,
    $core.String? userId,
  }) {
    final result = RemoveMemberRequest._();
    if (conversationId != null) result.conversationId = conversationId;
    if (userId != null) result.userId = userId;
    return result;
  }

  RemoveMemberRequest._();

  factory RemoveMemberRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveMemberRequest()..mergeFromBuffer(data, registry);
  factory RemoveMemberRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveMemberRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RemoveMemberRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: RemoveMemberRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..aOS(2, _omitFieldNames ? '' : 'userId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveMemberRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveMemberRequest copyWith(void Function(RemoveMemberRequest) updates) =>
      super.copyWith((message) => updates(message as RemoveMemberRequest)) as RemoveMemberRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RemoveMemberRequest() / RemoveMemberRequest.new instead')
  static RemoveMemberRequest create() => RemoveMemberRequest._();
  static $pb.GeneratedMessage $_createMessage() => RemoveMemberRequest._();
  @$core.override
  RemoveMemberRequest createEmptyInstance() => RemoveMemberRequest._();
  @$core.pragma('dart2js:noInline')
  static RemoveMemberRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RemoveMemberRequest>(RemoveMemberRequest.$_createMessage);
  static RemoveMemberRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get userId => $_getSZ(1);
  @$pb.TagNumber(2)
  set userId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUserId() => $_has(1);
  @$pb.TagNumber(2)
  void clearUserId() => $_clearField(2);
}

class RemoveMemberResponse extends $pb.GeneratedMessage {
  factory RemoveMemberResponse() => RemoveMemberResponse._();

  RemoveMemberResponse._();

  factory RemoveMemberResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveMemberResponse()..mergeFromBuffer(data, registry);
  factory RemoveMemberResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveMemberResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RemoveMemberResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: RemoveMemberResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveMemberResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveMemberResponse copyWith(void Function(RemoveMemberResponse) updates) =>
      super.copyWith((message) => updates(message as RemoveMemberResponse)) as RemoveMemberResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RemoveMemberResponse() / RemoveMemberResponse.new instead')
  static RemoveMemberResponse create() => RemoveMemberResponse._();
  static $pb.GeneratedMessage $_createMessage() => RemoveMemberResponse._();
  @$core.override
  RemoveMemberResponse createEmptyInstance() => RemoveMemberResponse._();
  @$core.pragma('dart2js:noInline')
  static RemoveMemberResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RemoveMemberResponse>(RemoveMemberResponse.$_createMessage);
  static RemoveMemberResponse? _defaultInstance;
}

class LeaveConversationRequest extends $pb.GeneratedMessage {
  factory LeaveConversationRequest({
    $fixnum.Int64? conversationId,
  }) {
    final result = LeaveConversationRequest._();
    if (conversationId != null) result.conversationId = conversationId;
    return result;
  }

  LeaveConversationRequest._();

  factory LeaveConversationRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LeaveConversationRequest()..mergeFromBuffer(data, registry);
  factory LeaveConversationRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LeaveConversationRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LeaveConversationRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: LeaveConversationRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LeaveConversationRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LeaveConversationRequest copyWith(void Function(LeaveConversationRequest) updates) =>
      super.copyWith((message) => updates(message as LeaveConversationRequest))
          as LeaveConversationRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LeaveConversationRequest() / LeaveConversationRequest.new instead')
  static LeaveConversationRequest create() => LeaveConversationRequest._();
  static $pb.GeneratedMessage $_createMessage() => LeaveConversationRequest._();
  @$core.override
  LeaveConversationRequest createEmptyInstance() => LeaveConversationRequest._();
  @$core.pragma('dart2js:noInline')
  static LeaveConversationRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LeaveConversationRequest>(
          LeaveConversationRequest.$_createMessage);
  static LeaveConversationRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);
}

class LeaveConversationResponse extends $pb.GeneratedMessage {
  factory LeaveConversationResponse() => LeaveConversationResponse._();

  LeaveConversationResponse._();

  factory LeaveConversationResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LeaveConversationResponse()..mergeFromBuffer(data, registry);
  factory LeaveConversationResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LeaveConversationResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LeaveConversationResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: LeaveConversationResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LeaveConversationResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LeaveConversationResponse copyWith(void Function(LeaveConversationResponse) updates) =>
      super.copyWith((message) => updates(message as LeaveConversationResponse))
          as LeaveConversationResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LeaveConversationResponse() / LeaveConversationResponse.new instead')
  static LeaveConversationResponse create() => LeaveConversationResponse._();
  static $pb.GeneratedMessage $_createMessage() => LeaveConversationResponse._();
  @$core.override
  LeaveConversationResponse createEmptyInstance() => LeaveConversationResponse._();
  @$core.pragma('dart2js:noInline')
  static LeaveConversationResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LeaveConversationResponse>(
          LeaveConversationResponse.$_createMessage);
  static LeaveConversationResponse? _defaultInstance;
}

class SetMemberRoleRequest extends $pb.GeneratedMessage {
  factory SetMemberRoleRequest({
    $fixnum.Int64? conversationId,
    $core.String? userId,
    $0.Role? role,
  }) {
    final result = SetMemberRoleRequest._();
    if (conversationId != null) result.conversationId = conversationId;
    if (userId != null) result.userId = userId;
    if (role != null) result.role = role;
    return result;
  }

  SetMemberRoleRequest._();

  factory SetMemberRoleRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetMemberRoleRequest()..mergeFromBuffer(data, registry);
  factory SetMemberRoleRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetMemberRoleRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SetMemberRoleRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: SetMemberRoleRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..aOS(2, _omitFieldNames ? '' : 'userId')
    ..aE<$0.Role>(3, _omitFieldNames ? '' : 'role', enumValues: $0.Role.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetMemberRoleRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetMemberRoleRequest copyWith(void Function(SetMemberRoleRequest) updates) =>
      super.copyWith((message) => updates(message as SetMemberRoleRequest)) as SetMemberRoleRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SetMemberRoleRequest() / SetMemberRoleRequest.new instead')
  static SetMemberRoleRequest create() => SetMemberRoleRequest._();
  static $pb.GeneratedMessage $_createMessage() => SetMemberRoleRequest._();
  @$core.override
  SetMemberRoleRequest createEmptyInstance() => SetMemberRoleRequest._();
  @$core.pragma('dart2js:noInline')
  static SetMemberRoleRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetMemberRoleRequest>(SetMemberRoleRequest.$_createMessage);
  static SetMemberRoleRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get userId => $_getSZ(1);
  @$pb.TagNumber(2)
  set userId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUserId() => $_has(1);
  @$pb.TagNumber(2)
  void clearUserId() => $_clearField(2);

  /// ROLE_ADMIN or ROLE_MEMBER.
  @$pb.TagNumber(3)
  $0.Role get role => $_getN(2);
  @$pb.TagNumber(3)
  set role($0.Role value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasRole() => $_has(2);
  @$pb.TagNumber(3)
  void clearRole() => $_clearField(3);
}

class SetMemberRoleResponse extends $pb.GeneratedMessage {
  factory SetMemberRoleResponse() => SetMemberRoleResponse._();

  SetMemberRoleResponse._();

  factory SetMemberRoleResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetMemberRoleResponse()..mergeFromBuffer(data, registry);
  factory SetMemberRoleResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetMemberRoleResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetMemberRoleResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: SetMemberRoleResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetMemberRoleResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetMemberRoleResponse copyWith(void Function(SetMemberRoleResponse) updates) =>
      super.copyWith((message) => updates(message as SetMemberRoleResponse))
          as SetMemberRoleResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SetMemberRoleResponse() / SetMemberRoleResponse.new instead')
  static SetMemberRoleResponse create() => SetMemberRoleResponse._();
  static $pb.GeneratedMessage $_createMessage() => SetMemberRoleResponse._();
  @$core.override
  SetMemberRoleResponse createEmptyInstance() => SetMemberRoleResponse._();
  @$core.pragma('dart2js:noInline')
  static SetMemberRoleResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SetMemberRoleResponse>(
          SetMemberRoleResponse.$_createMessage);
  static SetMemberRoleResponse? _defaultInstance;
}

class TransferOwnershipRequest extends $pb.GeneratedMessage {
  factory TransferOwnershipRequest({
    $fixnum.Int64? conversationId,
    $core.String? userId,
  }) {
    final result = TransferOwnershipRequest._();
    if (conversationId != null) result.conversationId = conversationId;
    if (userId != null) result.userId = userId;
    return result;
  }

  TransferOwnershipRequest._();

  factory TransferOwnershipRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TransferOwnershipRequest()..mergeFromBuffer(data, registry);
  factory TransferOwnershipRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TransferOwnershipRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TransferOwnershipRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: TransferOwnershipRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..aOS(2, _omitFieldNames ? '' : 'userId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TransferOwnershipRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TransferOwnershipRequest copyWith(void Function(TransferOwnershipRequest) updates) =>
      super.copyWith((message) => updates(message as TransferOwnershipRequest))
          as TransferOwnershipRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TransferOwnershipRequest() / TransferOwnershipRequest.new instead')
  static TransferOwnershipRequest create() => TransferOwnershipRequest._();
  static $pb.GeneratedMessage $_createMessage() => TransferOwnershipRequest._();
  @$core.override
  TransferOwnershipRequest createEmptyInstance() => TransferOwnershipRequest._();
  @$core.pragma('dart2js:noInline')
  static TransferOwnershipRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TransferOwnershipRequest>(
          TransferOwnershipRequest.$_createMessage);
  static TransferOwnershipRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get userId => $_getSZ(1);
  @$pb.TagNumber(2)
  set userId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUserId() => $_has(1);
  @$pb.TagNumber(2)
  void clearUserId() => $_clearField(2);
}

class TransferOwnershipResponse extends $pb.GeneratedMessage {
  factory TransferOwnershipResponse() => TransferOwnershipResponse._();

  TransferOwnershipResponse._();

  factory TransferOwnershipResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TransferOwnershipResponse()..mergeFromBuffer(data, registry);
  factory TransferOwnershipResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TransferOwnershipResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TransferOwnershipResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: TransferOwnershipResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TransferOwnershipResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TransferOwnershipResponse copyWith(void Function(TransferOwnershipResponse) updates) =>
      super.copyWith((message) => updates(message as TransferOwnershipResponse))
          as TransferOwnershipResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TransferOwnershipResponse() / TransferOwnershipResponse.new instead')
  static TransferOwnershipResponse create() => TransferOwnershipResponse._();
  static $pb.GeneratedMessage $_createMessage() => TransferOwnershipResponse._();
  @$core.override
  TransferOwnershipResponse createEmptyInstance() => TransferOwnershipResponse._();
  @$core.pragma('dart2js:noInline')
  static TransferOwnershipResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TransferOwnershipResponse>(
          TransferOwnershipResponse.$_createMessage);
  static TransferOwnershipResponse? _defaultInstance;
}

class SetMemberSilenceRequest extends $pb.GeneratedMessage {
  factory SetMemberSilenceRequest({
    $fixnum.Int64? conversationId,
    $core.String? userId,
    $1.Timestamp? until,
    $core.bool? clear_4,
  }) {
    final result = SetMemberSilenceRequest._();
    if (conversationId != null) result.conversationId = conversationId;
    if (userId != null) result.userId = userId;
    if (until != null) result.until = until;
    if (clear_4 != null) result.clear_4 = clear_4;
    return result;
  }

  SetMemberSilenceRequest._();

  factory SetMemberSilenceRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetMemberSilenceRequest()..mergeFromBuffer(data, registry);
  factory SetMemberSilenceRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetMemberSilenceRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetMemberSilenceRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: SetMemberSilenceRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..aOS(2, _omitFieldNames ? '' : 'userId')
    ..aOM<$1.Timestamp>(3, _omitFieldNames ? '' : 'until', subBuilder: $1.Timestamp.$_createMessage)
    ..aOB(4, _omitFieldNames ? '' : 'clear')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetMemberSilenceRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetMemberSilenceRequest copyWith(void Function(SetMemberSilenceRequest) updates) =>
      super.copyWith((message) => updates(message as SetMemberSilenceRequest))
          as SetMemberSilenceRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SetMemberSilenceRequest() / SetMemberSilenceRequest.new instead')
  static SetMemberSilenceRequest create() => SetMemberSilenceRequest._();
  static $pb.GeneratedMessage $_createMessage() => SetMemberSilenceRequest._();
  @$core.override
  SetMemberSilenceRequest createEmptyInstance() => SetMemberSilenceRequest._();
  @$core.pragma('dart2js:noInline')
  static SetMemberSilenceRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SetMemberSilenceRequest>(
          SetMemberSilenceRequest.$_createMessage);
  static SetMemberSilenceRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get userId => $_getSZ(1);
  @$pb.TagNumber(2)
  set userId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUserId() => $_has(1);
  @$pb.TagNumber(2)
  void clearUserId() => $_clearField(2);

  /// When the member may speak again, in the future. Set it or clear.
  @$pb.TagNumber(3)
  $1.Timestamp get until => $_getN(2);
  @$pb.TagNumber(3)
  set until($1.Timestamp value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasUntil() => $_has(2);
  @$pb.TagNumber(3)
  void clearUntil() => $_clearField(3);
  @$pb.TagNumber(3)
  $1.Timestamp ensureUntil() => $_ensure(2);

  /// Let the member speak again now.
  @$pb.TagNumber(4)
  $core.bool get clear_4 => $_getBF(3);
  @$pb.TagNumber(4)
  set clear_4($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasClear_4() => $_has(3);
  @$pb.TagNumber(4)
  void clearClear_4() => $_clearField(4);
}

class SetMemberSilenceResponse extends $pb.GeneratedMessage {
  factory SetMemberSilenceResponse() => SetMemberSilenceResponse._();

  SetMemberSilenceResponse._();

  factory SetMemberSilenceResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetMemberSilenceResponse()..mergeFromBuffer(data, registry);
  factory SetMemberSilenceResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetMemberSilenceResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetMemberSilenceResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: SetMemberSilenceResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetMemberSilenceResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetMemberSilenceResponse copyWith(void Function(SetMemberSilenceResponse) updates) =>
      super.copyWith((message) => updates(message as SetMemberSilenceResponse))
          as SetMemberSilenceResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SetMemberSilenceResponse() / SetMemberSilenceResponse.new instead')
  static SetMemberSilenceResponse create() => SetMemberSilenceResponse._();
  static $pb.GeneratedMessage $_createMessage() => SetMemberSilenceResponse._();
  @$core.override
  SetMemberSilenceResponse createEmptyInstance() => SetMemberSilenceResponse._();
  @$core.pragma('dart2js:noInline')
  static SetMemberSilenceResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SetMemberSilenceResponse>(
          SetMemberSilenceResponse.$_createMessage);
  static SetMemberSilenceResponse? _defaultInstance;
}

class SetGroupSilenceRequest extends $pb.GeneratedMessage {
  factory SetGroupSilenceRequest({
    $fixnum.Int64? conversationId,
    $core.bool? silenceAll,
  }) {
    final result = SetGroupSilenceRequest._();
    if (conversationId != null) result.conversationId = conversationId;
    if (silenceAll != null) result.silenceAll = silenceAll;
    return result;
  }

  SetGroupSilenceRequest._();

  factory SetGroupSilenceRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetGroupSilenceRequest()..mergeFromBuffer(data, registry);
  factory SetGroupSilenceRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetGroupSilenceRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetGroupSilenceRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: SetGroupSilenceRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..aOB(2, _omitFieldNames ? '' : 'silenceAll')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetGroupSilenceRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetGroupSilenceRequest copyWith(void Function(SetGroupSilenceRequest) updates) =>
      super.copyWith((message) => updates(message as SetGroupSilenceRequest))
          as SetGroupSilenceRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SetGroupSilenceRequest() / SetGroupSilenceRequest.new instead')
  static SetGroupSilenceRequest create() => SetGroupSilenceRequest._();
  static $pb.GeneratedMessage $_createMessage() => SetGroupSilenceRequest._();
  @$core.override
  SetGroupSilenceRequest createEmptyInstance() => SetGroupSilenceRequest._();
  @$core.pragma('dart2js:noInline')
  static SetGroupSilenceRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SetGroupSilenceRequest>(
          SetGroupSilenceRequest.$_createMessage);
  static SetGroupSilenceRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get silenceAll => $_getBF(1);
  @$pb.TagNumber(2)
  set silenceAll($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSilenceAll() => $_has(1);
  @$pb.TagNumber(2)
  void clearSilenceAll() => $_clearField(2);
}

class CreateUploadRequest extends $pb.GeneratedMessage {
  factory CreateUploadRequest({
    $fixnum.Int64? conversationId,
    $0.MessageKind? kind,
    $core.String? contentType,
    $fixnum.Int64? size,
    UploadMethod? method,
  }) {
    final result = CreateUploadRequest._();
    if (conversationId != null) result.conversationId = conversationId;
    if (kind != null) result.kind = kind;
    if (contentType != null) result.contentType = contentType;
    if (size != null) result.size = size;
    if (method != null) result.method = method;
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
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: CreateUploadRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..aE<$0.MessageKind>(2, _omitFieldNames ? '' : 'kind', enumValues: $0.MessageKind.values)
    ..aOS(3, _omitFieldNames ? '' : 'contentType')
    ..aInt64(4, _omitFieldNames ? '' : 'size')
    ..aE<UploadMethod>(5, _omitFieldNames ? '' : 'method', enumValues: UploadMethod.values)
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

  @$pb.TagNumber(1)
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);

  /// IMAGE, FILE, AUDIO or VIDEO: each has its own size and type limits.
  @$pb.TagNumber(2)
  $0.MessageKind get kind => $_getN(1);
  @$pb.TagNumber(2)
  set kind($0.MessageKind value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearKind() => $_clearField(2);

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

  @$pb.TagNumber(5)
  UploadMethod get method => $_getN(4);
  @$pb.TagNumber(5)
  set method(UploadMethod value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasMethod() => $_has(4);
  @$pb.TagNumber(5)
  void clearMethod() => $_clearField(5);
}

class CreateUploadResponse extends $pb.GeneratedMessage {
  factory CreateUploadResponse({
    $core.String? key,
    $core.String? method,
    $core.String? url,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? headers,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? fields,
    $1.Timestamp? expireTime,
  }) {
    final result = CreateUploadResponse._();
    if (key != null) result.key = key;
    if (method != null) result.method = method;
    if (url != null) result.url = url;
    if (headers != null) result.headers.addEntries(headers);
    if (fields != null) result.fields.addEntries(fields);
    if (expireTime != null) result.expireTime = expireTime;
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
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: CreateUploadResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'key')
    ..aOS(2, _omitFieldNames ? '' : 'method')
    ..aOS(3, _omitFieldNames ? '' : 'url')
    ..m<$core.String, $core.String>(4, _omitFieldNames ? '' : 'headers',
        entryClassName: 'CreateUploadResponse.HeadersEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('lark.chat.v1'))
    ..m<$core.String, $core.String>(5, _omitFieldNames ? '' : 'fields',
        entryClassName: 'CreateUploadResponse.FieldsEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('lark.chat.v1'))
    ..aOM<$1.Timestamp>(6, _omitFieldNames ? '' : 'expireTime',
        subBuilder: $1.Timestamp.$_createMessage)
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

  /// The object key, for Attachment.key once the upload succeeded.
  @$pb.TagNumber(1)
  $core.String get key => $_getSZ(0);
  @$pb.TagNumber(1)
  set key($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearKey() => $_clearField(1);

  /// PUT: send method to url with every header.
  @$pb.TagNumber(2)
  $core.String get method => $_getSZ(1);
  @$pb.TagNumber(2)
  set method($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMethod() => $_has(1);
  @$pb.TagNumber(2)
  void clearMethod() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get url => $_getSZ(2);
  @$pb.TagNumber(3)
  set url($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUrl() => $_has(2);
  @$pb.TagNumber(3)
  void clearUrl() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbMap<$core.String, $core.String> get headers => $_getMap(3);

  /// POST: a multipart form to url with every field, then the file in a
  /// field named "file".
  @$pb.TagNumber(5)
  $pb.PbMap<$core.String, $core.String> get fields => $_getMap(4);

  @$pb.TagNumber(6)
  $1.Timestamp get expireTime => $_getN(5);
  @$pb.TagNumber(6)
  set expireTime($1.Timestamp value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasExpireTime() => $_has(5);
  @$pb.TagNumber(6)
  void clearExpireTime() => $_clearField(6);
  @$pb.TagNumber(6)
  $1.Timestamp ensureExpireTime() => $_ensure(5);
}

class GetDownloadURLRequest extends $pb.GeneratedMessage {
  factory GetDownloadURLRequest({
    $fixnum.Int64? conversationId,
    $core.String? key,
  }) {
    final result = GetDownloadURLRequest._();
    if (conversationId != null) result.conversationId = conversationId;
    if (key != null) result.key = key;
    return result;
  }

  GetDownloadURLRequest._();

  factory GetDownloadURLRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetDownloadURLRequest()..mergeFromBuffer(data, registry);
  factory GetDownloadURLRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetDownloadURLRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetDownloadURLRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: GetDownloadURLRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..aOS(2, _omitFieldNames ? '' : 'key')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetDownloadURLRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetDownloadURLRequest copyWith(void Function(GetDownloadURLRequest) updates) =>
      super.copyWith((message) => updates(message as GetDownloadURLRequest))
          as GetDownloadURLRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetDownloadURLRequest() / GetDownloadURLRequest.new instead')
  static GetDownloadURLRequest create() => GetDownloadURLRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetDownloadURLRequest._();
  @$core.override
  GetDownloadURLRequest createEmptyInstance() => GetDownloadURLRequest._();
  @$core.pragma('dart2js:noInline')
  static GetDownloadURLRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GetDownloadURLRequest>(
          GetDownloadURLRequest.$_createMessage);
  static GetDownloadURLRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);

  /// An attachment's key in this conversation.
  @$pb.TagNumber(2)
  $core.String get key => $_getSZ(1);
  @$pb.TagNumber(2)
  set key($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasKey() => $_has(1);
  @$pb.TagNumber(2)
  void clearKey() => $_clearField(2);
}

class GetDownloadURLResponse extends $pb.GeneratedMessage {
  factory GetDownloadURLResponse({
    $core.String? url,
    $1.Timestamp? expireTime,
  }) {
    final result = GetDownloadURLResponse._();
    if (url != null) result.url = url;
    if (expireTime != null) result.expireTime = expireTime;
    return result;
  }

  GetDownloadURLResponse._();

  factory GetDownloadURLResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetDownloadURLResponse()..mergeFromBuffer(data, registry);
  factory GetDownloadURLResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetDownloadURLResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetDownloadURLResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: GetDownloadURLResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'url')
    ..aOM<$1.Timestamp>(2, _omitFieldNames ? '' : 'expireTime',
        subBuilder: $1.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetDownloadURLResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetDownloadURLResponse copyWith(void Function(GetDownloadURLResponse) updates) =>
      super.copyWith((message) => updates(message as GetDownloadURLResponse))
          as GetDownloadURLResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetDownloadURLResponse() / GetDownloadURLResponse.new instead')
  static GetDownloadURLResponse create() => GetDownloadURLResponse._();
  static $pb.GeneratedMessage $_createMessage() => GetDownloadURLResponse._();
  @$core.override
  GetDownloadURLResponse createEmptyInstance() => GetDownloadURLResponse._();
  @$core.pragma('dart2js:noInline')
  static GetDownloadURLResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GetDownloadURLResponse>(
          GetDownloadURLResponse.$_createMessage);
  static GetDownloadURLResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get url => $_getSZ(0);
  @$pb.TagNumber(1)
  set url($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUrl() => $_has(0);
  @$pb.TagNumber(1)
  void clearUrl() => $_clearField(1);

  @$pb.TagNumber(2)
  $1.Timestamp get expireTime => $_getN(1);
  @$pb.TagNumber(2)
  set expireTime($1.Timestamp value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasExpireTime() => $_has(1);
  @$pb.TagNumber(2)
  void clearExpireTime() => $_clearField(2);
  @$pb.TagNumber(2)
  $1.Timestamp ensureExpireTime() => $_ensure(1);
}

class StartStreamRequest extends $pb.GeneratedMessage {
  factory StartStreamRequest({
    $fixnum.Int64? conversationId,
    $core.String? clientMsgId,
    $core.Iterable<$core.String>? mentions,
    $core.bool? mentionAll,
    $fixnum.Int64? replyToSeq,
  }) {
    final result = StartStreamRequest._();
    if (conversationId != null) result.conversationId = conversationId;
    if (clientMsgId != null) result.clientMsgId = clientMsgId;
    if (mentions != null) result.mentions.addAll(mentions);
    if (mentionAll != null) result.mentionAll = mentionAll;
    if (replyToSeq != null) result.replyToSeq = replyToSeq;
    return result;
  }

  StartStreamRequest._();

  factory StartStreamRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StartStreamRequest()..mergeFromBuffer(data, registry);
  factory StartStreamRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StartStreamRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'StartStreamRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: StartStreamRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..aOS(2, _omitFieldNames ? '' : 'clientMsgId')
    ..pPS(3, _omitFieldNames ? '' : 'mentions')
    ..aOB(4, _omitFieldNames ? '' : 'mentionAll')
    ..aInt64(5, _omitFieldNames ? '' : 'replyToSeq')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StartStreamRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StartStreamRequest copyWith(void Function(StartStreamRequest) updates) =>
      super.copyWith((message) => updates(message as StartStreamRequest)) as StartStreamRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use StartStreamRequest() / StartStreamRequest.new instead')
  static StartStreamRequest create() => StartStreamRequest._();
  static $pb.GeneratedMessage $_createMessage() => StartStreamRequest._();
  @$core.override
  StartStreamRequest createEmptyInstance() => StartStreamRequest._();
  @$core.pragma('dart2js:noInline')
  static StartStreamRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<StartStreamRequest>(StartStreamRequest.$_createMessage);
  static StartStreamRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);

  /// The client_msg_id of the message that finishing the stream posts, as
  /// in SendMessageRequest. Starting again with it returns the stream.
  @$pb.TagNumber(2)
  $core.String get clientMsgId => $_getSZ(1);
  @$pb.TagNumber(2)
  set clientMsgId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasClientMsgId() => $_has(1);
  @$pb.TagNumber(2)
  void clearClientMsgId() => $_clearField(2);

  /// The final message's mentions and reply, as in SendMessageRequest.
  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get mentions => $_getList(2);

  @$pb.TagNumber(4)
  $core.bool get mentionAll => $_getBF(3);
  @$pb.TagNumber(4)
  set mentionAll($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMentionAll() => $_has(3);
  @$pb.TagNumber(4)
  void clearMentionAll() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get replyToSeq => $_getI64(4);
  @$pb.TagNumber(5)
  set replyToSeq($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasReplyToSeq() => $_has(4);
  @$pb.TagNumber(5)
  void clearReplyToSeq() => $_clearField(5);
}

class StartStreamResponse extends $pb.GeneratedMessage {
  factory StartStreamResponse({
    $0.Stream? stream,
    $core.bool? duplicate,
  }) {
    final result = StartStreamResponse._();
    if (stream != null) result.stream = stream;
    if (duplicate != null) result.duplicate = duplicate;
    return result;
  }

  StartStreamResponse._();

  factory StartStreamResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StartStreamResponse()..mergeFromBuffer(data, registry);
  factory StartStreamResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StartStreamResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'StartStreamResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: StartStreamResponse.$_createMessage)
    ..aOM<$0.Stream>(1, _omitFieldNames ? '' : 'stream', subBuilder: $0.Stream.$_createMessage)
    ..aOB(2, _omitFieldNames ? '' : 'duplicate')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StartStreamResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StartStreamResponse copyWith(void Function(StartStreamResponse) updates) =>
      super.copyWith((message) => updates(message as StartStreamResponse)) as StartStreamResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use StartStreamResponse() / StartStreamResponse.new instead')
  static StartStreamResponse create() => StartStreamResponse._();
  static $pb.GeneratedMessage $_createMessage() => StartStreamResponse._();
  @$core.override
  StartStreamResponse createEmptyInstance() => StartStreamResponse._();
  @$core.pragma('dart2js:noInline')
  static StartStreamResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<StartStreamResponse>(StartStreamResponse.$_createMessage);
  static StartStreamResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $0.Stream get stream => $_getN(0);
  @$pb.TagNumber(1)
  set stream($0.Stream value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasStream() => $_has(0);
  @$pb.TagNumber(1)
  void clearStream() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Stream ensureStream() => $_ensure(0);

  /// The stream was started before with the same client_msg_id.
  @$pb.TagNumber(2)
  $core.bool get duplicate => $_getBF(1);
  @$pb.TagNumber(2)
  set duplicate($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDuplicate() => $_has(1);
  @$pb.TagNumber(2)
  void clearDuplicate() => $_clearField(2);
}

class AppendStreamRequest extends $pb.GeneratedMessage {
  factory AppendStreamRequest({
    $fixnum.Int64? conversationId,
    $fixnum.Int64? streamId,
    $core.int? index,
    $core.String? text,
  }) {
    final result = AppendStreamRequest._();
    if (conversationId != null) result.conversationId = conversationId;
    if (streamId != null) result.streamId = streamId;
    if (index != null) result.index = index;
    if (text != null) result.text = text;
    return result;
  }

  AppendStreamRequest._();

  factory AppendStreamRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AppendStreamRequest()..mergeFromBuffer(data, registry);
  factory AppendStreamRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AppendStreamRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'AppendStreamRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: AppendStreamRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..aInt64(2, _omitFieldNames ? '' : 'streamId')
    ..aI(3, _omitFieldNames ? '' : 'index')
    ..aOS(4, _omitFieldNames ? '' : 'text')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AppendStreamRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AppendStreamRequest copyWith(void Function(AppendStreamRequest) updates) =>
      super.copyWith((message) => updates(message as AppendStreamRequest)) as AppendStreamRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AppendStreamRequest() / AppendStreamRequest.new instead')
  static AppendStreamRequest create() => AppendStreamRequest._();
  static $pb.GeneratedMessage $_createMessage() => AppendStreamRequest._();
  @$core.override
  AppendStreamRequest createEmptyInstance() => AppendStreamRequest._();
  @$core.pragma('dart2js:noInline')
  static AppendStreamRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AppendStreamRequest>(AppendStreamRequest.$_createMessage);
  static AppendStreamRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get streamId => $_getI64(1);
  @$pb.TagNumber(2)
  set streamId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasStreamId() => $_has(1);
  @$pb.TagNumber(2)
  void clearStreamId() => $_clearField(2);

  /// The piece's number: the stream's next_index for a new piece.
  @$pb.TagNumber(3)
  $core.int get index => $_getIZ(2);
  @$pb.TagNumber(3)
  set index($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIndex() => $_has(2);
  @$pb.TagNumber(3)
  void clearIndex() => $_clearField(3);

  /// The piece, not empty. The whole text stays within
  /// messages.max_text_bytes.
  @$pb.TagNumber(4)
  $core.String get text => $_getSZ(3);
  @$pb.TagNumber(4)
  set text($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasText() => $_has(3);
  @$pb.TagNumber(4)
  void clearText() => $_clearField(4);
}

class AppendStreamResponse extends $pb.GeneratedMessage {
  factory AppendStreamResponse({
    $core.int? nextIndex,
    $core.bool? duplicate,
    $1.Timestamp? expireTime,
  }) {
    final result = AppendStreamResponse._();
    if (nextIndex != null) result.nextIndex = nextIndex;
    if (duplicate != null) result.duplicate = duplicate;
    if (expireTime != null) result.expireTime = expireTime;
    return result;
  }

  AppendStreamResponse._();

  factory AppendStreamResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AppendStreamResponse()..mergeFromBuffer(data, registry);
  factory AppendStreamResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AppendStreamResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'AppendStreamResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: AppendStreamResponse.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'nextIndex')
    ..aOB(2, _omitFieldNames ? '' : 'duplicate')
    ..aOM<$1.Timestamp>(3, _omitFieldNames ? '' : 'expireTime',
        subBuilder: $1.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AppendStreamResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AppendStreamResponse copyWith(void Function(AppendStreamResponse) updates) =>
      super.copyWith((message) => updates(message as AppendStreamResponse)) as AppendStreamResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AppendStreamResponse() / AppendStreamResponse.new instead')
  static AppendStreamResponse create() => AppendStreamResponse._();
  static $pb.GeneratedMessage $_createMessage() => AppendStreamResponse._();
  @$core.override
  AppendStreamResponse createEmptyInstance() => AppendStreamResponse._();
  @$core.pragma('dart2js:noInline')
  static AppendStreamResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AppendStreamResponse>(AppendStreamResponse.$_createMessage);
  static AppendStreamResponse? _defaultInstance;

  /// The index of the next piece.
  @$pb.TagNumber(1)
  $core.int get nextIndex => $_getIZ(0);
  @$pb.TagNumber(1)
  set nextIndex($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNextIndex() => $_has(0);
  @$pb.TagNumber(1)
  void clearNextIndex() => $_clearField(1);

  /// index was below next_index: a retry, which changed nothing.
  @$pb.TagNumber(2)
  $core.bool get duplicate => $_getBF(1);
  @$pb.TagNumber(2)
  set duplicate($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDuplicate() => $_has(1);
  @$pb.TagNumber(2)
  void clearDuplicate() => $_clearField(2);

  @$pb.TagNumber(3)
  $1.Timestamp get expireTime => $_getN(2);
  @$pb.TagNumber(3)
  set expireTime($1.Timestamp value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasExpireTime() => $_has(2);
  @$pb.TagNumber(3)
  void clearExpireTime() => $_clearField(3);
  @$pb.TagNumber(3)
  $1.Timestamp ensureExpireTime() => $_ensure(2);
}

class FinishStreamRequest extends $pb.GeneratedMessage {
  factory FinishStreamRequest({
    $fixnum.Int64? conversationId,
    $fixnum.Int64? streamId,
    $core.int? nextIndex,
  }) {
    final result = FinishStreamRequest._();
    if (conversationId != null) result.conversationId = conversationId;
    if (streamId != null) result.streamId = streamId;
    if (nextIndex != null) result.nextIndex = nextIndex;
    return result;
  }

  FinishStreamRequest._();

  factory FinishStreamRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FinishStreamRequest()..mergeFromBuffer(data, registry);
  factory FinishStreamRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FinishStreamRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'FinishStreamRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: FinishStreamRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..aInt64(2, _omitFieldNames ? '' : 'streamId')
    ..aI(3, _omitFieldNames ? '' : 'nextIndex')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FinishStreamRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FinishStreamRequest copyWith(void Function(FinishStreamRequest) updates) =>
      super.copyWith((message) => updates(message as FinishStreamRequest)) as FinishStreamRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use FinishStreamRequest() / FinishStreamRequest.new instead')
  static FinishStreamRequest create() => FinishStreamRequest._();
  static $pb.GeneratedMessage $_createMessage() => FinishStreamRequest._();
  @$core.override
  FinishStreamRequest createEmptyInstance() => FinishStreamRequest._();
  @$core.pragma('dart2js:noInline')
  static FinishStreamRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<FinishStreamRequest>(FinishStreamRequest.$_createMessage);
  static FinishStreamRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get streamId => $_getI64(1);
  @$pb.TagNumber(2)
  set streamId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasStreamId() => $_has(1);
  @$pb.TagNumber(2)
  void clearStreamId() => $_clearField(2);

  /// The number of pieces the caller appended: the stream's next_index. A
  /// stream that lacks a piece fails with LARK_STREAM_OUT_OF_ORDER.
  @$pb.TagNumber(3)
  $core.int get nextIndex => $_getIZ(2);
  @$pb.TagNumber(3)
  set nextIndex($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasNextIndex() => $_has(2);
  @$pb.TagNumber(3)
  void clearNextIndex() => $_clearField(3);
}

class FinishStreamResponse extends $pb.GeneratedMessage {
  factory FinishStreamResponse({
    $0.Message? message,
    $core.bool? duplicate,
  }) {
    final result = FinishStreamResponse._();
    if (message != null) result.message = message;
    if (duplicate != null) result.duplicate = duplicate;
    return result;
  }

  FinishStreamResponse._();

  factory FinishStreamResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FinishStreamResponse()..mergeFromBuffer(data, registry);
  factory FinishStreamResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FinishStreamResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'FinishStreamResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: FinishStreamResponse.$_createMessage)
    ..aOM<$0.Message>(1, _omitFieldNames ? '' : 'message', subBuilder: $0.Message.$_createMessage)
    ..aOB(2, _omitFieldNames ? '' : 'duplicate')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FinishStreamResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FinishStreamResponse copyWith(void Function(FinishStreamResponse) updates) =>
      super.copyWith((message) => updates(message as FinishStreamResponse)) as FinishStreamResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use FinishStreamResponse() / FinishStreamResponse.new instead')
  static FinishStreamResponse create() => FinishStreamResponse._();
  static $pb.GeneratedMessage $_createMessage() => FinishStreamResponse._();
  @$core.override
  FinishStreamResponse createEmptyInstance() => FinishStreamResponse._();
  @$core.pragma('dart2js:noInline')
  static FinishStreamResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<FinishStreamResponse>(FinishStreamResponse.$_createMessage);
  static FinishStreamResponse? _defaultInstance;

  /// The TEXT message, with stream_id set.
  @$pb.TagNumber(1)
  $0.Message get message => $_getN(0);
  @$pb.TagNumber(1)
  set message($0.Message value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMessage() => $_has(0);
  @$pb.TagNumber(1)
  void clearMessage() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Message ensureMessage() => $_ensure(0);

  /// The stream was finished before.
  @$pb.TagNumber(2)
  $core.bool get duplicate => $_getBF(1);
  @$pb.TagNumber(2)
  set duplicate($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDuplicate() => $_has(1);
  @$pb.TagNumber(2)
  void clearDuplicate() => $_clearField(2);
}

class AbortStreamRequest extends $pb.GeneratedMessage {
  factory AbortStreamRequest({
    $fixnum.Int64? conversationId,
    $fixnum.Int64? streamId,
  }) {
    final result = AbortStreamRequest._();
    if (conversationId != null) result.conversationId = conversationId;
    if (streamId != null) result.streamId = streamId;
    return result;
  }

  AbortStreamRequest._();

  factory AbortStreamRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AbortStreamRequest()..mergeFromBuffer(data, registry);
  factory AbortStreamRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AbortStreamRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'AbortStreamRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: AbortStreamRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..aInt64(2, _omitFieldNames ? '' : 'streamId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AbortStreamRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AbortStreamRequest copyWith(void Function(AbortStreamRequest) updates) =>
      super.copyWith((message) => updates(message as AbortStreamRequest)) as AbortStreamRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AbortStreamRequest() / AbortStreamRequest.new instead')
  static AbortStreamRequest create() => AbortStreamRequest._();
  static $pb.GeneratedMessage $_createMessage() => AbortStreamRequest._();
  @$core.override
  AbortStreamRequest createEmptyInstance() => AbortStreamRequest._();
  @$core.pragma('dart2js:noInline')
  static AbortStreamRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AbortStreamRequest>(AbortStreamRequest.$_createMessage);
  static AbortStreamRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get streamId => $_getI64(1);
  @$pb.TagNumber(2)
  set streamId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasStreamId() => $_has(1);
  @$pb.TagNumber(2)
  void clearStreamId() => $_clearField(2);
}

class ListStreamsRequest extends $pb.GeneratedMessage {
  factory ListStreamsRequest({
    $fixnum.Int64? conversationId,
    $core.String? pageToken,
  }) {
    final result = ListStreamsRequest._();
    if (conversationId != null) result.conversationId = conversationId;
    if (pageToken != null) result.pageToken = pageToken;
    return result;
  }

  ListStreamsRequest._();

  factory ListStreamsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListStreamsRequest()..mergeFromBuffer(data, registry);
  factory ListStreamsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListStreamsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListStreamsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: ListStreamsRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..aOS(2, _omitFieldNames ? '' : 'pageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListStreamsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListStreamsRequest copyWith(void Function(ListStreamsRequest) updates) =>
      super.copyWith((message) => updates(message as ListStreamsRequest)) as ListStreamsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListStreamsRequest() / ListStreamsRequest.new instead')
  static ListStreamsRequest create() => ListStreamsRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListStreamsRequest._();
  @$core.override
  ListStreamsRequest createEmptyInstance() => ListStreamsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListStreamsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListStreamsRequest>(ListStreamsRequest.$_createMessage);
  static ListStreamsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);

  /// The next_page_token of the page before.
  @$pb.TagNumber(2)
  $core.String get pageToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set pageToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPageToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearPageToken() => $_clearField(2);
}

class ListStreamsResponse extends $pb.GeneratedMessage {
  factory ListStreamsResponse({
    $core.Iterable<$0.Stream>? streams,
    $core.String? nextPageToken,
  }) {
    final result = ListStreamsResponse._();
    if (streams != null) result.streams.addAll(streams);
    if (nextPageToken != null) result.nextPageToken = nextPageToken;
    return result;
  }

  ListStreamsResponse._();

  factory ListStreamsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListStreamsResponse()..mergeFromBuffer(data, registry);
  factory ListStreamsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListStreamsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListStreamsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: ListStreamsResponse.$_createMessage)
    ..pPM<$0.Stream>(1, _omitFieldNames ? '' : 'streams', subBuilder: $0.Stream.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'nextPageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListStreamsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListStreamsResponse copyWith(void Function(ListStreamsResponse) updates) =>
      super.copyWith((message) => updates(message as ListStreamsResponse)) as ListStreamsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListStreamsResponse() / ListStreamsResponse.new instead')
  static ListStreamsResponse create() => ListStreamsResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListStreamsResponse._();
  @$core.override
  ListStreamsResponse createEmptyInstance() => ListStreamsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListStreamsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListStreamsResponse>(ListStreamsResponse.$_createMessage);
  static ListStreamsResponse? _defaultInstance;

  /// The ACTIVE streams, the oldest first.
  @$pb.TagNumber(1)
  $pb.PbList<$0.Stream> get streams => $_getList(0);

  /// Set when more follow, whose texts did not fit into this answer.
  @$pb.TagNumber(2)
  $core.String get nextPageToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set nextPageToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNextPageToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearNextPageToken() => $_clearField(2);
}

class GetStreamRequest extends $pb.GeneratedMessage {
  factory GetStreamRequest({
    $fixnum.Int64? conversationId,
    $fixnum.Int64? streamId,
  }) {
    final result = GetStreamRequest._();
    if (conversationId != null) result.conversationId = conversationId;
    if (streamId != null) result.streamId = streamId;
    return result;
  }

  GetStreamRequest._();

  factory GetStreamRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetStreamRequest()..mergeFromBuffer(data, registry);
  factory GetStreamRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetStreamRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'GetStreamRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: GetStreamRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..aInt64(2, _omitFieldNames ? '' : 'streamId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetStreamRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetStreamRequest copyWith(void Function(GetStreamRequest) updates) =>
      super.copyWith((message) => updates(message as GetStreamRequest)) as GetStreamRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetStreamRequest() / GetStreamRequest.new instead')
  static GetStreamRequest create() => GetStreamRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetStreamRequest._();
  @$core.override
  GetStreamRequest createEmptyInstance() => GetStreamRequest._();
  @$core.pragma('dart2js:noInline')
  static GetStreamRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetStreamRequest>(GetStreamRequest.$_createMessage);
  static GetStreamRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get streamId => $_getI64(1);
  @$pb.TagNumber(2)
  set streamId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasStreamId() => $_has(1);
  @$pb.TagNumber(2)
  void clearStreamId() => $_clearField(2);
}

class ReportMessagesRequest extends $pb.GeneratedMessage {
  factory ReportMessagesRequest({
    $fixnum.Int64? conversationId,
    $core.Iterable<$fixnum.Int64>? seqs,
    $core.String? kind,
    $core.String? note,
  }) {
    final result = ReportMessagesRequest._();
    if (conversationId != null) result.conversationId = conversationId;
    if (seqs != null) result.seqs.addAll(seqs);
    if (kind != null) result.kind = kind;
    if (note != null) result.note = note;
    return result;
  }

  ReportMessagesRequest._();

  factory ReportMessagesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReportMessagesRequest()..mergeFromBuffer(data, registry);
  factory ReportMessagesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReportMessagesRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReportMessagesRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: ReportMessagesRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..p<$fixnum.Int64>(2, _omitFieldNames ? '' : 'seqs', $pb.PbFieldType.K6)
    ..aOS(3, _omitFieldNames ? '' : 'kind')
    ..aOS(4, _omitFieldNames ? '' : 'note')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReportMessagesRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReportMessagesRequest copyWith(void Function(ReportMessagesRequest) updates) =>
      super.copyWith((message) => updates(message as ReportMessagesRequest))
          as ReportMessagesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ReportMessagesRequest() / ReportMessagesRequest.new instead')
  static ReportMessagesRequest create() => ReportMessagesRequest._();
  static $pb.GeneratedMessage $_createMessage() => ReportMessagesRequest._();
  @$core.override
  ReportMessagesRequest createEmptyInstance() => ReportMessagesRequest._();
  @$core.pragma('dart2js:noInline')
  static ReportMessagesRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ReportMessagesRequest>(
          ReportMessagesRequest.$_createMessage);
  static ReportMessagesRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);

  /// The messages, 1 to 20 of them: texts, attachments and custom messages
  /// that others sent, that the caller can read and that nobody recalled.
  @$pb.TagNumber(2)
  $pb.PbList<$fixnum.Int64> get seqs => $_getList(1);

  /// What is wrong with them: one of the app's kinds of report, such
  /// as spam.
  @$pb.TagNumber(3)
  $core.String get kind => $_getSZ(2);
  @$pb.TagNumber(3)
  set kind($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasKind() => $_has(2);
  @$pb.TagNumber(3)
  void clearKind() => $_clearField(3);

  /// What the caller adds in their own words, at most 500 characters.
  @$pb.TagNumber(4)
  $core.String get note => $_getSZ(3);
  @$pb.TagNumber(4)
  set note($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasNote() => $_has(3);
  @$pb.TagNumber(4)
  void clearNote() => $_clearField(4);
}

class ReportMessagesResponse extends $pb.GeneratedMessage {
  factory ReportMessagesResponse({
    $fixnum.Int64? reportId,
    $core.bool? duplicate,
  }) {
    final result = ReportMessagesResponse._();
    if (reportId != null) result.reportId = reportId;
    if (duplicate != null) result.duplicate = duplicate;
    return result;
  }

  ReportMessagesResponse._();

  factory ReportMessagesResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReportMessagesResponse()..mergeFromBuffer(data, registry);
  factory ReportMessagesResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReportMessagesResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReportMessagesResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: ReportMessagesResponse.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'reportId')
    ..aOB(2, _omitFieldNames ? '' : 'duplicate')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReportMessagesResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReportMessagesResponse copyWith(void Function(ReportMessagesResponse) updates) =>
      super.copyWith((message) => updates(message as ReportMessagesResponse))
          as ReportMessagesResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ReportMessagesResponse() / ReportMessagesResponse.new instead')
  static ReportMessagesResponse create() => ReportMessagesResponse._();
  static $pb.GeneratedMessage $_createMessage() => ReportMessagesResponse._();
  @$core.override
  ReportMessagesResponse createEmptyInstance() => ReportMessagesResponse._();
  @$core.pragma('dart2js:noInline')
  static ReportMessagesResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ReportMessagesResponse>(
          ReportMessagesResponse.$_createMessage);
  static ReportMessagesResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get reportId => $_getI64(0);
  @$pb.TagNumber(1)
  set reportId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasReportId() => $_has(0);
  @$pb.TagNumber(1)
  void clearReportId() => $_clearField(1);

  /// The caller has an open report of the same messages, which this is.
  @$pb.TagNumber(2)
  $core.bool get duplicate => $_getBF(1);
  @$pb.TagNumber(2)
  set duplicate($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDuplicate() => $_has(1);
  @$pb.TagNumber(2)
  void clearDuplicate() => $_clearField(2);
}

/// ChatService is lark's API for a signed-in user. Call it with
/// Authorization: Bearer <ward access token>; the token's audience is the
/// app, and conversations never cross apps.
///
/// The methods marked "also over pier" are the same as the chat commands of
/// a pier connection, which a client with a socket should prefer.
class ChatServiceApi {
  final $pb.RpcClient _client;

  ChatServiceApi(this._client);

  /// SendMessage adds a message to a conversation, or to the direct
  /// conversation with peer_id, which it creates if needed. Sending the same
  /// client_msg_id again returns the first message. Also over pier.
  $async.Future<SendMessageResponse> sendMessage(
          $pb.ClientContext? ctx, SendMessageRequest request) =>
      _client.invoke<SendMessageResponse>(
          ctx, 'ChatService', 'SendMessage', request, SendMessageResponse());

  /// PullMessages reads a conversation's messages by sequence number. Also
  /// over pier.
  $async.Future<PullMessagesResponse> pullMessages(
          $pb.ClientContext? ctx, PullMessagesRequest request) =>
      _client.invoke<PullMessagesResponse>(
          ctx, 'ChatService', 'PullMessages', request, PullMessagesResponse());

  /// SearchMessages finds the messages that contain every word of a query
  /// among those the caller may read, the newest first: in all of their
  /// conversations, or in one. It fails with LARK_SEARCH_UNAVAILABLE unless
  /// search.enabled is set. Also over pier.
  $async.Future<SearchMessagesResponse> searchMessages(
          $pb.ClientContext? ctx, SearchMessagesRequest request) =>
      _client.invoke<SearchMessagesResponse>(
          ctx, 'ChatService', 'SearchMessages', request, SearchMessagesResponse());

  /// MarkRead moves the caller's read position forward, and ends their mark
  /// of MarkUnread, whether the position moves or not. Also over pier.
  $async.Future<MarkReadResponse> markRead($pb.ClientContext? ctx, MarkReadRequest request) =>
      _client.invoke<MarkReadResponse>(ctx, 'ChatService', 'MarkRead', request, MarkReadResponse());

  /// MarkUnread marks a conversation unread for the caller, on all their
  /// devices, until their next MarkRead of it or message in it. It moves no
  /// read position, and nobody else hears of it. Marking again changes
  /// nothing. Also over pier.
  $async.Future<MarkUnreadResponse> markUnread($pb.ClientContext? ctx, MarkUnreadRequest request) =>
      _client.invoke<MarkUnreadResponse>(
          ctx, 'ChatService', 'MarkUnread', request, MarkUnreadResponse());

  /// ClearHistory clears the caller's own history of a conversation through
  /// through_seq, which must not be past its newest message. It only moves
  /// forward, reads the conversation up to through_seq without a receipt,
  /// and leaves the other members' history alone. Also over pier.
  $async.Future<ClearHistoryResponse> clearHistory(
          $pb.ClientContext? ctx, ClearHistoryRequest request) =>
      _client.invoke<ClearHistoryResponse>(
          ctx, 'ChatService', 'ClearHistory', request, ClearHistoryResponse());

  /// Typing tells the other members that the caller is typing. Nothing is
  /// stored. Also over pier.
  $async.Future<TypingResponse> typing($pb.ClientContext? ctx, TypingRequest request) =>
      _client.invoke<TypingResponse>(ctx, 'ChatService', 'Typing', request, TypingResponse());

  /// Sync returns what changed for the caller since a cursor. Also over pier.
  $async.Future<SyncResponse> sync($pb.ClientContext? ctx, SyncRequest request) =>
      _client.invoke<SyncResponse>(ctx, 'ChatService', 'Sync', request, SyncResponse());

  /// ReportMessages reports up to 20 messages of others in a conversation to
  /// the people who operate the app, where the app has reports on. The report
  /// keeps a copy of the messages as they are now, which a recall does not
  /// take away; the operators see it, and nobody else hears of it. Reporting
  /// the same messages again while the report is open returns the first one.
  /// Also over pier.
  $async.Future<ReportMessagesResponse> reportMessages(
          $pb.ClientContext? ctx, ReportMessagesRequest request) =>
      _client.invoke<ReportMessagesResponse>(
          ctx, 'ChatService', 'ReportMessages', request, ReportMessagesResponse());

  /// RecallMessage withdraws a message. Also over pier.
  $async.Future<RecallMessageResponse> recallMessage(
          $pb.ClientContext? ctx, RecallMessageRequest request) =>
      _client.invoke<RecallMessageResponse>(
          ctx, 'ChatService', 'RecallMessage', request, RecallMessageResponse());

  /// EditMessage replaces the text and the mentions of the caller's text
  /// message. Also over pier.
  $async.Future<EditMessageResponse> editMessage(
          $pb.ClientContext? ctx, EditMessageRequest request) =>
      _client.invoke<EditMessageResponse>(
          ctx, 'ChatService', 'EditMessage', request, EditMessageResponse());

  /// AddReaction adds an emoji of the caller's to a message that a member
  /// sent. Adding it again changes nothing. The members learn of it from a
  /// REACTION event. It fails with LARK_REACTIONS_UNAVAILABLE unless
  /// the app has reactions on. Also over pier.
  $async.Future<AddReactionResponse> addReaction(
          $pb.ClientContext? ctx, AddReactionRequest request) =>
      _client.invoke<AddReactionResponse>(
          ctx, 'ChatService', 'AddReaction', request, AddReactionResponse());

  /// RemoveReaction takes the caller's emoji back from a message. Removing
  /// one that is not there changes nothing. Also over pier.
  $async.Future<RemoveReactionResponse> removeReaction(
          $pb.ClientContext? ctx, RemoveReactionRequest request) =>
      _client.invoke<RemoveReactionResponse>(
          ctx, 'ChatService', 'RemoveReaction', request, RemoveReactionResponse());

  /// ListReactions lists who reacted to a message, the oldest reaction
  /// first. Also over pier.
  $async.Future<ListReactionsResponse> listReactions(
          $pb.ClientContext? ctx, ListReactionsRequest request) =>
      _client.invoke<ListReactionsResponse>(
          ctx, 'ChatService', 'ListReactions', request, ListReactionsResponse());

  /// CreateDirectConversation returns the caller's direct conversation with
  /// peer_id, creating it the first time.
  $async.Future<$0.Conversation> createDirectConversation(
          $pb.ClientContext? ctx, CreateDirectConversationRequest request) =>
      _client.invoke<$0.Conversation>(
          ctx, 'ChatService', 'CreateDirectConversation', request, $0.Conversation());

  /// CreateGroup makes a group owned by the caller. Creating with the same
  /// client_group_id again returns the first group.
  $async.Future<$0.Conversation> createGroup($pb.ClientContext? ctx, CreateGroupRequest request) =>
      _client.invoke<$0.Conversation>(
          ctx, 'ChatService', 'CreateGroup', request, $0.Conversation());
  $async.Future<$0.Conversation> getConversation(
          $pb.ClientContext? ctx, GetConversationRequest request) =>
      _client.invoke<$0.Conversation>(
          ctx, 'ChatService', 'GetConversation', request, $0.Conversation());

  /// ListConversations lists the caller's conversations, most recently
  /// active first, without those they hid.
  $async.Future<ListConversationsResponse> listConversations(
          $pb.ClientContext? ctx, ListConversationsRequest request) =>
      _client.invoke<ListConversationsResponse>(
          ctx, 'ChatService', 'ListConversations', request, ListConversationsResponse());

  /// UpdateGroup renames a group or changes its picture. Owners and admins.
  $async.Future<$0.Conversation> updateGroup($pb.ClientContext? ctx, UpdateGroupRequest request) =>
      _client.invoke<$0.Conversation>(
          ctx, 'ChatService', 'UpdateGroup', request, $0.Conversation());

  /// DisbandGroup deletes a group with its messages. The owner only.
  $async.Future<DisbandGroupResponse> disbandGroup(
          $pb.ClientContext? ctx, DisbandGroupRequest request) =>
      _client.invoke<DisbandGroupResponse>(
          ctx, 'ChatService', 'DisbandGroup', request, DisbandGroupResponse());

  /// HideConversation takes a conversation off the caller's list until its
  /// next message, or until UnhideConversation.
  $async.Future<HideConversationResponse> hideConversation(
          $pb.ClientContext? ctx, HideConversationRequest request) =>
      _client.invoke<HideConversationResponse>(
          ctx, 'ChatService', 'HideConversation', request, HideConversationResponse());

  /// UnhideConversation puts a conversation that the caller hid back on their
  /// list, where it was, on all their devices. One that is not hidden stays as
  /// it is. Also over pier.
  $async.Future<UnhideConversationResponse> unhideConversation(
          $pb.ClientContext? ctx, UnhideConversationRequest request) =>
      _client.invoke<UnhideConversationResponse>(
          ctx, 'ChatService', 'UnhideConversation', request, UnhideConversationResponse());

  /// SetMuted turns push notifications of a conversation off or on for the
  /// caller.
  $async.Future<SetMutedResponse> setMuted($pb.ClientContext? ctx, SetMutedRequest request) =>
      _client.invoke<SetMutedResponse>(ctx, 'ChatService', 'SetMuted', request, SetMutedResponse());

  /// SetPinned pins a conversation to the top of the caller's list, in
  /// ListConversations with order PINNED_FIRST, or unpins it. Pinning again
  /// keeps the first pin time. Also over pier.
  $async.Future<SetPinnedResponse> setPinned($pb.ClientContext? ctx, SetPinnedRequest request) =>
      _client.invoke<SetPinnedResponse>(
          ctx, 'ChatService', 'SetPinned', request, SetPinnedResponse());
  $async.Future<ListMembersResponse> listMembers(
          $pb.ClientContext? ctx, ListMembersRequest request) =>
      _client.invoke<ListMembersResponse>(
          ctx, 'ChatService', 'ListMembers', request, ListMembersResponse());

  /// AddMembers adds users to a group. Owners and admins, or any member
  /// when the app lets members add.
  $async.Future<AddMembersResponse> addMembers($pb.ClientContext? ctx, AddMembersRequest request) =>
      _client.invoke<AddMembersResponse>(
          ctx, 'ChatService', 'AddMembers', request, AddMembersResponse());

  /// RemoveMember removes another member from a group. The owner removes
  /// anyone; admins remove members.
  $async.Future<RemoveMemberResponse> removeMember(
          $pb.ClientContext? ctx, RemoveMemberRequest request) =>
      _client.invoke<RemoveMemberResponse>(
          ctx, 'ChatService', 'RemoveMember', request, RemoveMemberResponse());

  /// LeaveConversation takes the caller out of a group. An owner who leaves
  /// hands the group to the longest-standing admin, or member; the last
  /// member to leave disbands it.
  $async.Future<LeaveConversationResponse> leaveConversation(
          $pb.ClientContext? ctx, LeaveConversationRequest request) =>
      _client.invoke<LeaveConversationResponse>(
          ctx, 'ChatService', 'LeaveConversation', request, LeaveConversationResponse());

  /// SetMemberRole makes a member an admin or a plain member. The owner
  /// only.
  $async.Future<SetMemberRoleResponse> setMemberRole(
          $pb.ClientContext? ctx, SetMemberRoleRequest request) =>
      _client.invoke<SetMemberRoleResponse>(
          ctx, 'ChatService', 'SetMemberRole', request, SetMemberRoleResponse());

  /// TransferOwnership hands a group to another member, and makes the
  /// caller an admin. The owner only.
  $async.Future<TransferOwnershipResponse> transferOwnership(
          $pb.ClientContext? ctx, TransferOwnershipRequest request) =>
      _client.invoke<TransferOwnershipResponse>(
          ctx, 'ChatService', 'TransferOwnership', request, TransferOwnershipResponse());

  /// SetMemberSilence silences a member of a group until a time, or lets
  /// them speak again with clear. The owner silences admins and members,
  /// admins silence members. A silenced member still reads, recalls their
  /// own messages, marks read and leaves. Also over pier.
  $async.Future<SetMemberSilenceResponse> setMemberSilence(
          $pb.ClientContext? ctx, SetMemberSilenceRequest request) =>
      _client.invoke<SetMemberSilenceResponse>(
          ctx, 'ChatService', 'SetMemberSilence', request, SetMemberSilenceResponse());

  /// SetGroupSilence leaves speaking in a group to its owner and admins, or
  /// lets every member speak again. The owner only. Also over pier.
  $async.Future<$0.Conversation> setGroupSilence(
          $pb.ClientContext? ctx, SetGroupSilenceRequest request) =>
      _client.invoke<$0.Conversation>(
          ctx, 'ChatService', 'SetGroupSilence', request, $0.Conversation());

  /// CreateUpload presigns an upload of an attachment to object storage.
  $async.Future<CreateUploadResponse> createUpload(
          $pb.ClientContext? ctx, CreateUploadRequest request) =>
      _client.invoke<CreateUploadResponse>(
          ctx, 'ChatService', 'CreateUpload', request, CreateUploadResponse());

  /// GetDownloadURL presigns a download of an attachment of a conversation
  /// the caller is in.
  $async.Future<GetDownloadURLResponse> getDownloadURL(
          $pb.ClientContext? ctx, GetDownloadURLRequest request) =>
      _client.invoke<GetDownloadURLResponse>(
          ctx, 'ChatService', 'GetDownloadURL', request, GetDownloadURLResponse());

  /// StartStream starts a text message that the caller writes a piece at a
  /// time, such as an agent's answer, which the members' connected devices
  /// watch grow. It takes no seq until FinishStream posts it. Starting again
  /// with the same client_msg_id returns the same stream. It is a send: the
  /// caller must be a member who may speak, and it counts against the send
  /// rate. Also over pier.
  $async.Future<StartStreamResponse> startStream(
          $pb.ClientContext? ctx, StartStreamRequest request) =>
      _client.invoke<StartStreamResponse>(
          ctx, 'ChatService', 'StartStream', request, StartStreamResponse());

  /// AppendStream adds a piece to the end of the caller's stream. Pieces are
  /// numbered 0, 1, 2, ...: an index below the stream's next_index is a
  /// retry, which changes nothing, and one above it fails with
  /// LARK_STREAM_OUT_OF_ORDER, so pieces are kept in order once each. Also
  /// over pier.
  $async.Future<AppendStreamResponse> appendStream(
          $pb.ClientContext? ctx, AppendStreamRequest request) =>
      _client.invoke<AppendStreamResponse>(
          ctx, 'ChatService', 'AppendStream', request, AppendStreamResponse());

  /// FinishStream posts the stream's text as an ordinary TEXT message, with
  /// the client_msg_id, mentions and reply it started with, and ends it.
  /// Finishing again returns the message. Also over pier.
  $async.Future<FinishStreamResponse> finishStream(
          $pb.ClientContext? ctx, FinishStreamRequest request) =>
      _client.invoke<FinishStreamResponse>(
          ctx, 'ChatService', 'FinishStream', request, FinishStreamResponse());

  /// AbortStream ends the caller's stream without a message. Also over pier.
  $async.Future<$0.Stream> abortStream($pb.ClientContext? ctx, AbortStreamRequest request) =>
      _client.invoke<$0.Stream>(ctx, 'ChatService', 'AbortStream', request, $0.Stream());

  /// ListStreams returns the streams of a conversation that are being
  /// written, with their text so far, for a device that connects or comes
  /// back mid-stream. Also over pier.
  $async.Future<ListStreamsResponse> listStreams(
          $pb.ClientContext? ctx, ListStreamsRequest request) =>
      _client.invoke<ListStreamsResponse>(
          ctx, 'ChatService', 'ListStreams', request, ListStreamsResponse());

  /// GetStream returns a stream of a conversation, active or ended for up
  /// to streams.retention, such as to fill a gap in its deltas. Also over
  /// pier.
  $async.Future<$0.Stream> getStream($pb.ClientContext? ctx, GetStreamRequest request) =>
      _client.invoke<$0.Stream>(ctx, 'ChatService', 'GetStream', request, $0.Stream());
}

const $core.bool _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
