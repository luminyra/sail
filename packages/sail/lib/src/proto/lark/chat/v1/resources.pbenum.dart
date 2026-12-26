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

import 'package:protobuf/protobuf.dart' as $pb;

/// ConversationType says who talks in a conversation.
class ConversationType extends $pb.ProtobufEnum {
  static const ConversationType CONVERSATION_TYPE_UNSPECIFIED =
      ConversationType._(0, _omitEnumNames ? '' : 'CONVERSATION_TYPE_UNSPECIFIED');

  /// Two users. There is one direct conversation per pair of users of an app.
  static const ConversationType CONVERSATION_TYPE_DIRECT =
      ConversationType._(1, _omitEnumNames ? '' : 'CONVERSATION_TYPE_DIRECT');

  /// A named group with an owner, admins and members.
  static const ConversationType CONVERSATION_TYPE_GROUP =
      ConversationType._(2, _omitEnumNames ? '' : 'CONVERSATION_TYPE_GROUP');

  static const $core.List<ConversationType> values = <ConversationType>[
    CONVERSATION_TYPE_UNSPECIFIED,
    CONVERSATION_TYPE_DIRECT,
    CONVERSATION_TYPE_GROUP,
  ];

  static final $core.List<ConversationType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static ConversationType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ConversationType._(super.value, super.name);
}

/// Role is a member's standing in a group. Both users of a direct
/// conversation are members.
class Role extends $pb.ProtobufEnum {
  static const Role ROLE_UNSPECIFIED = Role._(0, _omitEnumNames ? '' : 'ROLE_UNSPECIFIED');

  /// Renames the group, adds and removes anyone, appoints admins, hands the
  /// group over and disbands it. A group has one owner.
  static const Role ROLE_OWNER = Role._(1, _omitEnumNames ? '' : 'ROLE_OWNER');

  /// Renames the group, adds members and removes members who are not admins.
  static const Role ROLE_ADMIN = Role._(2, _omitEnumNames ? '' : 'ROLE_ADMIN');
  static const Role ROLE_MEMBER = Role._(3, _omitEnumNames ? '' : 'ROLE_MEMBER');

  static const $core.List<Role> values = <Role>[
    ROLE_UNSPECIFIED,
    ROLE_OWNER,
    ROLE_ADMIN,
    ROLE_MEMBER,
  ];

  static final $core.List<Role?> _byValue = $pb.ProtobufEnum.$_initByValueList(values, 3);
  static Role? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const Role._(super.value, super.name);
}

/// MessageKind says what a message holds. TEXT to CUSTOM are sent by users
/// and count as unread; SYSTEM, RECALL and EDIT are events that take a
/// sequence number but do not count.
class MessageKind extends $pb.ProtobufEnum {
  static const MessageKind MESSAGE_KIND_UNSPECIFIED =
      MessageKind._(0, _omitEnumNames ? '' : 'MESSAGE_KIND_UNSPECIFIED');

  /// text holds the text.
  static const MessageKind MESSAGE_KIND_TEXT =
      MessageKind._(1, _omitEnumNames ? '' : 'MESSAGE_KIND_TEXT');

  /// attachment holds the image, with an optional text caption.
  static const MessageKind MESSAGE_KIND_IMAGE =
      MessageKind._(2, _omitEnumNames ? '' : 'MESSAGE_KIND_IMAGE');
  static const MessageKind MESSAGE_KIND_FILE =
      MessageKind._(3, _omitEnumNames ? '' : 'MESSAGE_KIND_FILE');
  static const MessageKind MESSAGE_KIND_AUDIO =
      MessageKind._(4, _omitEnumNames ? '' : 'MESSAGE_KIND_AUDIO');
  static const MessageKind MESSAGE_KIND_VIDEO =
      MessageKind._(5, _omitEnumNames ? '' : 'MESSAGE_KIND_VIDEO');

  /// custom holds an app-defined payload.
  static const MessageKind MESSAGE_KIND_CUSTOM =
      MessageKind._(6, _omitEnumNames ? '' : 'MESSAGE_KIND_CUSTOM');

