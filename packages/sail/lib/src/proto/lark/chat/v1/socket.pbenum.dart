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

  /// CreateDirectConversationRequest, answered with Conversation.
  static const Command COMMAND_CREATE_DIRECT_CONVERSATION =
      Command._(65544, _omitEnumNames ? '' : 'COMMAND_CREATE_DIRECT_CONVERSATION');

  /// CreateGroupRequest, answered with Conversation.
  static const Command COMMAND_CREATE_GROUP =
      Command._(65545, _omitEnumNames ? '' : 'COMMAND_CREATE_GROUP');

  /// GetConversationRequest, answered with Conversation.
  static const Command COMMAND_GET_CONVERSATION =
      Command._(65546, _omitEnumNames ? '' : 'COMMAND_GET_CONVERSATION');

  /// ListConversationsRequest, answered with ListConversationsResponse.
  static const Command COMMAND_LIST_CONVERSATIONS =
      Command._(65547, _omitEnumNames ? '' : 'COMMAND_LIST_CONVERSATIONS');

  /// UpdateGroupRequest, answered with Conversation.
  static const Command COMMAND_UPDATE_GROUP =
      Command._(65548, _omitEnumNames ? '' : 'COMMAND_UPDATE_GROUP');

  /// DisbandGroupRequest, answered with DisbandGroupResponse.
  static const Command COMMAND_DISBAND_GROUP =
      Command._(65549, _omitEnumNames ? '' : 'COMMAND_DISBAND_GROUP');

  /// HideConversationRequest, answered with HideConversationResponse.
  static const Command COMMAND_HIDE_CONVERSATION =
      Command._(65550, _omitEnumNames ? '' : 'COMMAND_HIDE_CONVERSATION');

  /// SetMutedRequest, answered with SetMutedResponse.
  static const Command COMMAND_SET_MUTED =
      Command._(65551, _omitEnumNames ? '' : 'COMMAND_SET_MUTED');

  /// ListMembersRequest, answered with ListMembersResponse.
  static const Command COMMAND_LIST_MEMBERS =
      Command._(65552, _omitEnumNames ? '' : 'COMMAND_LIST_MEMBERS');

  /// AddMembersRequest, answered with AddMembersResponse.
  static const Command COMMAND_ADD_MEMBERS =
      Command._(65553, _omitEnumNames ? '' : 'COMMAND_ADD_MEMBERS');

  /// RemoveMemberRequest, answered with RemoveMemberResponse.
  static const Command COMMAND_REMOVE_MEMBER =
      Command._(65554, _omitEnumNames ? '' : 'COMMAND_REMOVE_MEMBER');

  /// LeaveConversationRequest, answered with LeaveConversationResponse.
  static const Command COMMAND_LEAVE_CONVERSATION =
      Command._(65555, _omitEnumNames ? '' : 'COMMAND_LEAVE_CONVERSATION');

  /// SetMemberRoleRequest, answered with SetMemberRoleResponse.
  static const Command COMMAND_SET_MEMBER_ROLE =
      Command._(65556, _omitEnumNames ? '' : 'COMMAND_SET_MEMBER_ROLE');

  /// TransferOwnershipRequest, answered with TransferOwnershipResponse.
  static const Command COMMAND_TRANSFER_OWNERSHIP =
      Command._(65557, _omitEnumNames ? '' : 'COMMAND_TRANSFER_OWNERSHIP');

  /// CreateUploadRequest, answered with CreateUploadResponse.
  static const Command COMMAND_CREATE_UPLOAD =
      Command._(65558, _omitEnumNames ? '' : 'COMMAND_CREATE_UPLOAD');

  /// GetDownloadURLRequest, answered with GetDownloadURLResponse.
  static const Command COMMAND_GET_DOWNLOAD_URL =
      Command._(65559, _omitEnumNames ? '' : 'COMMAND_GET_DOWNLOAD_URL');

  /// SetMemberSilenceRequest, answered with SetMemberSilenceResponse.
  static const Command COMMAND_SET_MEMBER_SILENCE =
      Command._(65560, _omitEnumNames ? '' : 'COMMAND_SET_MEMBER_SILENCE');

  /// SetGroupSilenceRequest, answered with Conversation.
  static const Command COMMAND_SET_GROUP_SILENCE =
      Command._(65561, _omitEnumNames ? '' : 'COMMAND_SET_GROUP_SILENCE');

  /// ClearHistoryRequest, answered with ClearHistoryResponse.
  static const Command COMMAND_CLEAR_HISTORY =
      Command._(65562, _omitEnumNames ? '' : 'COMMAND_CLEAR_HISTORY');

  /// SetPinnedRequest, answered with SetPinnedResponse.
  static const Command COMMAND_SET_PINNED =
      Command._(65563, _omitEnumNames ? '' : 'COMMAND_SET_PINNED');

  /// StartStreamRequest, answered with StartStreamResponse.
  static const Command COMMAND_START_STREAM =
      Command._(65564, _omitEnumNames ? '' : 'COMMAND_START_STREAM');

  /// AppendStreamRequest, answered with AppendStreamResponse.
  static const Command COMMAND_APPEND_STREAM =
      Command._(65565, _omitEnumNames ? '' : 'COMMAND_APPEND_STREAM');

  /// FinishStreamRequest, answered with FinishStreamResponse.
  static const Command COMMAND_FINISH_STREAM =
      Command._(65566, _omitEnumNames ? '' : 'COMMAND_FINISH_STREAM');

  /// AbortStreamRequest, answered with Stream.
  static const Command COMMAND_ABORT_STREAM =
      Command._(65567, _omitEnumNames ? '' : 'COMMAND_ABORT_STREAM');

  /// ListStreamsRequest, answered with ListStreamsResponse.
  static const Command COMMAND_LIST_STREAMS =
      Command._(65568, _omitEnumNames ? '' : 'COMMAND_LIST_STREAMS');

  /// GetStreamRequest, answered with Stream.
  static const Command COMMAND_GET_STREAM =
      Command._(65569, _omitEnumNames ? '' : 'COMMAND_GET_STREAM');

  /// SearchMessagesRequest, answered with SearchMessagesResponse.
  static const Command COMMAND_SEARCH_MESSAGES =
      Command._(65570, _omitEnumNames ? '' : 'COMMAND_SEARCH_MESSAGES');

  /// AddReactionRequest, answered with AddReactionResponse.
  static const Command COMMAND_ADD_REACTION =
      Command._(65571, _omitEnumNames ? '' : 'COMMAND_ADD_REACTION');

  /// RemoveReactionRequest, answered with RemoveReactionResponse.
  static const Command COMMAND_REMOVE_REACTION =
      Command._(65572, _omitEnumNames ? '' : 'COMMAND_REMOVE_REACTION');

  /// ListReactionsRequest, answered with ListReactionsResponse.
  static const Command COMMAND_LIST_REACTIONS =
      Command._(65573, _omitEnumNames ? '' : 'COMMAND_LIST_REACTIONS');

  /// MarkUnreadRequest, answered with MarkUnreadResponse.
  static const Command COMMAND_MARK_UNREAD =
      Command._(65574, _omitEnumNames ? '' : 'COMMAND_MARK_UNREAD');

  /// UnhideConversationRequest, answered with UnhideConversationResponse.
  static const Command COMMAND_UNHIDE_CONVERSATION =
      Command._(65575, _omitEnumNames ? '' : 'COMMAND_UNHIDE_CONVERSATION');

  /// ReportMessagesRequest, answered with ReportMessagesResponse.
  static const Command COMMAND_REPORT_MESSAGES =
      Command._(65576, _omitEnumNames ? '' : 'COMMAND_REPORT_MESSAGES');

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

  /// StreamDelta: a stream's text grew, or the word filter rewrote it.
  static const Command COMMAND_STREAM_DELTA =
      Command._(98310, _omitEnumNames ? '' : 'COMMAND_STREAM_DELTA');

  /// StreamNotice: a stream started or ended.
  static const Command COMMAND_STREAM_NOTICE =
      Command._(98311, _omitEnumNames ? '' : 'COMMAND_STREAM_NOTICE');

  static const $core.List<Command> values = <Command>[
    COMMAND_UNSPECIFIED,
    COMMAND_SEND_MESSAGE,
    COMMAND_MARK_READ,
    COMMAND_TYPING,
    COMMAND_SYNC,
    COMMAND_PULL_MESSAGES,
    COMMAND_RECALL_MESSAGE,
    COMMAND_EDIT_MESSAGE,
    COMMAND_CREATE_DIRECT_CONVERSATION,
    COMMAND_CREATE_GROUP,
    COMMAND_GET_CONVERSATION,
    COMMAND_LIST_CONVERSATIONS,
    COMMAND_UPDATE_GROUP,
    COMMAND_DISBAND_GROUP,
    COMMAND_HIDE_CONVERSATION,
    COMMAND_SET_MUTED,
    COMMAND_LIST_MEMBERS,
    COMMAND_ADD_MEMBERS,
    COMMAND_REMOVE_MEMBER,
    COMMAND_LEAVE_CONVERSATION,
    COMMAND_SET_MEMBER_ROLE,
    COMMAND_TRANSFER_OWNERSHIP,
    COMMAND_CREATE_UPLOAD,
    COMMAND_GET_DOWNLOAD_URL,
    COMMAND_SET_MEMBER_SILENCE,
    COMMAND_SET_GROUP_SILENCE,
    COMMAND_CLEAR_HISTORY,
    COMMAND_SET_PINNED,
    COMMAND_START_STREAM,
    COMMAND_APPEND_STREAM,
    COMMAND_FINISH_STREAM,
    COMMAND_ABORT_STREAM,
    COMMAND_LIST_STREAMS,
    COMMAND_GET_STREAM,
    COMMAND_SEARCH_MESSAGES,
    COMMAND_ADD_REACTION,
    COMMAND_REMOVE_REACTION,
    COMMAND_LIST_REACTIONS,
    COMMAND_MARK_UNREAD,
    COMMAND_UNHIDE_CONVERSATION,
    COMMAND_REPORT_MESSAGES,
    COMMAND_MESSAGE_PUSH,
    COMMAND_CONVERSATION_NOTICE,
    COMMAND_READ_RECEIPT,
    COMMAND_TYPING_NOTICE,
    COMMAND_CHANGE_NOTICE,
    COMMAND_STREAM_DELTA,
    COMMAND_STREAM_NOTICE,
  ];

  static final $core.Map<$core.int, Command> _byValue = $pb.ProtobufEnum.initByValue(values);
  static Command? valueOf($core.int value) => _byValue[value];

  const Command._(super.value, super.name);
}

const $core.bool _omitEnumNames = $core.bool.fromEnvironment('protobuf.omit_enum_names');
