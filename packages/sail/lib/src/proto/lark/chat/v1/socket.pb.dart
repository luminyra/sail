// This is a generated file - do not edit.
//
// Generated from lark/chat/v1/socket.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;
import 'package:protobuf/well_known_types/google/protobuf/timestamp.pb.dart' as $1;

import 'resources.pb.dart' as $0;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'socket.pbenum.dart';

/// MessagePush is the payload of COMMAND_MESSAGE_PUSH.
class MessagePush extends $pb.GeneratedMessage {
  factory MessagePush({
    $0.Message? message,
    $0.ConversationType? conversationType,
  }) {
    final result = MessagePush._();
    if (message != null) result.message = message;
    if (conversationType != null) result.conversationType = conversationType;
    return result;
  }

  MessagePush._();

  factory MessagePush.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MessagePush()..mergeFromBuffer(data, registry);
  factory MessagePush.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MessagePush()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'MessagePush',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: MessagePush.$_createMessage)
    ..aOM<$0.Message>(1, _omitFieldNames ? '' : 'message', subBuilder: $0.Message.$_createMessage)
    ..aE<$0.ConversationType>(2, _omitFieldNames ? '' : 'conversationType',
        enumValues: $0.ConversationType.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MessagePush clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MessagePush copyWith(void Function(MessagePush) updates) =>
      super.copyWith((message) => updates(message as MessagePush)) as MessagePush;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MessagePush() / MessagePush.new instead')
  static MessagePush create() => MessagePush._();
  static $pb.GeneratedMessage $_createMessage() => MessagePush._();
  @$core.override
  MessagePush createEmptyInstance() => MessagePush._();
  @$core.pragma('dart2js:noInline')
  static MessagePush getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MessagePush>(MessagePush.$_createMessage);
  static MessagePush? _defaultInstance;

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

  /// The conversation's type and member count, so that a client that does
  /// not know the conversation yet can show it before syncing.
  @$pb.TagNumber(2)
  $0.ConversationType get conversationType => $_getN(1);
  @$pb.TagNumber(2)
  set conversationType($0.ConversationType value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasConversationType() => $_has(1);
  @$pb.TagNumber(2)
  void clearConversationType() => $_clearField(2);
}

/// ConversationNotice is the payload of COMMAND_CONVERSATION_NOTICE, sent to
/// the members of groups larger than delivery.full_push_limit instead of the
/// messages: pull from your last seq up to max_seq.
class ConversationNotice extends $pb.GeneratedMessage {
  factory ConversationNotice({
    $fixnum.Int64? conversationId,
    $fixnum.Int64? maxSeq,
    $core.String? senderId,
  }) {
    final result = ConversationNotice._();
    if (conversationId != null) result.conversationId = conversationId;
    if (maxSeq != null) result.maxSeq = maxSeq;
    if (senderId != null) result.senderId = senderId;
    return result;
  }

  ConversationNotice._();

  factory ConversationNotice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ConversationNotice()..mergeFromBuffer(data, registry);
  factory ConversationNotice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ConversationNotice()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ConversationNotice',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: ConversationNotice.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..aInt64(2, _omitFieldNames ? '' : 'maxSeq')
    ..aOS(3, _omitFieldNames ? '' : 'senderId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConversationNotice clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConversationNotice copyWith(void Function(ConversationNotice) updates) =>
      super.copyWith((message) => updates(message as ConversationNotice)) as ConversationNotice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ConversationNotice() / ConversationNotice.new instead')
  static ConversationNotice create() => ConversationNotice._();
  static $pb.GeneratedMessage $_createMessage() => ConversationNotice._();
  @$core.override
  ConversationNotice createEmptyInstance() => ConversationNotice._();
  @$core.pragma('dart2js:noInline')
  static ConversationNotice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ConversationNotice>(ConversationNotice.$_createMessage);
  static ConversationNotice? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get maxSeq => $_getI64(1);
  @$pb.TagNumber(2)
  set maxSeq($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMaxSeq() => $_has(1);
  @$pb.TagNumber(2)
  void clearMaxSeq() => $_clearField(2);

  /// The sender of the newest message, for an "x is talking" hint.
  @$pb.TagNumber(3)
  $core.String get senderId => $_getSZ(2);
  @$pb.TagNumber(3)
  set senderId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSenderId() => $_has(2);
  @$pb.TagNumber(3)
  void clearSenderId() => $_clearField(3);
}

/// ReadReceipt is the payload of COMMAND_READ_RECEIPT.
class ReadReceipt extends $pb.GeneratedMessage {
  factory ReadReceipt({
    $fixnum.Int64? conversationId,
    $core.String? userId,
    $fixnum.Int64? readSeq,
    $1.Timestamp? readTime,
  }) {
    final result = ReadReceipt._();
    if (conversationId != null) result.conversationId = conversationId;
    if (userId != null) result.userId = userId;
    if (readSeq != null) result.readSeq = readSeq;
    if (readTime != null) result.readTime = readTime;
    return result;
  }

  ReadReceipt._();

  factory ReadReceipt.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReadReceipt()..mergeFromBuffer(data, registry);
  factory ReadReceipt.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReadReceipt()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ReadReceipt',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: ReadReceipt.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..aOS(2, _omitFieldNames ? '' : 'userId')
    ..aInt64(3, _omitFieldNames ? '' : 'readSeq')
    ..aOM<$1.Timestamp>(4, _omitFieldNames ? '' : 'readTime',
        subBuilder: $1.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReadReceipt clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReadReceipt copyWith(void Function(ReadReceipt) updates) =>
      super.copyWith((message) => updates(message as ReadReceipt)) as ReadReceipt;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ReadReceipt() / ReadReceipt.new instead')
  static ReadReceipt create() => ReadReceipt._();
  static $pb.GeneratedMessage $_createMessage() => ReadReceipt._();
  @$core.override
  ReadReceipt createEmptyInstance() => ReadReceipt._();
  @$core.pragma('dart2js:noInline')
  static ReadReceipt getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReadReceipt>(ReadReceipt.$_createMessage);
  static ReadReceipt? _defaultInstance;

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

  @$pb.TagNumber(3)
  $fixnum.Int64 get readSeq => $_getI64(2);
  @$pb.TagNumber(3)
  set readSeq($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasReadSeq() => $_has(2);
  @$pb.TagNumber(3)
  void clearReadSeq() => $_clearField(3);

  @$pb.TagNumber(4)
  $1.Timestamp get readTime => $_getN(3);
  @$pb.TagNumber(4)
  set readTime($1.Timestamp value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasReadTime() => $_has(3);
  @$pb.TagNumber(4)
  void clearReadTime() => $_clearField(4);
  @$pb.TagNumber(4)
  $1.Timestamp ensureReadTime() => $_ensure(3);
}

/// TypingNotice is the payload of COMMAND_TYPING_NOTICE. It is not stored;
/// treat typing as over after expire_time without another notice.
class TypingNotice extends $pb.GeneratedMessage {
  factory TypingNotice({
    $fixnum.Int64? conversationId,
    $core.String? userId,
    $core.bool? typing,
    $1.Timestamp? expireTime,
  }) {
    final result = TypingNotice._();
    if (conversationId != null) result.conversationId = conversationId;
    if (userId != null) result.userId = userId;
    if (typing != null) result.typing = typing;
    if (expireTime != null) result.expireTime = expireTime;
    return result;
  }

  TypingNotice._();

  factory TypingNotice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TypingNotice()..mergeFromBuffer(data, registry);
  factory TypingNotice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TypingNotice()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'TypingNotice',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: TypingNotice.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..aOS(2, _omitFieldNames ? '' : 'userId')
    ..aOB(3, _omitFieldNames ? '' : 'typing')
    ..aOM<$1.Timestamp>(4, _omitFieldNames ? '' : 'expireTime',
        subBuilder: $1.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TypingNotice clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TypingNotice copyWith(void Function(TypingNotice) updates) =>
      super.copyWith((message) => updates(message as TypingNotice)) as TypingNotice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TypingNotice() / TypingNotice.new instead')
  static TypingNotice create() => TypingNotice._();
  static $pb.GeneratedMessage $_createMessage() => TypingNotice._();
  @$core.override
  TypingNotice createEmptyInstance() => TypingNotice._();
  @$core.pragma('dart2js:noInline')
  static TypingNotice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TypingNotice>(TypingNotice.$_createMessage);
  static TypingNotice? _defaultInstance;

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

  @$pb.TagNumber(3)
  $core.bool get typing => $_getBF(2);
  @$pb.TagNumber(3)
  set typing($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTyping() => $_has(2);
  @$pb.TagNumber(3)
  void clearTyping() => $_clearField(3);

  @$pb.TagNumber(4)
  $1.Timestamp get expireTime => $_getN(3);
  @$pb.TagNumber(4)
  set expireTime($1.Timestamp value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasExpireTime() => $_has(3);
  @$pb.TagNumber(4)
  void clearExpireTime() => $_clearField(4);
  @$pb.TagNumber(4)
  $1.Timestamp ensureExpireTime() => $_ensure(3);
}

/// ChangeNotice is the payload of COMMAND_CHANGE_NOTICE: the user's change
/// log has entries newer than the client's cursor, such as being added to a
/// conversation. Call Sync.
class ChangeNotice extends $pb.GeneratedMessage {
  factory ChangeNotice({
    $fixnum.Int64? conversationId,
    $0.ChangeType? type,
  }) {
    final result = ChangeNotice._();
    if (conversationId != null) result.conversationId = conversationId;
    if (type != null) result.type = type;
    return result;
  }

  ChangeNotice._();

  factory ChangeNotice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ChangeNotice()..mergeFromBuffer(data, registry);
  factory ChangeNotice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ChangeNotice()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ChangeNotice',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: ChangeNotice.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..aE<$0.ChangeType>(2, _omitFieldNames ? '' : 'type', enumValues: $0.ChangeType.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChangeNotice clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChangeNotice copyWith(void Function(ChangeNotice) updates) =>
      super.copyWith((message) => updates(message as ChangeNotice)) as ChangeNotice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ChangeNotice() / ChangeNotice.new instead')
  static ChangeNotice create() => ChangeNotice._();
  static $pb.GeneratedMessage $_createMessage() => ChangeNotice._();
  @$core.override
  ChangeNotice createEmptyInstance() => ChangeNotice._();
  @$core.pragma('dart2js:noInline')
  static ChangeNotice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ChangeNotice>(ChangeNotice.$_createMessage);
  static ChangeNotice? _defaultInstance;

  /// The conversation the newest change is about, as a hint.
  @$pb.TagNumber(1)
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);

  @$pb.TagNumber(2)
  $0.ChangeType get type => $_getN(1);
  @$pb.TagNumber(2)
  set type($0.ChangeType value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasType() => $_has(1);
  @$pb.TagNumber(2)
  void clearType() => $_clearField(2);
}

/// StreamDelta is the payload of COMMAND_STREAM_DELTA, sent to the members'
/// connected devices, but the appending session, in groups up to
/// delivery.full_push_limit members. It is not stored: a device that sees
/// index skip, or that connects mid-stream, reads the stream with GetStream
/// or ListStreams.
class StreamDelta extends $pb.GeneratedMessage {
  factory StreamDelta({
    $fixnum.Int64? conversationId,
    $fixnum.Int64? streamId,
    $core.String? senderId,
    $core.int? index,
    $core.String? text,
    $core.bool? replace,
    $1.Timestamp? expireTime,
  }) {
    final result = StreamDelta._();
    if (conversationId != null) result.conversationId = conversationId;
    if (streamId != null) result.streamId = streamId;
    if (senderId != null) result.senderId = senderId;
    if (index != null) result.index = index;
    if (text != null) result.text = text;
    if (replace != null) result.replace = replace;
    if (expireTime != null) result.expireTime = expireTime;
    return result;
  }

  StreamDelta._();

  factory StreamDelta.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StreamDelta()..mergeFromBuffer(data, registry);
  factory StreamDelta.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StreamDelta()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'StreamDelta',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: StreamDelta.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..aInt64(2, _omitFieldNames ? '' : 'streamId')
    ..aOS(3, _omitFieldNames ? '' : 'senderId')
    ..aI(4, _omitFieldNames ? '' : 'index')
    ..aOS(5, _omitFieldNames ? '' : 'text')
    ..aOB(6, _omitFieldNames ? '' : 'replace')
    ..aOM<$1.Timestamp>(7, _omitFieldNames ? '' : 'expireTime',
        subBuilder: $1.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StreamDelta clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StreamDelta copyWith(void Function(StreamDelta) updates) =>
      super.copyWith((message) => updates(message as StreamDelta)) as StreamDelta;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use StreamDelta() / StreamDelta.new instead')
  static StreamDelta create() => StreamDelta._();
  static $pb.GeneratedMessage $_createMessage() => StreamDelta._();
  @$core.override
  StreamDelta createEmptyInstance() => StreamDelta._();
  @$core.pragma('dart2js:noInline')
  static StreamDelta getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<StreamDelta>(StreamDelta.$_createMessage);
  static StreamDelta? _defaultInstance;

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

  @$pb.TagNumber(3)
  $core.String get senderId => $_getSZ(2);
  @$pb.TagNumber(3)
  set senderId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSenderId() => $_has(2);
  @$pb.TagNumber(3)
  void clearSenderId() => $_clearField(3);

  /// The index of the append; the stream's next_index is index + 1.
  @$pb.TagNumber(4)
  $core.int get index => $_getIZ(3);
  @$pb.TagNumber(4)
  set index($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasIndex() => $_has(3);
  @$pb.TagNumber(4)
  void clearIndex() => $_clearField(4);

  /// The piece appended, to add to the end of the text the device has, or,
  /// with replace, the whole text, which the word filter rewrote.
  @$pb.TagNumber(5)
  $core.String get text => $_getSZ(4);
  @$pb.TagNumber(5)
  set text($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasText() => $_has(4);
  @$pb.TagNumber(5)
  void clearText() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get replace => $_getBF(5);
  @$pb.TagNumber(6)
  set replace($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasReplace() => $_has(5);
  @$pb.TagNumber(6)
  void clearReplace() => $_clearField(6);

  /// When lark ends the stream unless the sender appends again.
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

/// StreamNotice is the payload of COMMAND_STREAM_NOTICE: a stream started,
/// with state ACTIVE and no text yet, or ended, FINISHED with the seq of
/// its message, which follows as a MessagePush or ConversationNotice, or
/// ABORTED, EXPIRED or REJECTED, when the device drops it.
class StreamNotice extends $pb.GeneratedMessage {
  factory StreamNotice({
    $0.Stream? stream,
  }) {
    final result = StreamNotice._();
    if (stream != null) result.stream = stream;
    return result;
  }

  StreamNotice._();

  factory StreamNotice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StreamNotice()..mergeFromBuffer(data, registry);
  factory StreamNotice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StreamNotice()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'StreamNotice',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: StreamNotice.$_createMessage)
    ..aOM<$0.Stream>(1, _omitFieldNames ? '' : 'stream', subBuilder: $0.Stream.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StreamNotice clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StreamNotice copyWith(void Function(StreamNotice) updates) =>
      super.copyWith((message) => updates(message as StreamNotice)) as StreamNotice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use StreamNotice() / StreamNotice.new instead')
  static StreamNotice create() => StreamNotice._();
  static $pb.GeneratedMessage $_createMessage() => StreamNotice._();
  @$core.override
  StreamNotice createEmptyInstance() => StreamNotice._();
  @$core.pragma('dart2js:noInline')
  static StreamNotice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<StreamNotice>(StreamNotice.$_createMessage);
  static StreamNotice? _defaultInstance;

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
}

const $core.bool _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