  /// system tells of a change to the conversation, such as a member who
  /// joined.
  static const MessageKind MESSAGE_KIND_SYSTEM =
      MessageKind._(7, _omitEnumNames ? '' : 'MESSAGE_KIND_SYSTEM');

  /// The message at target_seq was recalled; clients drop its content.
  static const MessageKind MESSAGE_KIND_RECALL =
      MessageKind._(8, _omitEnumNames ? '' : 'MESSAGE_KIND_RECALL');

  /// The message at target_seq now says text, and mentions those in
  /// mentions and mention_all instead of its old ones.
  static const MessageKind MESSAGE_KIND_EDIT =
      MessageKind._(9, _omitEnumNames ? '' : 'MESSAGE_KIND_EDIT');

  /// A member, sender_id, added an emoji to the message at target_seq, or
  /// took it back, as reaction says. Clients show it on that message, not as
  /// an entry of its own. lark posts them only in apps with reactions.
  static const MessageKind MESSAGE_KIND_REACTION =
      MessageKind._(10, _omitEnumNames ? '' : 'MESSAGE_KIND_REACTION');

  static const $core.List<MessageKind> values = <MessageKind>[
    MESSAGE_KIND_UNSPECIFIED,
    MESSAGE_KIND_TEXT,
    MESSAGE_KIND_IMAGE,
    MESSAGE_KIND_FILE,
    MESSAGE_KIND_AUDIO,
    MESSAGE_KIND_VIDEO,
    MESSAGE_KIND_CUSTOM,
    MESSAGE_KIND_SYSTEM,
    MESSAGE_KIND_RECALL,
    MESSAGE_KIND_EDIT,
    MESSAGE_KIND_REACTION,
  ];

  static final $core.List<MessageKind?> _byValue = $pb.ProtobufEnum.$_initByValueList(values, 10);
  static MessageKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const MessageKind._(super.value, super.name);
}

/// SystemEventType says what changed in a conversation.
class SystemEventType extends $pb.ProtobufEnum {
  static const SystemEventType SYSTEM_EVENT_TYPE_UNSPECIFIED =
      SystemEventType._(0, _omitEnumNames ? '' : 'SYSTEM_EVENT_TYPE_UNSPECIFIED');

  /// actor_id made the group with user_ids, and with attributes if the app's
  /// backend gave it some.
  static const SystemEventType SYSTEM_EVENT_TYPE_CREATED =
      SystemEventType._(1, _omitEnumNames ? '' : 'SYSTEM_EVENT_TYPE_CREATED');

  /// actor_id added user_ids.
  static const SystemEventType SYSTEM_EVENT_TYPE_JOINED =
      SystemEventType._(2, _omitEnumNames ? '' : 'SYSTEM_EVENT_TYPE_JOINED');

  /// actor_id left.
  static const SystemEventType SYSTEM_EVENT_TYPE_LEFT =
      SystemEventType._(3, _omitEnumNames ? '' : 'SYSTEM_EVENT_TYPE_LEFT');

  /// actor_id removed user_ids.
  static const SystemEventType SYSTEM_EVENT_TYPE_REMOVED =
      SystemEventType._(4, _omitEnumNames ? '' : 'SYSTEM_EVENT_TYPE_REMOVED');

  /// actor_id renamed the group to name, or changed its picture.
  static const SystemEventType SYSTEM_EVENT_TYPE_UPDATED =
      SystemEventType._(5, _omitEnumNames ? '' : 'SYSTEM_EVENT_TYPE_UPDATED');

  /// actor_id handed the group to user_ids[0].
  static const SystemEventType SYSTEM_EVENT_TYPE_OWNER_CHANGED =
      SystemEventType._(6, _omitEnumNames ? '' : 'SYSTEM_EVENT_TYPE_OWNER_CHANGED');

  /// actor_id made user_ids[0] a role.
  static const SystemEventType SYSTEM_EVENT_TYPE_ROLE_CHANGED =
      SystemEventType._(7, _omitEnumNames ? '' : 'SYSTEM_EVENT_TYPE_ROLE_CHANGED');

