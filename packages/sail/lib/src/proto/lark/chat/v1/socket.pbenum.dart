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

import 'package:protobuf/protobuf.dart' as $pb;

/// Command numbers the frames of the chat service over pier: the high 16
/// bits are the service, 1, and the low 16 bits the method or push type.
/// A Request frame's payload is the method's request message, and the
/// Response's payload its response message, encoded as protobuf.
class Command extends $pb.ProtobufEnum {
  static const Command COMMAND_UNSPECIFIED =
      Command._(0, _omitEnumNames ? '' : 'COMMAND_UNSPECIFIED');

  /// SendMessageRequest, answered with SendMessageResponse.
  static const Command COMMAND_SEND_MESSAGE =
      Command._(65537, _omitEnumNames ? '' : 'COMMAND_SEND_MESSAGE');

  /// MarkReadRequest, answered with MarkReadResponse.
  static const Command COMMAND_MARK_READ =
      Command._(65538, _omitEnumNames ? '' : 'COMMAND_MARK_READ');

  /// TypingRequest, answered with TypingResponse.
  static const Command COMMAND_TYPING = Command._(65539, _omitEnumNames ? '' : 'COMMAND_TYPING');

  /// SyncRequest, answered with SyncResponse.
  static const Command COMMAND_SYNC = Command._(65540, _omitEnumNames ? '' : 'COMMAND_SYNC');

  /// PullMessagesRequest, answered with PullMessagesResponse.
  static const Command COMMAND_PULL_MESSAGES =
      Command._(65541, _omitEnumNames ? '' : 'COMMAND_PULL_MESSAGES');

  /// RecallMessageRequest, answered with RecallMessageResponse.
  static const Command COMMAND_RECALL_MESSAGE =
      Command._(65542, _omitEnumNames ? '' : 'COMMAND_RECALL_MESSAGE');

  /// EditMessageRequest, answered with EditMessageResponse.
  static const Command COMMAND_EDIT_MESSAGE =
      Command._(65543, _omitEnumNames ? '' : 'COMMAND_EDIT_MESSAGE');

  /// MessagePush: a message or event of a conversation, with its seq.
  static const Command COMMAND_MESSAGE_PUSH =
      Command._(98305, _omitEnumNames ? '' : 'COMMAND_MESSAGE_PUSH');

  /// ConversationNotice: a large group has new messages up to max_seq.
  static const Command COMMAND_CONVERSATION_NOTICE =
      Command._(98306, _omitEnumNames ? '' : 'COMMAND_CONVERSATION_NOTICE');

  /// ReadReceipt: another member read up to read_seq.
  static const Command COMMAND_READ_RECEIPT =
      Command._(98307, _omitEnumNames ? '' : 'COMMAND_READ_RECEIPT');

  /// TypingNotice: another member is typing.
  static const Command COMMAND_TYPING_NOTICE =
      Command._(98308, _omitEnumNames ? '' : 'COMMAND_TYPING_NOTICE');

  /// ChangeNotice: the user's change log grew; call Sync.
  static const Command COMMAND_CHANGE_NOTICE =
      Command._(98309, _omitEnumNames ? '' : 'COMMAND_CHANGE_NOTICE');

  static const $core.List<Command> values = <Command>[
    COMMAND_UNSPECIFIED,
    COMMAND_SEND_MESSAGE,
    COMMAND_MARK_READ,
    COMMAND_TYPING,
    COMMAND_SYNC,
    COMMAND_PULL_MESSAGES,
    COMMAND_RECALL_MESSAGE,
    COMMAND_EDIT_MESSAGE,
    COMMAND_MESSAGE_PUSH,
    COMMAND_CONVERSATION_NOTICE,
    COMMAND_READ_RECEIPT,
    COMMAND_TYPING_NOTICE,
    COMMAND_CHANGE_NOTICE,
  ];

  static final $core.Map<$core.int, Command> _byValue = $pb.ProtobufEnum.initByValue(values);
  static Command? valueOf($core.int value) => _byValue[value];

  const Command._(super.value, super.name);
}

const $core.bool _omitEnumNames = $core.bool.fromEnvironment('protobuf.omit_enum_names');
