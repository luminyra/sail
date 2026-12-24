// This is a generated file - do not edit.
//
// Generated from lark/chat/v1/resources.proto.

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

/// Conversation is a direct conversation or a group, as the caller sees it.
class Conversation extends $pb.GeneratedMessage {
  factory Conversation({
    $fixnum.Int64? conversationId,
    ConversationType? type,
    $core.String? name,
    $core.String? avatarKey,
    $core.String? ownerId,
    $fixnum.Int64? maxSeq,
    $core.int? memberCount,
    $0.Timestamp? createTime,
    $0.Timestamp? updateTime,
    $core.String? peerId,
    Membership? membership,
    $core.bool? silenceAll,
    ConversationSummary? summary,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? attributes,
  }) {
    final result = Conversation._();
    if (conversationId != null) result.conversationId = conversationId;
    if (type != null) result.type = type;
    if (name != null) result.name = name;
    if (avatarKey != null) result.avatarKey = avatarKey;
    if (ownerId != null) result.ownerId = ownerId;
    if (maxSeq != null) result.maxSeq = maxSeq;
    if (memberCount != null) result.memberCount = memberCount;
    if (createTime != null) result.createTime = createTime;
    if (updateTime != null) result.updateTime = updateTime;
    if (peerId != null) result.peerId = peerId;
    if (membership != null) result.membership = membership;
    if (silenceAll != null) result.silenceAll = silenceAll;
    if (summary != null) result.summary = summary;
    if (attributes != null) result.attributes.addEntries(attributes);
    return result;
  }

  Conversation._();