  /// actor_id, the owner, silenced the group, or let everyone speak again,
  /// as silence_all says.
  static const SystemEventType SYSTEM_EVENT_TYPE_SILENCE_CHANGED =
      SystemEventType._(8, _omitEnumNames ? '' : 'SYSTEM_EVENT_TYPE_SILENCE_CHANGED');

  /// The app's backend changed the conversation's attributes, which are
  /// attributes after it. Sent in direct conversations too; it does not
  /// count as unread.
  static const SystemEventType SYSTEM_EVENT_TYPE_ATTRIBUTES_CHANGED =
      SystemEventType._(9, _omitEnumNames ? '' : 'SYSTEM_EVENT_TYPE_ATTRIBUTES_CHANGED');

  static const $core.List<SystemEventType> values = <SystemEventType>[
    SYSTEM_EVENT_TYPE_UNSPECIFIED,
    SYSTEM_EVENT_TYPE_CREATED,
    SYSTEM_EVENT_TYPE_JOINED,
    SYSTEM_EVENT_TYPE_LEFT,
    SYSTEM_EVENT_TYPE_REMOVED,
    SYSTEM_EVENT_TYPE_UPDATED,
    SYSTEM_EVENT_TYPE_OWNER_CHANGED,
    SYSTEM_EVENT_TYPE_ROLE_CHANGED,
    SYSTEM_EVENT_TYPE_SILENCE_CHANGED,
    SYSTEM_EVENT_TYPE_ATTRIBUTES_CHANGED,
  ];

  static final $core.List<SystemEventType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 9);
  static SystemEventType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const SystemEventType._(super.value, super.name);
}

/// ChangeType says what happened to the user, as opposed to the
/// conversation's messages.
class ChangeType extends $pb.ProtobufEnum {
  static const ChangeType CHANGE_TYPE_UNSPECIFIED =
      ChangeType._(0, _omitEnumNames ? '' : 'CHANGE_TYPE_UNSPECIFIED');

  /// The user made or joined the conversation, or was added to it.
  static const ChangeType CHANGE_TYPE_JOINED =
      ChangeType._(1, _omitEnumNames ? '' : 'CHANGE_TYPE_JOINED');

  /// The user left.
  static const ChangeType CHANGE_TYPE_LEFT =
      ChangeType._(2, _omitEnumNames ? '' : 'CHANGE_TYPE_LEFT');

  /// Someone removed the user.
  static const ChangeType CHANGE_TYPE_REMOVED =
      ChangeType._(3, _omitEnumNames ? '' : 'CHANGE_TYPE_REMOVED');

  /// The user's role changed.
  static const ChangeType CHANGE_TYPE_ROLE_CHANGED =
      ChangeType._(4, _omitEnumNames ? '' : 'CHANGE_TYPE_ROLE_CHANGED');

  /// The user muted or unmuted the conversation.
  static const ChangeType CHANGE_TYPE_MUTED =
      ChangeType._(5, _omitEnumNames ? '' : 'CHANGE_TYPE_MUTED');

  /// The user read up to read_seq on some device, which also ends a mark of
  /// MARKED_UNREAD. read_seq may be what it was.
  static const ChangeType CHANGE_TYPE_READ =
      ChangeType._(6, _omitEnumNames ? '' : 'CHANGE_TYPE_READ');

  /// The user hid the conversation. The next message in it, or UNHIDDEN,
  /// shows it again.
  static const ChangeType CHANGE_TYPE_HIDDEN =
      ChangeType._(7, _omitEnumNames ? '' : 'CHANGE_TYPE_HIDDEN');

  /// The owner disbanded the group.
  static const ChangeType CHANGE_TYPE_DISBANDED =
      ChangeType._(8, _omitEnumNames ? '' : 'CHANGE_TYPE_DISBANDED');

  /// user_id was silenced until silence_until, or, with it unset, may speak
  /// again. The member and the group's owner and admins get it.
  static const ChangeType CHANGE_TYPE_SILENCED =
      ChangeType._(9, _omitEnumNames ? '' : 'CHANGE_TYPE_SILENCED');

  /// The user cleared their history of the conversation through
  /// cleared_through, which also read it up to read_seq.
  static const ChangeType CHANGE_TYPE_CLEARED =
      ChangeType._(10, _omitEnumNames ? '' : 'CHANGE_TYPE_CLEARED');

  /// The user pinned the conversation at pin_time, or unpinned it, with
  /// pinned false.
  static const ChangeType CHANGE_TYPE_PINNED =
      ChangeType._(11, _omitEnumNames ? '' : 'CHANGE_TYPE_PINNED');

  /// The user marked the conversation unread. The next READ of it ends the
  /// mark.
  static const ChangeType CHANGE_TYPE_MARKED_UNREAD =
      ChangeType._(12, _omitEnumNames ? '' : 'CHANGE_TYPE_MARKED_UNREAD');

  /// The user put the conversation, which they had hidden, back on their list.
  static const ChangeType CHANGE_TYPE_UNHIDDEN =
      ChangeType._(13, _omitEnumNames ? '' : 'CHANGE_TYPE_UNHIDDEN');

  static const $core.List<ChangeType> values = <ChangeType>[
    CHANGE_TYPE_UNSPECIFIED,
    CHANGE_TYPE_JOINED,
    CHANGE_TYPE_LEFT,
    CHANGE_TYPE_REMOVED,
    CHANGE_TYPE_ROLE_CHANGED,
    CHANGE_TYPE_MUTED,
    CHANGE_TYPE_READ,
    CHANGE_TYPE_HIDDEN,
    CHANGE_TYPE_DISBANDED,
    CHANGE_TYPE_SILENCED,
    CHANGE_TYPE_CLEARED,
    CHANGE_TYPE_PINNED,
    CHANGE_TYPE_MARKED_UNREAD,
    CHANGE_TYPE_UNHIDDEN,
  ];

  static final $core.List<ChangeType?> _byValue = $pb.ProtobufEnum.$_initByValueList(values, 13);
  static ChangeType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ChangeType._(super.value, super.name);
}

/// StreamState says where a stream stands.
class StreamState extends $pb.ProtobufEnum {
  static const StreamState STREAM_STATE_UNSPECIFIED =
      StreamState._(0, _omitEnumNames ? '' : 'STREAM_STATE_UNSPECIFIED');

  /// The sender is still appending to it.
  static const StreamState STREAM_STATE_ACTIVE =
      StreamState._(1, _omitEnumNames ? '' : 'STREAM_STATE_ACTIVE');

  /// The sender finished it: the message at seq holds its text.
  static const StreamState STREAM_STATE_FINISHED =
      StreamState._(2, _omitEnumNames ? '' : 'STREAM_STATE_FINISHED');

  /// The sender aborted it; no message holds its text.
  static const StreamState STREAM_STATE_ABORTED =
      StreamState._(3, _omitEnumNames ? '' : 'STREAM_STATE_ABORTED');

  /// The sender appended nothing for streams.idle_timeout, and lark ended
  /// it without a message.
  static const StreamState STREAM_STATE_EXPIRED =
      StreamState._(4, _omitEnumNames ? '' : 'STREAM_STATE_EXPIRED');

  /// The word filter refused its text, and lark ended it without a message.
  static const StreamState STREAM_STATE_REJECTED =
      StreamState._(5, _omitEnumNames ? '' : 'STREAM_STATE_REJECTED');

  static const $core.List<StreamState> values = <StreamState>[
    STREAM_STATE_UNSPECIFIED,
    STREAM_STATE_ACTIVE,
    STREAM_STATE_FINISHED,
    STREAM_STATE_ABORTED,
    STREAM_STATE_EXPIRED,
    STREAM_STATE_REJECTED,
  ];

  static final $core.List<StreamState?> _byValue = $pb.ProtobufEnum.$_initByValueList(values, 5);
  static StreamState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const StreamState._(super.value, super.name);
}

const $core.bool _omitEnumNames = $core.bool.fromEnvironment('protobuf.omit_enum_names');