  factory Conversation.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Conversation()..mergeFromBuffer(data, registry);
  factory Conversation.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Conversation()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Conversation',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: Conversation.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..aE<ConversationType>(2, _omitFieldNames ? '' : 'type', enumValues: ConversationType.values)
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..aOS(4, _omitFieldNames ? '' : 'avatarKey')
    ..aOS(5, _omitFieldNames ? '' : 'ownerId')
    ..aInt64(6, _omitFieldNames ? '' : 'maxSeq')
    ..aI(7, _omitFieldNames ? '' : 'memberCount')
    ..aOM<$0.Timestamp>(8, _omitFieldNames ? '' : 'createTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOM<$0.Timestamp>(9, _omitFieldNames ? '' : 'updateTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOS(10, _omitFieldNames ? '' : 'peerId')
    ..aOM<Membership>(11, _omitFieldNames ? '' : 'membership',
        subBuilder: Membership.$_createMessage)
    ..aOB(12, _omitFieldNames ? '' : 'silenceAll')
    ..aOM<ConversationSummary>(13, _omitFieldNames ? '' : 'summary',
        subBuilder: ConversationSummary.$_createMessage)
    ..m<$core.String, $core.String>(14, _omitFieldNames ? '' : 'attributes',
        entryClassName: 'Conversation.AttributesEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('lark.chat.v1'))
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Conversation clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Conversation copyWith(void Function(Conversation) updates) =>
      super.copyWith((message) => updates(message as Conversation)) as Conversation;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Conversation() / Conversation.new instead')
  static Conversation create() => Conversation._();
  static $pb.GeneratedMessage $_createMessage() => Conversation._();
  @$core.override
  Conversation createEmptyInstance() => Conversation._();
  @$core.pragma('dart2js:noInline')
  static Conversation getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Conversation>(Conversation.$_createMessage);
  static Conversation? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get conversationId => $_getI64(0);
  @$pb.TagNumber(1)
  set conversationId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConversationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConversationId() => $_clearField(1);

  @$pb.TagNumber(2)
  ConversationType get type => $_getN(1);
  @$pb.TagNumber(2)
  set type(ConversationType value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasType() => $_has(1);
  @$pb.TagNumber(2)
  void clearType() => $_clearField(2);

  /// The group's name; empty for direct conversations.
  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => $_clearField(3);

  /// The object key of the group's picture, from CreateUpload.
  @$pb.TagNumber(4)
  $core.String get avatarKey => $_getSZ(3);
  @$pb.TagNumber(4)
  set avatarKey($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAvatarKey() => $_has(3);
  @$pb.TagNumber(4)
  void clearAvatarKey() => $_clearField(4);

  /// The group's owner; empty for direct conversations.
  @$pb.TagNumber(5)
  $core.String get ownerId => $_getSZ(4);
  @$pb.TagNumber(5)
  set ownerId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasOwnerId() => $_has(4);
  @$pb.TagNumber(5)
  void clearOwnerId() => $_clearField(5);

  /// The highest sequence number in the conversation.
  @$pb.TagNumber(6)
  $fixnum.Int64 get maxSeq => $_getI64(5);
  @$pb.TagNumber(6)
  set maxSeq($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasMaxSeq() => $_has(5);
  @$pb.TagNumber(6)
  void clearMaxSeq() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get memberCount => $_getIZ(6);
  @$pb.TagNumber(7)
  set memberCount($core.int value) => $_setSignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasMemberCount() => $_has(6);
  @$pb.TagNumber(7)
  void clearMemberCount() => $_clearField(7);

  @$pb.TagNumber(8)
  $0.Timestamp get createTime => $_getN(7);
  @$pb.TagNumber(8)
  set createTime($0.Timestamp value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasCreateTime() => $_has(7);
  @$pb.TagNumber(8)
  void clearCreateTime() => $_clearField(8);
  @$pb.TagNumber(8)
  $0.Timestamp ensureCreateTime() => $_ensure(7);

  /// When a message, or a change to the name, picture or members, last
  /// happened.
  @$pb.TagNumber(9)
  $0.Timestamp get updateTime => $_getN(8);
  @$pb.TagNumber(9)
  set updateTime($0.Timestamp value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasUpdateTime() => $_has(8);
  @$pb.TagNumber(9)
  void clearUpdateTime() => $_clearField(9);
  @$pb.TagNumber(9)
  $0.Timestamp ensureUpdateTime() => $_ensure(8);

  /// The other user of a direct conversation.
  @$pb.TagNumber(10)
  $core.String get peerId => $_getSZ(9);
  @$pb.TagNumber(10)
  set peerId($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasPeerId() => $_has(9);
  @$pb.TagNumber(10)
  void clearPeerId() => $_clearField(10);

  /// The caller's membership.
  @$pb.TagNumber(11)
  Membership get membership => $_getN(10);
  @$pb.TagNumber(11)
  set membership(Membership value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasMembership() => $_has(10);
  @$pb.TagNumber(11)
  void clearMembership() => $_clearField(11);
  @$pb.TagNumber(11)
  Membership ensureMembership() => $_ensure(10);

  /// Only the owner and admins of the group may speak, unless silenced
  /// themselves.
  @$pb.TagNumber(12)
  $core.bool get silenceAll => $_getBF(11);
  @$pb.TagNumber(12)
  set silenceAll($core.bool value) => $_setBool(11, value);
  @$pb.TagNumber(12)
  $core.bool hasSilenceAll() => $_has(11);
  @$pb.TagNumber(12)
  void clearSilenceAll() => $_clearField(12);

  /// What the caller's list shows of it; set only when asked for with
  /// include_summary.
  @$pb.TagNumber(13)
  ConversationSummary get summary => $_getN(12);
  @$pb.TagNumber(13)
  set summary(ConversationSummary value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasSummary() => $_has(12);
  @$pb.TagNumber(13)
  void clearSummary() => $_clearField(13);
  @$pb.TagNumber(13)
  ConversationSummary ensureSummary() => $_ensure(12);

  /// The app backend's metadata of the conversation, such as agent=helper,
  /// which AdminService.CreateGroup and SetConversationAttributes set.
  /// Members read them; an ATTRIBUTES_CHANGED system message tells of each
  /// change.
  @$pb.TagNumber(14)
  $pb.PbMap<$core.String, $core.String> get attributes => $_getMap(13);
}

/// ConversationSummary is what a list of conversations shows of one, as
/// the caller sees it: nothing from before they joined or what they
/// cleared.
class ConversationSummary extends $pb.GeneratedMessage {
  factory ConversationSummary({
    MessagePreview? lastMessage,
    $fixnum.Int64? unreadMentionCount,
    $fixnum.Int64? firstUnreadMentionSeq,
  }) {
    final result = ConversationSummary._();
    if (lastMessage != null) result.lastMessage = lastMessage;
    if (unreadMentionCount != null) result.unreadMentionCount = unreadMentionCount;
    if (firstUnreadMentionSeq != null) result.firstUnreadMentionSeq = firstUnreadMentionSeq;
    return result;
  }

  ConversationSummary._();

  factory ConversationSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ConversationSummary()..mergeFromBuffer(data, registry);
  factory ConversationSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ConversationSummary()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ConversationSummary',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: ConversationSummary.$_createMessage)
    ..aOM<MessagePreview>(1, _omitFieldNames ? '' : 'lastMessage',
        subBuilder: MessagePreview.$_createMessage)
    ..aInt64(2, _omitFieldNames ? '' : 'unreadMentionCount')
    ..aInt64(3, _omitFieldNames ? '' : 'firstUnreadMentionSeq')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConversationSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConversationSummary copyWith(void Function(ConversationSummary) updates) =>
      super.copyWith((message) => updates(message as ConversationSummary)) as ConversationSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ConversationSummary() / ConversationSummary.new instead')
  static ConversationSummary create() => ConversationSummary._();
  static $pb.GeneratedMessage $_createMessage() => ConversationSummary._();
  @$core.override
  ConversationSummary createEmptyInstance() => ConversationSummary._();
  @$core.pragma('dart2js:noInline')
  static ConversationSummary getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ConversationSummary>(ConversationSummary.$_createMessage);
  static ConversationSummary? _defaultInstance;

  /// The newest message of TEXT to CUSTOM kinds that nobody recalled, as
  /// edited; unset when there is none.
  @$pb.TagNumber(1)
  MessagePreview get lastMessage => $_getN(0);
  @$pb.TagNumber(1)
  set lastMessage(MessagePreview value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasLastMessage() => $_has(0);
  @$pb.TagNumber(1)
  void clearLastMessage() => $_clearField(1);
  @$pb.TagNumber(1)
  MessagePreview ensureLastMessage() => $_ensure(0);

  /// Unread messages of others that mention the caller, by ID or all at
  /// once, each counted once.
  @$pb.TagNumber(2)
  $fixnum.Int64 get unreadMentionCount => $_getI64(1);
  @$pb.TagNumber(2)
  set unreadMentionCount($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUnreadMentionCount() => $_has(1);
  @$pb.TagNumber(2)
  void clearUnreadMentionCount() => $_clearField(2);

  /// The seq of the first of them, to jump to; 0 when there are none.
  @$pb.TagNumber(3)
  $fixnum.Int64 get firstUnreadMentionSeq => $_getI64(2);
  @$pb.TagNumber(3)
  set firstUnreadMentionSeq($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFirstUnreadMentionSeq() => $_has(2);
  @$pb.TagNumber(3)
  void clearFirstUnreadMentionSeq() => $_clearField(3);
}

/// MessagePreview is a line to show of a message: its text, an
/// attachment's caption or name, or a custom message's fallback text, cut
/// to 200 characters. Attachment keys and custom data are left out.
class MessagePreview extends $pb.GeneratedMessage {
  factory MessagePreview({
    $fixnum.Int64? seq,
    $core.String? senderId,
    MessageKind? kind,
    $core.String? text,
    $0.Timestamp? createTime,
    $core.bool? edited,
  }) {
    final result = MessagePreview._();
    if (seq != null) result.seq = seq;
    if (senderId != null) result.senderId = senderId;
    if (kind != null) result.kind = kind;
    if (text != null) result.text = text;
    if (createTime != null) result.createTime = createTime;
    if (edited != null) result.edited = edited;
    return result;
  }

  MessagePreview._();

  factory MessagePreview.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MessagePreview()..mergeFromBuffer(data, registry);
  factory MessagePreview.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MessagePreview()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'MessagePreview',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: MessagePreview.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'seq')
    ..aOS(2, _omitFieldNames ? '' : 'senderId')
    ..aE<MessageKind>(3, _omitFieldNames ? '' : 'kind', enumValues: MessageKind.values)
    ..aOS(4, _omitFieldNames ? '' : 'text')
    ..aOM<$0.Timestamp>(5, _omitFieldNames ? '' : 'createTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOB(6, _omitFieldNames ? '' : 'edited')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MessagePreview clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MessagePreview copyWith(void Function(MessagePreview) updates) =>
      super.copyWith((message) => updates(message as MessagePreview)) as MessagePreview;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MessagePreview() / MessagePreview.new instead')
  static MessagePreview create() => MessagePreview._();
  static $pb.GeneratedMessage $_createMessage() => MessagePreview._();
  @$core.override
  MessagePreview createEmptyInstance() => MessagePreview._();
  @$core.pragma('dart2js:noInline')
  static MessagePreview getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MessagePreview>(MessagePreview.$_createMessage);
  static MessagePreview? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get seq => $_getI64(0);
  @$pb.TagNumber(1)
  set seq($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSeq() => $_has(0);
  @$pb.TagNumber(1)
  void clearSeq() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get senderId => $_getSZ(1);
  @$pb.TagNumber(2)
  set senderId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSenderId() => $_has(1);
  @$pb.TagNumber(2)
  void clearSenderId() => $_clearField(2);

  @$pb.TagNumber(3)
  MessageKind get kind => $_getN(2);
  @$pb.TagNumber(3)
  set kind(MessageKind value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasKind() => $_has(2);
  @$pb.TagNumber(3)
  void clearKind() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get text => $_getSZ(3);
  @$pb.TagNumber(4)
  set text($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasText() => $_has(3);
  @$pb.TagNumber(4)
  void clearText() => $_clearField(4);

  @$pb.TagNumber(5)
  $0.Timestamp get createTime => $_getN(4);
  @$pb.TagNumber(5)
  set createTime($0.Timestamp value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasCreateTime() => $_has(4);
  @$pb.TagNumber(5)
  void clearCreateTime() => $_clearField(5);
  @$pb.TagNumber(5)
  $0.Timestamp ensureCreateTime() => $_ensure(4);

  @$pb.TagNumber(6)
  $core.bool get edited => $_getBF(5);
  @$pb.TagNumber(6)
  set edited($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasEdited() => $_has(5);
  @$pb.TagNumber(6)
  void clearEdited() => $_clearField(6);
}

/// Membership is one user's own state in a conversation.
class Membership extends $pb.GeneratedMessage {
  factory Membership({
    Role? role,
    $fixnum.Int64? readSeq,
    $fixnum.Int64? unreadCount,
    $core.bool? muted,
    $fixnum.Int64? joinSeq,
    $core.bool? hidden,
    $0.Timestamp? joinTime,
    $0.Timestamp? silenceUntil,
    $fixnum.Int64? clearedThrough,
    $0.Timestamp? pinTime,
    $core.bool? markedUnread,
  }) {
    final result = Membership._();
    if (role != null) result.role = role;
    if (readSeq != null) result.readSeq = readSeq;
    if (unreadCount != null) result.unreadCount = unreadCount;
    if (muted != null) result.muted = muted;
    if (joinSeq != null) result.joinSeq = joinSeq;
    if (hidden != null) result.hidden = hidden;
    if (joinTime != null) result.joinTime = joinTime;
    if (silenceUntil != null) result.silenceUntil = silenceUntil;
    if (clearedThrough != null) result.clearedThrough = clearedThrough;
    if (pinTime != null) result.pinTime = pinTime;
    if (markedUnread != null) result.markedUnread = markedUnread;
    return result;
  }

  Membership._();

  factory Membership.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Membership()..mergeFromBuffer(data, registry);
  factory Membership.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Membership()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Membership',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: Membership.$_createMessage)
    ..aE<Role>(1, _omitFieldNames ? '' : 'role', enumValues: Role.values)
    ..aInt64(2, _omitFieldNames ? '' : 'readSeq')
    ..aInt64(3, _omitFieldNames ? '' : 'unreadCount')
    ..aOB(4, _omitFieldNames ? '' : 'muted')
    ..aInt64(5, _omitFieldNames ? '' : 'joinSeq')
    ..aOB(6, _omitFieldNames ? '' : 'hidden')
    ..aOM<$0.Timestamp>(7, _omitFieldNames ? '' : 'joinTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOM<$0.Timestamp>(8, _omitFieldNames ? '' : 'silenceUntil',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aInt64(9, _omitFieldNames ? '' : 'clearedThrough')
    ..aOM<$0.Timestamp>(10, _omitFieldNames ? '' : 'pinTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOB(11, _omitFieldNames ? '' : 'markedUnread')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Membership clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Membership copyWith(void Function(Membership) updates) =>
      super.copyWith((message) => updates(message as Membership)) as Membership;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Membership() / Membership.new instead')
  static Membership create() => Membership._();
  static $pb.GeneratedMessage $_createMessage() => Membership._();
  @$core.override
  Membership createEmptyInstance() => Membership._();
  @$core.pragma('dart2js:noInline')
  static Membership getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Membership>(Membership.$_createMessage);
  static Membership? _defaultInstance;

  @$pb.TagNumber(1)
  Role get role => $_getN(0);
  @$pb.TagNumber(1)
  set role(Role value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRole() => $_has(0);
  @$pb.TagNumber(1)
  void clearRole() => $_clearField(1);

  /// The highest sequence number the user has read, on any device.
  @$pb.TagNumber(2)
  $fixnum.Int64 get readSeq => $_getI64(1);
  @$pb.TagNumber(2)
  set readSeq($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasReadSeq() => $_has(1);
  @$pb.TagNumber(2)
  void clearReadSeq() => $_clearField(2);

  /// Messages of TEXT to CUSTOM kinds from others after read_seq.
  @$pb.TagNumber(3)
  $fixnum.Int64 get unreadCount => $_getI64(2);
  @$pb.TagNumber(3)
  set unreadCount($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUnreadCount() => $_has(2);
  @$pb.TagNumber(3)
  void clearUnreadCount() => $_clearField(3);

  /// No push notifications for this conversation.
  @$pb.TagNumber(4)
  $core.bool get muted => $_getBF(3);
  @$pb.TagNumber(4)
  set muted($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMuted() => $_has(3);
  @$pb.TagNumber(4)
  void clearMuted() => $_clearField(4);

  /// The first sequence number the user may read: messages before they
  /// joined a group stay hidden.
  @$pb.TagNumber(5)
  $fixnum.Int64 get joinSeq => $_getI64(4);
  @$pb.TagNumber(5)
  set joinSeq($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasJoinSeq() => $_has(4);
  @$pb.TagNumber(5)
  void clearJoinSeq() => $_clearField(5);

  /// The user hid the conversation from their list; the next message, or
  /// UnhideConversation, shows it again.
  @$pb.TagNumber(6)
  $core.bool get hidden => $_getBF(5);
  @$pb.TagNumber(6)
  set hidden($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasHidden() => $_has(5);
  @$pb.TagNumber(6)
  void clearHidden() => $_clearField(6);

  @$pb.TagNumber(7)
  $0.Timestamp get joinTime => $_getN(6);
  @$pb.TagNumber(7)
  set joinTime($0.Timestamp value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasJoinTime() => $_has(6);
  @$pb.TagNumber(7)
  void clearJoinTime() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.Timestamp ensureJoinTime() => $_ensure(6);

  /// The user may not speak in the group until then. Unset, or past, when
  /// they may.
  @$pb.TagNumber(8)
  $0.Timestamp get silenceUntil => $_getN(7);
  @$pb.TagNumber(8)
  set silenceUntil($0.Timestamp value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasSilenceUntil() => $_has(7);
  @$pb.TagNumber(8)
  void clearSilenceUntil() => $_clearField(8);
  @$pb.TagNumber(8)
  $0.Timestamp ensureSilenceUntil() => $_ensure(7);

  /// The last sequence number the user cleared from their own history, 0
  /// for none. The user reads from max(join_seq, cleared_through + 1).
  @$pb.TagNumber(9)
  $fixnum.Int64 get clearedThrough => $_getI64(8);
  @$pb.TagNumber(9)
  set clearedThrough($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(9)
  $core.bool hasClearedThrough() => $_has(8);
  @$pb.TagNumber(9)
  void clearClearedThrough() => $_clearField(9);

  /// When the user pinned the conversation; unset when it is not pinned.
  @$pb.TagNumber(10)
  $0.Timestamp get pinTime => $_getN(9);
  @$pb.TagNumber(10)
  set pinTime($0.Timestamp value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasPinTime() => $_has(9);
  @$pb.TagNumber(10)
  void clearPinTime() => $_clearField(10);
  @$pb.TagNumber(10)
  $0.Timestamp ensurePinTime() => $_ensure(9);

  /// The user marked the conversation unread, with MarkUnread. Clients show
  /// it as unread even with unread_count 0, which stays the count of
  /// messages.
  @$pb.TagNumber(11)
  $core.bool get markedUnread => $_getBF(10);
  @$pb.TagNumber(11)
  set markedUnread($core.bool value) => $_setBool(10, value);
  @$pb.TagNumber(11)
  $core.bool hasMarkedUnread() => $_has(10);
  @$pb.TagNumber(11)
  void clearMarkedUnread() => $_clearField(11);
}

/// Member is a member as the other members see them.
class Member extends $pb.GeneratedMessage {
  factory Member({
    $core.String? userId,
    Role? role,
    $0.Timestamp? joinTime,
    $0.Timestamp? silenceUntil,
  }) {
    final result = Member._();
    if (userId != null) result.userId = userId;
    if (role != null) result.role = role;
    if (joinTime != null) result.joinTime = joinTime;
    if (silenceUntil != null) result.silenceUntil = silenceUntil;
    return result;
  }

  Member._();

  factory Member.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Member()..mergeFromBuffer(data, registry);
  factory Member.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Member()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Member',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: Member.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'userId')
    ..aE<Role>(2, _omitFieldNames ? '' : 'role', enumValues: Role.values)
    ..aOM<$0.Timestamp>(3, _omitFieldNames ? '' : 'joinTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOM<$0.Timestamp>(4, _omitFieldNames ? '' : 'silenceUntil',
        subBuilder: $0.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Member clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Member copyWith(void Function(Member) updates) =>
      super.copyWith((message) => updates(message as Member)) as Member;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Member() / Member.new instead')
  static Member create() => Member._();
  static $pb.GeneratedMessage $_createMessage() => Member._();
  @$core.override
  Member createEmptyInstance() => Member._();
  @$core.pragma('dart2js:noInline')
  static Member getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Member>(Member.$_createMessage);
  static Member? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get userId => $_getSZ(0);
  @$pb.TagNumber(1)
  set userId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUserId() => $_has(0);
  @$pb.TagNumber(1)
  void clearUserId() => $_clearField(1);

  @$pb.TagNumber(2)
  Role get role => $_getN(1);
  @$pb.TagNumber(2)
  set role(Role value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasRole() => $_has(1);
  @$pb.TagNumber(2)
  void clearRole() => $_clearField(2);

  @$pb.TagNumber(3)
  $0.Timestamp get joinTime => $_getN(2);
  @$pb.TagNumber(3)
  set joinTime($0.Timestamp value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasJoinTime() => $_has(2);
  @$pb.TagNumber(3)
  void clearJoinTime() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.Timestamp ensureJoinTime() => $_ensure(2);

  /// Until when the member is silenced, shown to the owner, the admins and
  /// the member alone.
  @$pb.TagNumber(4)
  $0.Timestamp get silenceUntil => $_getN(3);
  @$pb.TagNumber(4)
  set silenceUntil($0.Timestamp value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasSilenceUntil() => $_has(3);
  @$pb.TagNumber(4)
  void clearSilenceUntil() => $_clearField(4);
  @$pb.TagNumber(4)
  $0.Timestamp ensureSilenceUntil() => $_ensure(3);
}

/// Attachment is a file uploaded with CreateUpload.
class Attachment extends $pb.GeneratedMessage {
  factory Attachment({
    $core.String? key,
    $core.String? contentType,
    $fixnum.Int64? size,
    $core.String? name,
    $core.int? width,
    $core.int? height,
    $core.int? durationMs,
    $core.String? thumbnailKey,
    $core.String? caption,
  }) {
    final result = Attachment._();
    if (key != null) result.key = key;
    if (contentType != null) result.contentType = contentType;
    if (size != null) result.size = size;
    if (name != null) result.name = name;
    if (width != null) result.width = width;
    if (height != null) result.height = height;
    if (durationMs != null) result.durationMs = durationMs;
    if (thumbnailKey != null) result.thumbnailKey = thumbnailKey;
    if (caption != null) result.caption = caption;
    return result;
  }

  Attachment._();

  factory Attachment.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Attachment()..mergeFromBuffer(data, registry);
  factory Attachment.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Attachment()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Attachment',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: Attachment.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'key')
    ..aOS(2, _omitFieldNames ? '' : 'contentType')
    ..aInt64(3, _omitFieldNames ? '' : 'size')
    ..aOS(4, _omitFieldNames ? '' : 'name')
    ..aI(5, _omitFieldNames ? '' : 'width')
    ..aI(6, _omitFieldNames ? '' : 'height')
    ..aI(7, _omitFieldNames ? '' : 'durationMs')
    ..aOS(8, _omitFieldNames ? '' : 'thumbnailKey')
    ..aOS(9, _omitFieldNames ? '' : 'caption')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Attachment clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Attachment copyWith(void Function(Attachment) updates) =>
      super.copyWith((message) => updates(message as Attachment)) as Attachment;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Attachment() / Attachment.new instead')
  static Attachment create() => Attachment._();
  static $pb.GeneratedMessage $_createMessage() => Attachment._();
  @$core.override
  Attachment createEmptyInstance() => Attachment._();
  @$core.pragma('dart2js:noInline')
  static Attachment getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Attachment>(Attachment.$_createMessage);
  static Attachment? _defaultInstance;

  /// The object key that CreateUpload returned.
  @$pb.TagNumber(1)
  $core.String get key => $_getSZ(0);
  @$pb.TagNumber(1)
  set key($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearKey() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get contentType => $_getSZ(1);
  @$pb.TagNumber(2)
  set contentType($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasContentType() => $_has(1);
  @$pb.TagNumber(2)
  void clearContentType() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get size => $_getI64(2);
  @$pb.TagNumber(3)
  set size($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSize() => $_has(2);
  @$pb.TagNumber(3)
  void clearSize() => $_clearField(3);

  /// The file's name, as the user knows it.
  @$pb.TagNumber(4)
  $core.String get name => $_getSZ(3);
  @$pb.TagNumber(4)
  set name($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasName() => $_has(3);
  @$pb.TagNumber(4)
  void clearName() => $_clearField(4);

  /// Pixels of images and videos.
  @$pb.TagNumber(5)
  $core.int get width => $_getIZ(4);
  @$pb.TagNumber(5)
  set width($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasWidth() => $_has(4);
  @$pb.TagNumber(5)
  void clearWidth() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get height => $_getIZ(5);
  @$pb.TagNumber(6)
  set height($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasHeight() => $_has(5);
  @$pb.TagNumber(6)
  void clearHeight() => $_clearField(6);

  /// Length of audio and video.
  @$pb.TagNumber(7)
  $core.int get durationMs => $_getIZ(6);
  @$pb.TagNumber(7)
  set durationMs($core.int value) => $_setSignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasDurationMs() => $_has(6);
  @$pb.TagNumber(7)
  void clearDurationMs() => $_clearField(7);

  /// The object key of a preview image, also from CreateUpload.
  @$pb.TagNumber(8)
  $core.String get thumbnailKey => $_getSZ(7);
  @$pb.TagNumber(8)
  set thumbnailKey($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasThumbnailKey() => $_has(7);
  @$pb.TagNumber(8)
  void clearThumbnailKey() => $_clearField(8);

  /// A caption shown with the attachment.
  @$pb.TagNumber(9)
  $core.String get caption => $_getSZ(8);
  @$pb.TagNumber(9)
  set caption($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasCaption() => $_has(8);
  @$pb.TagNumber(9)
  void clearCaption() => $_clearField(9);
}

/// Custom carries a message kind that the app defines; lark stores and
/// delivers it without looking inside.
class Custom extends $pb.GeneratedMessage {
  factory Custom({
    $core.String? type,
    $core.List<$core.int>? data,
    $core.String? fallbackText,
  }) {
    final result = Custom._();
    if (type != null) result.type = type;
    if (data != null) result.data = data;
    if (fallbackText != null) result.fallbackText = fallbackText;
    return result;
  }

  Custom._();

  factory Custom.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Custom()..mergeFromBuffer(data, registry);
  factory Custom.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Custom()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Custom',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: Custom.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'type')
    ..a<$core.List<$core.int>>(2, _omitFieldNames ? '' : 'data', $pb.PbFieldType.OY)
    ..aOS(3, _omitFieldNames ? '' : 'fallbackText')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Custom clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Custom copyWith(void Function(Custom) updates) =>
      super.copyWith((message) => updates(message as Custom)) as Custom;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Custom() / Custom.new instead')
  static Custom create() => Custom._();
  static $pb.GeneratedMessage $_createMessage() => Custom._();
  @$core.override
  Custom createEmptyInstance() => Custom._();
  @$core.pragma('dart2js:noInline')
  static Custom getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Custom>(Custom.$_createMessage);
  static Custom? _defaultInstance;

  /// The app's name for the kind, such as "location" or "sticker".
  @$pb.TagNumber(1)
  $core.String get type => $_getSZ(0);
  @$pb.TagNumber(1)
  set type($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasType() => $_has(0);
  @$pb.TagNumber(1)
  void clearType() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.List<$core.int> get data => $_getN(1);
  @$pb.TagNumber(2)
  set data($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasData() => $_has(1);
  @$pb.TagNumber(2)
  void clearData() => $_clearField(2);

  /// Shown in push notifications and by clients that do not know the type.
  @$pb.TagNumber(3)
  $core.String get fallbackText => $_getSZ(2);
  @$pb.TagNumber(3)
  set fallbackText($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFallbackText() => $_has(2);
  @$pb.TagNumber(3)
  void clearFallbackText() => $_clearField(3);
}

/// SystemEvent is the content of a SYSTEM message.
class SystemEvent extends $pb.GeneratedMessage {
  factory SystemEvent({
    SystemEventType? type,
    $core.String? actorId,
    $core.Iterable<$core.String>? userIds,
    $core.String? name,
    $core.String? avatarKey,
    Role? role,
    $core.bool? silenceAll,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? attributes,
  }) {
    final result = SystemEvent._();
    if (type != null) result.type = type;
    if (actorId != null) result.actorId = actorId;
    if (userIds != null) result.userIds.addAll(userIds);
    if (name != null) result.name = name;
    if (avatarKey != null) result.avatarKey = avatarKey;
    if (role != null) result.role = role;
    if (silenceAll != null) result.silenceAll = silenceAll;
    if (attributes != null) result.attributes.addEntries(attributes);
    return result;
  }

  SystemEvent._();

  factory SystemEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SystemEvent()..mergeFromBuffer(data, registry);
  factory SystemEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SystemEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SystemEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: SystemEvent.$_createMessage)
    ..aE<SystemEventType>(1, _omitFieldNames ? '' : 'type', enumValues: SystemEventType.values)
    ..aOS(2, _omitFieldNames ? '' : 'actorId')
    ..pPS(3, _omitFieldNames ? '' : 'userIds')
    ..aOS(4, _omitFieldNames ? '' : 'name')
    ..aOS(5, _omitFieldNames ? '' : 'avatarKey')
    ..aE<Role>(6, _omitFieldNames ? '' : 'role', enumValues: Role.values)
    ..aOB(7, _omitFieldNames ? '' : 'silenceAll')
    ..m<$core.String, $core.String>(8, _omitFieldNames ? '' : 'attributes',
        entryClassName: 'SystemEvent.AttributesEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('lark.chat.v1'))
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SystemEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SystemEvent copyWith(void Function(SystemEvent) updates) =>
      super.copyWith((message) => updates(message as SystemEvent)) as SystemEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SystemEvent() / SystemEvent.new instead')
  static SystemEvent create() => SystemEvent._();
  static $pb.GeneratedMessage $_createMessage() => SystemEvent._();
  @$core.override
  SystemEvent createEmptyInstance() => SystemEvent._();
  @$core.pragma('dart2js:noInline')
  static SystemEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SystemEvent>(SystemEvent.$_createMessage);
  static SystemEvent? _defaultInstance;

  @$pb.TagNumber(1)
  SystemEventType get type => $_getN(0);
  @$pb.TagNumber(1)
  set type(SystemEventType value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasType() => $_has(0);
  @$pb.TagNumber(1)
  void clearType() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get actorId => $_getSZ(1);
  @$pb.TagNumber(2)
  set actorId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasActorId() => $_has(1);
  @$pb.TagNumber(2)
  void clearActorId() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get userIds => $_getList(2);

  @$pb.TagNumber(4)
  $core.String get name => $_getSZ(3);
  @$pb.TagNumber(4)
  set name($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasName() => $_has(3);
  @$pb.TagNumber(4)
  void clearName() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get avatarKey => $_getSZ(4);
  @$pb.TagNumber(5)
  set avatarKey($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAvatarKey() => $_has(4);
  @$pb.TagNumber(5)
  void clearAvatarKey() => $_clearField(5);

  @$pb.TagNumber(6)
  Role get role => $_getN(5);
  @$pb.TagNumber(6)
  set role(Role value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasRole() => $_has(5);
  @$pb.TagNumber(6)
  void clearRole() => $_clearField(6);

  /// SILENCE_CHANGED: the group's setting after it.
  @$pb.TagNumber(7)
  $core.bool get silenceAll => $_getBF(6);
  @$pb.TagNumber(7)
  set silenceAll($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSilenceAll() => $_has(6);
  @$pb.TagNumber(7)
  void clearSilenceAll() => $_clearField(7);

  /// ATTRIBUTES_CHANGED: every attribute of the conversation after the
  /// change, which replace those the client has; empty when none is left.
  /// CREATED: those the group was made with.
  @$pb.TagNumber(8)
  $pb.PbMap<$core.String, $core.String> get attributes => $_getMap(7);
}

/// Message is one entry of a conversation: a user's message or an event.
class Message extends $pb.GeneratedMessage {
  factory Message({
    $fixnum.Int64? messageId,
    $fixnum.Int64? conversationId,
    $fixnum.Int64? seq,
    $core.String? senderId,
    MessageKind? kind,
    $core.String? clientMsgId,
    $core.String? text,
    Attachment? attachment,
    Custom? custom,
    SystemEvent? system,
    $fixnum.Int64? targetSeq,
    $0.Timestamp? createTime,
    $0.Timestamp? editTime,
    $core.bool? recalled,
    $core.Iterable<$core.String>? mentions,
    $core.bool? mentionAll,
    $fixnum.Int64? replyToSeq,
    $fixnum.Int64? streamId,
    $core.Iterable<ReactionCount>? reactions,
    ReactionChange? reaction,
  }) {
    final result = Message._();
    if (messageId != null) result.messageId = messageId;
    if (conversationId != null) result.conversationId = conversationId;
    if (seq != null) result.seq = seq;
    if (senderId != null) result.senderId = senderId;
    if (kind != null) result.kind = kind;
    if (clientMsgId != null) result.clientMsgId = clientMsgId;
    if (text != null) result.text = text;
    if (attachment != null) result.attachment = attachment;
    if (custom != null) result.custom = custom;
    if (system != null) result.system = system;
    if (targetSeq != null) result.targetSeq = targetSeq;
    if (createTime != null) result.createTime = createTime;
    if (editTime != null) result.editTime = editTime;
    if (recalled != null) result.recalled = recalled;
    if (mentions != null) result.mentions.addAll(mentions);
    if (mentionAll != null) result.mentionAll = mentionAll;
    if (replyToSeq != null) result.replyToSeq = replyToSeq;
    if (streamId != null) result.streamId = streamId;
    if (reactions != null) result.reactions.addAll(reactions);
    if (reaction != null) result.reaction = reaction;
    return result;
  }

  Message._();

  factory Message.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Message()..mergeFromBuffer(data, registry);
  factory Message.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Message()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Message',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: Message.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'messageId')
    ..aInt64(2, _omitFieldNames ? '' : 'conversationId')
    ..aInt64(3, _omitFieldNames ? '' : 'seq')
    ..aOS(4, _omitFieldNames ? '' : 'senderId')
    ..aE<MessageKind>(5, _omitFieldNames ? '' : 'kind', enumValues: MessageKind.values)
    ..aOS(6, _omitFieldNames ? '' : 'clientMsgId')
    ..aOS(7, _omitFieldNames ? '' : 'text')
    ..aOM<Attachment>(8, _omitFieldNames ? '' : 'attachment',
        subBuilder: Attachment.$_createMessage)
    ..aOM<Custom>(9, _omitFieldNames ? '' : 'custom', subBuilder: Custom.$_createMessage)
    ..aOM<SystemEvent>(10, _omitFieldNames ? '' : 'system', subBuilder: SystemEvent.$_createMessage)
    ..aInt64(11, _omitFieldNames ? '' : 'targetSeq')
    ..aOM<$0.Timestamp>(12, _omitFieldNames ? '' : 'createTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOM<$0.Timestamp>(13, _omitFieldNames ? '' : 'editTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOB(14, _omitFieldNames ? '' : 'recalled')
    ..pPS(15, _omitFieldNames ? '' : 'mentions')
    ..aOB(16, _omitFieldNames ? '' : 'mentionAll')
    ..aInt64(17, _omitFieldNames ? '' : 'replyToSeq')
    ..aInt64(18, _omitFieldNames ? '' : 'streamId')
    ..pPM<ReactionCount>(19, _omitFieldNames ? '' : 'reactions',
        subBuilder: ReactionCount.$_createMessage)
    ..aOM<ReactionChange>(20, _omitFieldNames ? '' : 'reaction',
        subBuilder: ReactionChange.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Message clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Message copyWith(void Function(Message) updates) =>
      super.copyWith((message) => updates(message as Message)) as Message;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Message() / Message.new instead')
  static Message create() => Message._();
  static $pb.GeneratedMessage $_createMessage() => Message._();
  @$core.override
  Message createEmptyInstance() => Message._();
  @$core.pragma('dart2js:noInline')
  static Message getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Message>(Message.$_createMessage);
  static Message? _defaultInstance;

  /// Unique across the app, and ordered by time.
  @$pb.TagNumber(1)
  $fixnum.Int64 get messageId => $_getI64(0);
  @$pb.TagNumber(1)
  set messageId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMessageId() => $_has(0);
  @$pb.TagNumber(1)
  void clearMessageId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get conversationId => $_getI64(1);
  @$pb.TagNumber(2)
  set conversationId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasConversationId() => $_has(1);
  @$pb.TagNumber(2)
  void clearConversationId() => $_clearField(2);

  /// 1, 2, 3, ... per conversation, in commit order. A number may be
  /// missing; fetching it again finds nothing.
  @$pb.TagNumber(3)
  $fixnum.Int64 get seq => $_getI64(2);
  @$pb.TagNumber(3)
  set seq($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSeq() => $_has(2);
  @$pb.TagNumber(3)
  void clearSeq() => $_clearField(3);

  /// Empty for a message whose sender's account was deleted and anonymized.
  @$pb.TagNumber(4)
  $core.String get senderId => $_getSZ(3);
  @$pb.TagNumber(4)
  set senderId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSenderId() => $_has(3);
  @$pb.TagNumber(4)
  void clearSenderId() => $_clearField(4);

  @$pb.TagNumber(5)
  MessageKind get kind => $_getN(4);
  @$pb.TagNumber(5)
  set kind(MessageKind value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasKind() => $_has(4);
  @$pb.TagNumber(5)
  void clearKind() => $_clearField(5);

  /// The sender's own ID of the message, which makes sending idempotent.
  @$pb.TagNumber(6)
  $core.String get clientMsgId => $_getSZ(5);
  @$pb.TagNumber(6)
  set clientMsgId($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasClientMsgId() => $_has(5);
  @$pb.TagNumber(6)
  void clearClientMsgId() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get text => $_getSZ(6);
  @$pb.TagNumber(7)
  set text($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasText() => $_has(6);
  @$pb.TagNumber(7)
  void clearText() => $_clearField(7);

  @$pb.TagNumber(8)
  Attachment get attachment => $_getN(7);
  @$pb.TagNumber(8)
  set attachment(Attachment value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasAttachment() => $_has(7);
  @$pb.TagNumber(8)
  void clearAttachment() => $_clearField(8);
  @$pb.TagNumber(8)
  Attachment ensureAttachment() => $_ensure(7);

  @$pb.TagNumber(9)
  Custom get custom => $_getN(8);
  @$pb.TagNumber(9)
  set custom(Custom value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasCustom() => $_has(8);
  @$pb.TagNumber(9)
  void clearCustom() => $_clearField(9);
  @$pb.TagNumber(9)
  Custom ensureCustom() => $_ensure(8);

  @$pb.TagNumber(10)
  SystemEvent get system => $_getN(9);
  @$pb.TagNumber(10)
  set system(SystemEvent value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasSystem() => $_has(9);
  @$pb.TagNumber(10)
  void clearSystem() => $_clearField(10);
  @$pb.TagNumber(10)
  SystemEvent ensureSystem() => $_ensure(9);

  /// The message that a RECALL or EDIT changes.
  @$pb.TagNumber(11)
  $fixnum.Int64 get targetSeq => $_getI64(10);
  @$pb.TagNumber(11)
  set targetSeq($fixnum.Int64 value) => $_setInt64(10, value);
  @$pb.TagNumber(11)
  $core.bool hasTargetSeq() => $_has(10);
  @$pb.TagNumber(11)
  void clearTargetSeq() => $_clearField(11);

  @$pb.TagNumber(12)
  $0.Timestamp get createTime => $_getN(11);
  @$pb.TagNumber(12)
  set createTime($0.Timestamp value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasCreateTime() => $_has(11);
  @$pb.TagNumber(12)
  void clearCreateTime() => $_clearField(12);
  @$pb.TagNumber(12)
  $0.Timestamp ensureCreateTime() => $_ensure(11);

  /// Set on a message whose text was edited.
  @$pb.TagNumber(13)
  $0.Timestamp get editTime => $_getN(12);
  @$pb.TagNumber(13)
  set editTime($0.Timestamp value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasEditTime() => $_has(12);
  @$pb.TagNumber(13)
  void clearEditTime() => $_clearField(13);
  @$pb.TagNumber(13)
  $0.Timestamp ensureEditTime() => $_ensure(12);

  /// The message was recalled; its content is gone.
  @$pb.TagNumber(14)
  $core.bool get recalled => $_getBF(13);
  @$pb.TagNumber(14)
  set recalled($core.bool value) => $_setBool(13, value);
  @$pb.TagNumber(14)
  $core.bool hasRecalled() => $_has(13);
  @$pb.TagNumber(14)
  void clearRecalled() => $_clearField(14);

  /// The users, or agents, that the message addresses, by ID, without
  /// repeats. lark does not check that they are members. Clients render
  /// mentions from the text, which holds whatever the sender's client wrote,
  /// such as "@Ada", and use these IDs to know who is meant. An EDIT event
  /// carries the target's new mentions, which replace its old ones; a recall
  /// clears them.
  @$pb.TagNumber(15)
  $pb.PbList<$core.String> get mentions => $_getList(14);

  /// The message addresses every member of the group.
  @$pb.TagNumber(16)
  $core.bool get mentionAll => $_getBF(15);
  @$pb.TagNumber(16)
  set mentionAll($core.bool value) => $_setBool(15, value);
  @$pb.TagNumber(16)
  $core.bool hasMentionAll() => $_has(15);
  @$pb.TagNumber(16)
  void clearMentionAll() => $_clearField(16);

  /// The earlier message of the conversation that this one answers, 0 for
  /// none. It may since have been recalled.
  @$pb.TagNumber(17)
  $fixnum.Int64 get replyToSeq => $_getI64(16);
  @$pb.TagNumber(17)
  set replyToSeq($fixnum.Int64 value) => $_setInt64(16, value);
  @$pb.TagNumber(17)
  $core.bool hasReplyToSeq() => $_has(16);
  @$pb.TagNumber(17)
  void clearReplyToSeq() => $_clearField(17);

  /// The stream that this message finished, 0 for a message sent at once.
  /// A client that showed the stream replaces it with this message.
  @$pb.TagNumber(18)
  $fixnum.Int64 get streamId => $_getI64(17);
  @$pb.TagNumber(18)
  set streamId($fixnum.Int64 value) => $_setInt64(17, value);
  @$pb.TagNumber(18)
  $core.bool hasStreamId() => $_has(17);
  @$pb.TagNumber(18)
  void clearStreamId() => $_clearField(18);

  /// The reactions to the message as they are when it is read, in the order
  /// of each emoji's oldest. Only PullMessages and SearchMessages fill them.
  @$pb.TagNumber(19)
  $pb.PbList<ReactionCount> get reactions => $_getList(18);

  /// What a REACTION changed. Absent once the message at target_seq was
  /// recalled, and for a member who cannot read that message.
  @$pb.TagNumber(20)
  ReactionChange get reaction => $_getN(19);
  @$pb.TagNumber(20)
  set reaction(ReactionChange value) => $_setField(20, value);
  @$pb.TagNumber(20)
  $core.bool hasReaction() => $_has(19);
  @$pb.TagNumber(20)
  void clearReaction() => $_clearField(20);
  @$pb.TagNumber(20)
  ReactionChange ensureReaction() => $_ensure(19);
}

/// ReactionCount is how many members reacted to a message with an emoji.
class ReactionCount extends $pb.GeneratedMessage {
  factory ReactionCount({
    $core.String? emoji,
    $core.int? count,
    $core.bool? mine,
  }) {
    final result = ReactionCount._();
    if (emoji != null) result.emoji = emoji;
    if (count != null) result.count = count;
    if (mine != null) result.mine = mine;
    return result;
  }

  ReactionCount._();

  factory ReactionCount.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReactionCount()..mergeFromBuffer(data, registry);
  factory ReactionCount.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReactionCount()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ReactionCount',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: ReactionCount.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'emoji')
    ..aI(2, _omitFieldNames ? '' : 'count')
    ..aOB(3, _omitFieldNames ? '' : 'mine')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReactionCount clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReactionCount copyWith(void Function(ReactionCount) updates) =>
      super.copyWith((message) => updates(message as ReactionCount)) as ReactionCount;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ReactionCount() / ReactionCount.new instead')
  static ReactionCount create() => ReactionCount._();
  static $pb.GeneratedMessage $_createMessage() => ReactionCount._();
  @$core.override
  ReactionCount createEmptyInstance() => ReactionCount._();
  @$core.pragma('dart2js:noInline')
  static ReactionCount getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReactionCount>(ReactionCount.$_createMessage);
  static ReactionCount? _defaultInstance;

  /// Fully qualified, as Unicode calls it, so one emoji has one form.
  @$pb.TagNumber(1)
  $core.String get emoji => $_getSZ(0);
  @$pb.TagNumber(1)
  set emoji($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEmoji() => $_has(0);
  @$pb.TagNumber(1)
  void clearEmoji() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get count => $_getIZ(1);
  @$pb.TagNumber(2)
  set count($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCount() => $_has(1);
  @$pb.TagNumber(2)
  void clearCount() => $_clearField(2);

  /// The caller is one of them.
  @$pb.TagNumber(3)
  $core.bool get mine => $_getBF(2);
  @$pb.TagNumber(3)
  set mine($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMine() => $_has(2);
  @$pb.TagNumber(3)
  void clearMine() => $_clearField(3);
}

/// ReactionChange is the content of a REACTION.
class ReactionChange extends $pb.GeneratedMessage {
  factory ReactionChange({
    $core.String? emoji,
    $core.bool? removed,
    $core.int? count,
  }) {
    final result = ReactionChange._();
    if (emoji != null) result.emoji = emoji;
    if (removed != null) result.removed = removed;
    if (count != null) result.count = count;
    return result;
  }

  ReactionChange._();

  factory ReactionChange.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReactionChange()..mergeFromBuffer(data, registry);
  factory ReactionChange.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReactionChange()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ReactionChange',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: ReactionChange.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'emoji')
    ..aOB(2, _omitFieldNames ? '' : 'removed')
    ..aI(3, _omitFieldNames ? '' : 'count')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReactionChange clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReactionChange copyWith(void Function(ReactionChange) updates) =>
      super.copyWith((message) => updates(message as ReactionChange)) as ReactionChange;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ReactionChange() / ReactionChange.new instead')
  static ReactionChange create() => ReactionChange._();
  static $pb.GeneratedMessage $_createMessage() => ReactionChange._();
  @$core.override
  ReactionChange createEmptyInstance() => ReactionChange._();
  @$core.pragma('dart2js:noInline')
  static ReactionChange getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReactionChange>(ReactionChange.$_createMessage);
  static ReactionChange? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get emoji => $_getSZ(0);
  @$pb.TagNumber(1)
  set emoji($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEmoji() => $_has(0);
  @$pb.TagNumber(1)
  void clearEmoji() => $_clearField(1);

  /// The member took the emoji back, instead of adding it.
  @$pb.TagNumber(2)
  $core.bool get removed => $_getBF(1);
  @$pb.TagNumber(2)
  set removed($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRemoved() => $_has(1);
  @$pb.TagNumber(2)
  void clearRemoved() => $_clearField(2);

  /// How many members have the emoji on the message after the change. A
  /// device replaces its count with it, so applying an event twice, or on
  /// top of counts read later than it, ends right once it has every event.
  @$pb.TagNumber(3)
  $core.int get count => $_getIZ(2);
  @$pb.TagNumber(3)
  set count($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCount() => $_has(2);
  @$pb.TagNumber(3)
  void clearCount() => $_clearField(3);
}

/// Reaction is one member's emoji on a message.
class Reaction extends $pb.GeneratedMessage {
  factory Reaction({
    $core.String? userId,
    $core.String? emoji,
    $0.Timestamp? createTime,
  }) {
    final result = Reaction._();
    if (userId != null) result.userId = userId;
    if (emoji != null) result.emoji = emoji;
    if (createTime != null) result.createTime = createTime;
    return result;
  }

  Reaction._();

  factory Reaction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Reaction()..mergeFromBuffer(data, registry);
  factory Reaction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Reaction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Reaction',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: Reaction.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'userId')
    ..aOS(2, _omitFieldNames ? '' : 'emoji')
    ..aOM<$0.Timestamp>(3, _omitFieldNames ? '' : 'createTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Reaction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Reaction copyWith(void Function(Reaction) updates) =>
      super.copyWith((message) => updates(message as Reaction)) as Reaction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Reaction() / Reaction.new instead')
  static Reaction create() => Reaction._();
  static $pb.GeneratedMessage $_createMessage() => Reaction._();
  @$core.override
  Reaction createEmptyInstance() => Reaction._();
  @$core.pragma('dart2js:noInline')
  static Reaction getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Reaction>(Reaction.$_createMessage);
  static Reaction? _defaultInstance;

  /// Empty for a user whose account was deleted and anonymized.
  @$pb.TagNumber(1)
  $core.String get userId => $_getSZ(0);
  @$pb.TagNumber(1)
  set userId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUserId() => $_has(0);
  @$pb.TagNumber(1)
  void clearUserId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get emoji => $_getSZ(1);
  @$pb.TagNumber(2)
  set emoji($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEmoji() => $_has(1);
  @$pb.TagNumber(2)
  void clearEmoji() => $_clearField(2);

  @$pb.TagNumber(3)
  $0.Timestamp get createTime => $_getN(2);
  @$pb.TagNumber(3)
  set createTime($0.Timestamp value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasCreateTime() => $_has(2);
  @$pb.TagNumber(3)
  void clearCreateTime() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.Timestamp ensureCreateTime() => $_ensure(2);
}

/// Change is an entry of a user's change log.
class Change extends $pb.GeneratedMessage {
  factory Change({
    $fixnum.Int64? seq,
    ChangeType? type,
    $fixnum.Int64? conversationId,
    $0.Timestamp? time,
    Conversation? conversation,
    $fixnum.Int64? readSeq,
    $fixnum.Int64? unreadCount,
    $core.bool? muted,
    Role? role,
    $core.String? userId,
    $0.Timestamp? silenceUntil,
    $fixnum.Int64? clearedThrough,
    $core.bool? pinned,
    $0.Timestamp? pinTime,
  }) {
    final result = Change._();
    if (seq != null) result.seq = seq;
    if (type != null) result.type = type;
    if (conversationId != null) result.conversationId = conversationId;
    if (time != null) result.time = time;
    if (conversation != null) result.conversation = conversation;
    if (readSeq != null) result.readSeq = readSeq;
    if (unreadCount != null) result.unreadCount = unreadCount;
    if (muted != null) result.muted = muted;
    if (role != null) result.role = role;
    if (userId != null) result.userId = userId;
    if (silenceUntil != null) result.silenceUntil = silenceUntil;
    if (clearedThrough != null) result.clearedThrough = clearedThrough;
    if (pinned != null) result.pinned = pinned;
    if (pinTime != null) result.pinTime = pinTime;
    return result;
  }

  Change._();

  factory Change.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Change()..mergeFromBuffer(data, registry);
  factory Change.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Change()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Change',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: Change.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'seq')
    ..aE<ChangeType>(2, _omitFieldNames ? '' : 'type', enumValues: ChangeType.values)
    ..aInt64(3, _omitFieldNames ? '' : 'conversationId')
    ..aOM<$0.Timestamp>(4, _omitFieldNames ? '' : 'time', subBuilder: $0.Timestamp.$_createMessage)
    ..aOM<Conversation>(5, _omitFieldNames ? '' : 'conversation',
        subBuilder: Conversation.$_createMessage)
    ..aInt64(6, _omitFieldNames ? '' : 'readSeq')
    ..aInt64(7, _omitFieldNames ? '' : 'unreadCount')
    ..aOB(8, _omitFieldNames ? '' : 'muted')
    ..aE<Role>(9, _omitFieldNames ? '' : 'role', enumValues: Role.values)
    ..aOS(10, _omitFieldNames ? '' : 'userId')
    ..aOM<$0.Timestamp>(11, _omitFieldNames ? '' : 'silenceUntil',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aInt64(12, _omitFieldNames ? '' : 'clearedThrough')
    ..aOB(13, _omitFieldNames ? '' : 'pinned')
    ..aOM<$0.Timestamp>(14, _omitFieldNames ? '' : 'pinTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Change clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Change copyWith(void Function(Change) updates) =>
      super.copyWith((message) => updates(message as Change)) as Change;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Change() / Change.new instead')
  static Change create() => Change._();
  static $pb.GeneratedMessage $_createMessage() => Change._();
  @$core.override
  Change createEmptyInstance() => Change._();
  @$core.pragma('dart2js:noInline')
  static Change getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Change>(Change.$_createMessage);
  static Change? _defaultInstance;

  /// 1, 2, 3, ... per user.
  @$pb.TagNumber(1)
  $fixnum.Int64 get seq => $_getI64(0);
  @$pb.TagNumber(1)
  set seq($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSeq() => $_has(0);
  @$pb.TagNumber(1)
  void clearSeq() => $_clearField(1);

  @$pb.TagNumber(2)
  ChangeType get type => $_getN(1);
  @$pb.TagNumber(2)
  set type(ChangeType value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasType() => $_has(1);
  @$pb.TagNumber(2)
  void clearType() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get conversationId => $_getI64(2);
  @$pb.TagNumber(3)
  set conversationId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasConversationId() => $_has(2);
  @$pb.TagNumber(3)
  void clearConversationId() => $_clearField(3);

  @$pb.TagNumber(4)
  $0.Timestamp get time => $_getN(3);
  @$pb.TagNumber(4)
  set time($0.Timestamp value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasTime() => $_has(3);
  @$pb.TagNumber(4)
  void clearTime() => $_clearField(4);
  @$pb.TagNumber(4)
  $0.Timestamp ensureTime() => $_ensure(3);

  /// The conversation as the user saw it after a JOINED or ROLE_CHANGED.
  @$pb.TagNumber(5)
  Conversation get conversation => $_getN(4);
  @$pb.TagNumber(5)
  set conversation(Conversation value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasConversation() => $_has(4);
  @$pb.TagNumber(5)
  void clearConversation() => $_clearField(5);
  @$pb.TagNumber(5)
  Conversation ensureConversation() => $_ensure(4);

  /// READ: the new read_seq, and unread_count as of the change.
  @$pb.TagNumber(6)
  $fixnum.Int64 get readSeq => $_getI64(5);
  @$pb.TagNumber(6)
  set readSeq($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasReadSeq() => $_has(5);
  @$pb.TagNumber(6)
  void clearReadSeq() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get unreadCount => $_getI64(6);
  @$pb.TagNumber(7)
  set unreadCount($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasUnreadCount() => $_has(6);
  @$pb.TagNumber(7)
  void clearUnreadCount() => $_clearField(7);

  /// MUTED: whether it is muted now.
  @$pb.TagNumber(8)
  $core.bool get muted => $_getBF(7);
  @$pb.TagNumber(8)
  set muted($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasMuted() => $_has(7);
  @$pb.TagNumber(8)
  void clearMuted() => $_clearField(8);

  /// ROLE_CHANGED: the new role.
  @$pb.TagNumber(9)
  Role get role => $_getN(8);
  @$pb.TagNumber(9)
  set role(Role value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasRole() => $_has(8);
  @$pb.TagNumber(9)
  void clearRole() => $_clearField(9);

  /// SILENCED: the member it is about.
  @$pb.TagNumber(10)
  $core.String get userId => $_getSZ(9);
  @$pb.TagNumber(10)
  set userId($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasUserId() => $_has(9);
  @$pb.TagNumber(10)
  void clearUserId() => $_clearField(10);

  /// SILENCED: until when; unset when they may speak.
  @$pb.TagNumber(11)
  $0.Timestamp get silenceUntil => $_getN(10);
  @$pb.TagNumber(11)
  set silenceUntil($0.Timestamp value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasSilenceUntil() => $_has(10);
  @$pb.TagNumber(11)
  void clearSilenceUntil() => $_clearField(11);
  @$pb.TagNumber(11)
  $0.Timestamp ensureSilenceUntil() => $_ensure(10);

  /// CLEARED: the user's cleared_through.
  @$pb.TagNumber(12)
  $fixnum.Int64 get clearedThrough => $_getI64(11);
  @$pb.TagNumber(12)
  set clearedThrough($fixnum.Int64 value) => $_setInt64(11, value);
  @$pb.TagNumber(12)
  $core.bool hasClearedThrough() => $_has(11);
  @$pb.TagNumber(12)
  void clearClearedThrough() => $_clearField(12);

  /// PINNED: whether it is pinned now, and since when.
  @$pb.TagNumber(13)
  $core.bool get pinned => $_getBF(12);
  @$pb.TagNumber(13)
  set pinned($core.bool value) => $_setBool(12, value);
  @$pb.TagNumber(13)
  $core.bool hasPinned() => $_has(12);
  @$pb.TagNumber(13)
  void clearPinned() => $_clearField(13);

  @$pb.TagNumber(14)
  $0.Timestamp get pinTime => $_getN(13);
  @$pb.TagNumber(14)
  set pinTime($0.Timestamp value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasPinTime() => $_has(13);
  @$pb.TagNumber(14)
  void clearPinTime() => $_clearField(14);
  @$pb.TagNumber(14)
  $0.Timestamp ensurePinTime() => $_ensure(13);
}

/// ConversationActivity names a conversation of the user that changed since
/// the sync cursor, and how far its messages go.
class ConversationActivity extends $pb.GeneratedMessage {
  factory ConversationActivity({
    $fixnum.Int64? conversationId,
    $fixnum.Int64? maxSeq,
    ConversationType? type,
    $core.String? name,
    $core.String? avatarKey,
    $core.String? ownerId,
    $core.int? memberCount,
    $0.Timestamp? updateTime,
    $core.bool? silenceAll,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? attributes,
  }) {
    final result = ConversationActivity._();
    if (conversationId != null) result.conversationId = conversationId;
    if (maxSeq != null) result.maxSeq = maxSeq;
    if (type != null) result.type = type;
    if (name != null) result.name = name;
    if (avatarKey != null) result.avatarKey = avatarKey;
    if (ownerId != null) result.ownerId = ownerId;
    if (memberCount != null) result.memberCount = memberCount;
    if (updateTime != null) result.updateTime = updateTime;
    if (silenceAll != null) result.silenceAll = silenceAll;
    if (attributes != null) result.attributes.addEntries(attributes);
    return result;
  }

  ConversationActivity._();

  factory ConversationActivity.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ConversationActivity()..mergeFromBuffer(data, registry);
  factory ConversationActivity.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ConversationActivity()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ConversationActivity',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: ConversationActivity.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'conversationId')
    ..aInt64(2, _omitFieldNames ? '' : 'maxSeq')
    ..aE<ConversationType>(3, _omitFieldNames ? '' : 'type', enumValues: ConversationType.values)
    ..aOS(4, _omitFieldNames ? '' : 'name')
    ..aOS(5, _omitFieldNames ? '' : 'avatarKey')
    ..aOS(6, _omitFieldNames ? '' : 'ownerId')
    ..aI(7, _omitFieldNames ? '' : 'memberCount')
    ..aOM<$0.Timestamp>(8, _omitFieldNames ? '' : 'updateTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOB(9, _omitFieldNames ? '' : 'silenceAll')
    ..m<$core.String, $core.String>(10, _omitFieldNames ? '' : 'attributes',
        entryClassName: 'ConversationActivity.AttributesEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('lark.chat.v1'))
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConversationActivity clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConversationActivity copyWith(void Function(ConversationActivity) updates) =>
      super.copyWith((message) => updates(message as ConversationActivity)) as ConversationActivity;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ConversationActivity() / ConversationActivity.new instead')
  static ConversationActivity create() => ConversationActivity._();
  static $pb.GeneratedMessage $_createMessage() => ConversationActivity._();
  @$core.override
  ConversationActivity createEmptyInstance() => ConversationActivity._();
  @$core.pragma('dart2js:noInline')
  static ConversationActivity getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ConversationActivity>(ConversationActivity.$_createMessage);
  static ConversationActivity? _defaultInstance;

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

  @$pb.TagNumber(3)
  ConversationType get type => $_getN(2);
  @$pb.TagNumber(3)
  set type(ConversationType value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasType() => $_has(2);
  @$pb.TagNumber(3)
  void clearType() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get name => $_getSZ(3);
  @$pb.TagNumber(4)
  set name($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasName() => $_has(3);
  @$pb.TagNumber(4)
  void clearName() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get avatarKey => $_getSZ(4);
  @$pb.TagNumber(5)
  set avatarKey($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAvatarKey() => $_has(4);
  @$pb.TagNumber(5)
  void clearAvatarKey() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get ownerId => $_getSZ(5);
  @$pb.TagNumber(6)
  set ownerId($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasOwnerId() => $_has(5);
  @$pb.TagNumber(6)
  void clearOwnerId() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get memberCount => $_getIZ(6);
  @$pb.TagNumber(7)
  set memberCount($core.int value) => $_setSignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasMemberCount() => $_has(6);
  @$pb.TagNumber(7)
  void clearMemberCount() => $_clearField(7);

  @$pb.TagNumber(8)
  $0.Timestamp get updateTime => $_getN(7);
  @$pb.TagNumber(8)
  set updateTime($0.Timestamp value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasUpdateTime() => $_has(7);
  @$pb.TagNumber(8)
  void clearUpdateTime() => $_clearField(8);
  @$pb.TagNumber(8)
  $0.Timestamp ensureUpdateTime() => $_ensure(7);

  @$pb.TagNumber(9)
  $core.bool get silenceAll => $_getBF(8);
  @$pb.TagNumber(9)
  set silenceAll($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(9)
  $core.bool hasSilenceAll() => $_has(8);
  @$pb.TagNumber(9)
  void clearSilenceAll() => $_clearField(9);

  @$pb.TagNumber(10)
  $pb.PbMap<$core.String, $core.String> get attributes => $_getMap(9);
}

/// Stream is a message that its sender writes a piece at a time, such as an
/// agent's answer. It takes no seq and counts as nothing until the sender
/// finishes it, which posts it as an ordinary TEXT message.
class Stream extends $pb.GeneratedMessage {
  factory Stream({
    $fixnum.Int64? streamId,
    $fixnum.Int64? conversationId,
    $core.String? senderId,
    $core.String? clientMsgId,
    $core.String? text,
    $core.int? nextIndex,
    StreamState? state,
    $fixnum.Int64? seq,
    $fixnum.Int64? replyToSeq,
    $core.Iterable<$core.String>? mentions,
    $core.bool? mentionAll,
    $0.Timestamp? createTime,
    $0.Timestamp? expireTime,
  }) {
    final result = Stream._();
    if (streamId != null) result.streamId = streamId;
    if (conversationId != null) result.conversationId = conversationId;
    if (senderId != null) result.senderId = senderId;
    if (clientMsgId != null) result.clientMsgId = clientMsgId;
    if (text != null) result.text = text;
    if (nextIndex != null) result.nextIndex = nextIndex;
    if (state != null) result.state = state;
    if (seq != null) result.seq = seq;
    if (replyToSeq != null) result.replyToSeq = replyToSeq;
    if (mentions != null) result.mentions.addAll(mentions);
    if (mentionAll != null) result.mentionAll = mentionAll;
    if (createTime != null) result.createTime = createTime;
    if (expireTime != null) result.expireTime = expireTime;
    return result;
  }

  Stream._();

  factory Stream.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Stream()..mergeFromBuffer(data, registry);
  factory Stream.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Stream()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Stream',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lark.chat.v1'),
      createEmptyInstance: Stream.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'streamId')
    ..aInt64(2, _omitFieldNames ? '' : 'conversationId')
    ..aOS(3, _omitFieldNames ? '' : 'senderId')
    ..aOS(4, _omitFieldNames ? '' : 'clientMsgId')
    ..aOS(5, _omitFieldNames ? '' : 'text')
    ..aI(6, _omitFieldNames ? '' : 'nextIndex')
    ..aE<StreamState>(7, _omitFieldNames ? '' : 'state', enumValues: StreamState.values)
    ..aInt64(8, _omitFieldNames ? '' : 'seq')
    ..aInt64(9, _omitFieldNames ? '' : 'replyToSeq')
    ..pPS(10, _omitFieldNames ? '' : 'mentions')
    ..aOB(11, _omitFieldNames ? '' : 'mentionAll')
    ..aOM<$0.Timestamp>(12, _omitFieldNames ? '' : 'createTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOM<$0.Timestamp>(13, _omitFieldNames ? '' : 'expireTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Stream clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Stream copyWith(void Function(Stream) updates) =>
      super.copyWith((message) => updates(message as Stream)) as Stream;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Stream() / Stream.new instead')
  static Stream create() => Stream._();
  static $pb.GeneratedMessage $_createMessage() => Stream._();
  @$core.override
  Stream createEmptyInstance() => Stream._();
  @$core.pragma('dart2js:noInline')
  static Stream getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Stream>(Stream.$_createMessage);
  static Stream? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get streamId => $_getI64(0);
  @$pb.TagNumber(1)
  set streamId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasStreamId() => $_has(0);
  @$pb.TagNumber(1)
  void clearStreamId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get conversationId => $_getI64(1);
  @$pb.TagNumber(2)
  set conversationId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasConversationId() => $_has(1);
  @$pb.TagNumber(2)
  void clearConversationId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get senderId => $_getSZ(2);
  @$pb.TagNumber(3)
  set senderId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSenderId() => $_has(2);
  @$pb.TagNumber(3)
  void clearSenderId() => $_clearField(3);

  /// The client_msg_id of the message that finishing it posts.
  @$pb.TagNumber(4)
  $core.String get clientMsgId => $_getSZ(3);
  @$pb.TagNumber(4)
  set clientMsgId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasClientMsgId() => $_has(3);
  @$pb.TagNumber(4)
  void clearClientMsgId() => $_clearField(4);

  /// The text so far, through the append before next_index, as the word
  /// filter masks it.
  @$pb.TagNumber(5)
  $core.String get text => $_getSZ(4);
  @$pb.TagNumber(5)
  set text($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasText() => $_has(4);
  @$pb.TagNumber(5)
  void clearText() => $_clearField(5);

  /// The index of the next append: how many appends the text holds.
  @$pb.TagNumber(6)
  $core.int get nextIndex => $_getIZ(5);
  @$pb.TagNumber(6)
  set nextIndex($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasNextIndex() => $_has(5);
  @$pb.TagNumber(6)
  void clearNextIndex() => $_clearField(6);

  @$pb.TagNumber(7)
  StreamState get state => $_getN(6);
  @$pb.TagNumber(7)
  set state(StreamState value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasState() => $_has(6);
  @$pb.TagNumber(7)
  void clearState() => $_clearField(7);

  /// FINISHED: the seq of the message.
  @$pb.TagNumber(8)
  $fixnum.Int64 get seq => $_getI64(7);
  @$pb.TagNumber(8)
  set seq($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasSeq() => $_has(7);
  @$pb.TagNumber(8)
  void clearSeq() => $_clearField(8);

  /// The message the final message answers, and whom it mentions, as given
  /// when the stream started.
  @$pb.TagNumber(9)
  $fixnum.Int64 get replyToSeq => $_getI64(8);
  @$pb.TagNumber(9)
  set replyToSeq($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(9)
  $core.bool hasReplyToSeq() => $_has(8);
  @$pb.TagNumber(9)
  void clearReplyToSeq() => $_clearField(9);

  @$pb.TagNumber(10)
  $pb.PbList<$core.String> get mentions => $_getList(9);

  @$pb.TagNumber(11)
  $core.bool get mentionAll => $_getBF(10);
  @$pb.TagNumber(11)
  set mentionAll($core.bool value) => $_setBool(10, value);
  @$pb.TagNumber(11)
  $core.bool hasMentionAll() => $_has(10);
  @$pb.TagNumber(11)
  void clearMentionAll() => $_clearField(11);

  @$pb.TagNumber(12)
  $0.Timestamp get createTime => $_getN(11);
  @$pb.TagNumber(12)
  set createTime($0.Timestamp value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasCreateTime() => $_has(11);
  @$pb.TagNumber(12)
  void clearCreateTime() => $_clearField(12);
  @$pb.TagNumber(12)
  $0.Timestamp ensureCreateTime() => $_ensure(11);

  /// ACTIVE: when lark ends it as EXPIRED unless the sender appends.
  @$pb.TagNumber(13)
  $0.Timestamp get expireTime => $_getN(12);
  @$pb.TagNumber(13)
  set expireTime($0.Timestamp value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasExpireTime() => $_has(12);
  @$pb.TagNumber(13)
  void clearExpireTime() => $_clearField(13);
  @$pb.TagNumber(13)
  $0.Timestamp ensureExpireTime() => $_ensure(12);
}

const $core.bool _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
