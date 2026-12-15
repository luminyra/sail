// This is a generated file - do not edit.
//
// Generated from lark/chat/v1/chat.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports
// ignore_for_file: unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

import 'package:protobuf/well_known_types/google/protobuf/timestamp.pbjson.dart' as $1;

import 'resources.pbjson.dart' as $0;

@$core.Deprecated('Use directionDescriptor instead')
const Direction$json = {
  '1': 'Direction',
  '2': [
    {'1': 'DIRECTION_UNSPECIFIED', '2': 0},
    {'1': 'DIRECTION_FORWARD', '2': 1},
    {'1': 'DIRECTION_BACKWARD', '2': 2},
  ],
};

/// Descriptor for `Direction`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List directionDescriptor = $convert
    .base64Decode('CglEaXJlY3Rpb24SGQoVRElSRUNUSU9OX1VOU1BFQ0lGSUVEEAASFQoRRElSRUNUSU9OX0ZPUl'
        'dBUkQQARIWChJESVJFQ1RJT05fQkFDS1dBUkQQAg==');

@$core.Deprecated('Use uploadMethodDescriptor instead')
const UploadMethod$json = {
  '1': 'UploadMethod',
  '2': [
    {'1': 'UPLOAD_METHOD_UNSPECIFIED', '2': 0},
    {'1': 'UPLOAD_METHOD_PUT', '2': 1},
    {'1': 'UPLOAD_METHOD_POST', '2': 2},
  ],
};

/// Descriptor for `UploadMethod`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List uploadMethodDescriptor = $convert
    .base64Decode('CgxVcGxvYWRNZXRob2QSHQoZVVBMT0FEX01FVEhPRF9VTlNQRUNJRklFRBAAEhUKEVVQTE9BRF'
        '9NRVRIT0RfUFVUEAESFgoSVVBMT0FEX01FVEhPRF9QT1NUEAI=');

@$core.Deprecated('Use sendMessageRequestDescriptor instead')
const SendMessageRequest$json = {
  '1': 'SendMessageRequest',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'peer_id', '3': 2, '4': 1, '5': 9, '10': 'peerId'},
    {'1': 'client_msg_id', '3': 3, '4': 1, '5': 9, '10': 'clientMsgId'},
    {'1': 'kind', '3': 4, '4': 1, '5': 14, '6': '.lark.chat.v1.MessageKind', '10': 'kind'},
    {'1': 'text', '3': 5, '4': 1, '5': 9, '10': 'text'},
    {
      '1': 'attachment',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.lark.chat.v1.Attachment',
      '10': 'attachment'
    },
    {'1': 'custom', '3': 7, '4': 1, '5': 11, '6': '.lark.chat.v1.Custom', '10': 'custom'},
    {'1': 'mentions', '3': 8, '4': 3, '5': 9, '10': 'mentions'},
    {'1': 'mention_all', '3': 9, '4': 1, '5': 8, '10': 'mentionAll'},
    {'1': 'reply_to_seq', '3': 10, '4': 1, '5': 3, '10': 'replyToSeq'},
  ],
};

/// Descriptor for `SendMessageRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sendMessageRequestDescriptor = $convert
    .base64Decode('ChJTZW5kTWVzc2FnZVJlcXVlc3QSJwoPY29udmVyc2F0aW9uX2lkGAEgASgDUg5jb252ZXJzYX'
        'Rpb25JZBIXCgdwZWVyX2lkGAIgASgJUgZwZWVySWQSIgoNY2xpZW50X21zZ19pZBgDIAEoCVIL'
        'Y2xpZW50TXNnSWQSLQoEa2luZBgEIAEoDjIZLmxhcmsuY2hhdC52MS5NZXNzYWdlS2luZFIEa2'
        'luZBISCgR0ZXh0GAUgASgJUgR0ZXh0EjgKCmF0dGFjaG1lbnQYBiABKAsyGC5sYXJrLmNoYXQu'
        'djEuQXR0YWNobWVudFIKYXR0YWNobWVudBIsCgZjdXN0b20YByABKAsyFC5sYXJrLmNoYXQudj'
        'EuQ3VzdG9tUgZjdXN0b20SGgoIbWVudGlvbnMYCCADKAlSCG1lbnRpb25zEh8KC21lbnRpb25f'
        'YWxsGAkgASgIUgptZW50aW9uQWxsEiAKDHJlcGx5X3RvX3NlcRgKIAEoA1IKcmVwbHlUb1NlcQ'
        '==');

@$core.Deprecated('Use sendMessageResponseDescriptor instead')
const SendMessageResponse$json = {
  '1': 'SendMessageResponse',
  '2': [
    {'1': 'message', '3': 1, '4': 1, '5': 11, '6': '.lark.chat.v1.Message', '10': 'message'},
    {'1': 'duplicate', '3': 2, '4': 1, '5': 8, '10': 'duplicate'},
  ],
};

/// Descriptor for `SendMessageResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sendMessageResponseDescriptor = $convert
    .base64Decode('ChNTZW5kTWVzc2FnZVJlc3BvbnNlEi8KB21lc3NhZ2UYASABKAsyFS5sYXJrLmNoYXQudjEuTW'
        'Vzc2FnZVIHbWVzc2FnZRIcCglkdXBsaWNhdGUYAiABKAhSCWR1cGxpY2F0ZQ==');

@$core.Deprecated('Use pullMessagesRequestDescriptor instead')
const PullMessagesRequest$json = {
  '1': 'PullMessagesRequest',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'from_seq', '3': 2, '4': 1, '5': 3, '10': 'fromSeq'},
    {'1': 'limit', '3': 3, '4': 1, '5': 5, '10': 'limit'},
    {'1': 'direction', '3': 4, '4': 1, '5': 14, '6': '.lark.chat.v1.Direction', '10': 'direction'},
  ],
};

/// Descriptor for `PullMessagesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pullMessagesRequestDescriptor = $convert
    .base64Decode('ChNQdWxsTWVzc2FnZXNSZXF1ZXN0EicKD2NvbnZlcnNhdGlvbl9pZBgBIAEoA1IOY29udmVyc2'
        'F0aW9uSWQSGQoIZnJvbV9zZXEYAiABKANSB2Zyb21TZXESFAoFbGltaXQYAyABKAVSBWxpbWl0'
        'EjUKCWRpcmVjdGlvbhgEIAEoDjIXLmxhcmsuY2hhdC52MS5EaXJlY3Rpb25SCWRpcmVjdGlvbg'
        '==');

@$core.Deprecated('Use pullMessagesResponseDescriptor instead')
const PullMessagesResponse$json = {
  '1': 'PullMessagesResponse',
  '2': [
    {'1': 'messages', '3': 1, '4': 3, '5': 11, '6': '.lark.chat.v1.Message', '10': 'messages'},
    {'1': 'max_seq', '3': 2, '4': 1, '5': 3, '10': 'maxSeq'},
    {'1': 'has_more', '3': 3, '4': 1, '5': 8, '10': 'hasMore'},
  ],
};

/// Descriptor for `PullMessagesResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pullMessagesResponseDescriptor = $convert
    .base64Decode('ChRQdWxsTWVzc2FnZXNSZXNwb25zZRIxCghtZXNzYWdlcxgBIAMoCzIVLmxhcmsuY2hhdC52MS'
        '5NZXNzYWdlUghtZXNzYWdlcxIXCgdtYXhfc2VxGAIgASgDUgZtYXhTZXESGQoIaGFzX21vcmUY'
        'AyABKAhSB2hhc01vcmU=');

@$core.Deprecated('Use markReadRequestDescriptor instead')
const MarkReadRequest$json = {
  '1': 'MarkReadRequest',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'seq', '3': 2, '4': 1, '5': 3, '10': 'seq'},
  ],
};

/// Descriptor for `MarkReadRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List markReadRequestDescriptor = $convert
    .base64Decode('Cg9NYXJrUmVhZFJlcXVlc3QSJwoPY29udmVyc2F0aW9uX2lkGAEgASgDUg5jb252ZXJzYXRpb2'
        '5JZBIQCgNzZXEYAiABKANSA3NlcQ==');

@$core.Deprecated('Use markReadResponseDescriptor instead')
const MarkReadResponse$json = {
  '1': 'MarkReadResponse',
  '2': [
    {'1': 'read_seq', '3': 1, '4': 1, '5': 3, '10': 'readSeq'},
    {'1': 'unread_count', '3': 2, '4': 1, '5': 3, '10': 'unreadCount'},
  ],
};

/// Descriptor for `MarkReadResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List markReadResponseDescriptor = $convert
    .base64Decode('ChBNYXJrUmVhZFJlc3BvbnNlEhkKCHJlYWRfc2VxGAEgASgDUgdyZWFkU2VxEiEKDHVucmVhZF'
        '9jb3VudBgCIAEoA1ILdW5yZWFkQ291bnQ=');

@$core.Deprecated('Use typingRequestDescriptor instead')
const TypingRequest$json = {
  '1': 'TypingRequest',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'typing', '3': 2, '4': 1, '5': 8, '10': 'typing'},
  ],
};

/// Descriptor for `TypingRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List typingRequestDescriptor = $convert
    .base64Decode('Cg1UeXBpbmdSZXF1ZXN0EicKD2NvbnZlcnNhdGlvbl9pZBgBIAEoA1IOY29udmVyc2F0aW9uSW'
        'QSFgoGdHlwaW5nGAIgASgIUgZ0eXBpbmc=');

@$core.Deprecated('Use typingResponseDescriptor instead')
const TypingResponse$json = {
  '1': 'TypingResponse',
};

/// Descriptor for `TypingResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List typingResponseDescriptor =
    $convert.base64Decode('Cg5UeXBpbmdSZXNwb25zZQ==');

@$core.Deprecated('Use syncRequestDescriptor instead')
const SyncRequest$json = {
  '1': 'SyncRequest',
  '2': [
    {'1': 'cursor', '3': 1, '4': 1, '5': 9, '10': 'cursor'},
    {'1': 'limit', '3': 2, '4': 1, '5': 5, '10': 'limit'},
  ],
};

/// Descriptor for `SyncRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List syncRequestDescriptor = $convert
    .base64Decode('CgtTeW5jUmVxdWVzdBIWCgZjdXJzb3IYASABKAlSBmN1cnNvchIUCgVsaW1pdBgCIAEoBVIFbG'
        'ltaXQ=');

@$core.Deprecated('Use syncResponseDescriptor instead')
const SyncResponse$json = {
  '1': 'SyncResponse',
  '2': [
    {'1': 'changes', '3': 1, '4': 3, '5': 11, '6': '.lark.chat.v1.Change', '10': 'changes'},
    {
      '1': 'conversations',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.lark.chat.v1.ConversationActivity',
      '10': 'conversations'
    },
    {'1': 'cursor', '3': 3, '4': 1, '5': 9, '10': 'cursor'},
    {'1': 'has_more', '3': 4, '4': 1, '5': 8, '10': 'hasMore'},
  ],
};

/// Descriptor for `SyncResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List syncResponseDescriptor = $convert
    .base64Decode('CgxTeW5jUmVzcG9uc2USLgoHY2hhbmdlcxgBIAMoCzIULmxhcmsuY2hhdC52MS5DaGFuZ2VSB2'
        'NoYW5nZXMSSAoNY29udmVyc2F0aW9ucxgCIAMoCzIiLmxhcmsuY2hhdC52MS5Db252ZXJzYXRp'
        'b25BY3Rpdml0eVINY29udmVyc2F0aW9ucxIWCgZjdXJzb3IYAyABKAlSBmN1cnNvchIZCghoYX'
        'NfbW9yZRgEIAEoCFIHaGFzTW9yZQ==');

@$core.Deprecated('Use recallMessageRequestDescriptor instead')
const RecallMessageRequest$json = {
  '1': 'RecallMessageRequest',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'seq', '3': 2, '4': 1, '5': 3, '10': 'seq'},
  ],
};

/// Descriptor for `RecallMessageRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List recallMessageRequestDescriptor = $convert
    .base64Decode('ChRSZWNhbGxNZXNzYWdlUmVxdWVzdBInCg9jb252ZXJzYXRpb25faWQYASABKANSDmNvbnZlcn'
        'NhdGlvbklkEhAKA3NlcRgCIAEoA1IDc2Vx');

@$core.Deprecated('Use recallMessageResponseDescriptor instead')
const RecallMessageResponse$json = {
  '1': 'RecallMessageResponse',
  '2': [
    {'1': 'event', '3': 1, '4': 1, '5': 11, '6': '.lark.chat.v1.Message', '10': 'event'},
  ],
};

/// Descriptor for `RecallMessageResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List recallMessageResponseDescriptor = $convert
    .base64Decode('ChVSZWNhbGxNZXNzYWdlUmVzcG9uc2USKwoFZXZlbnQYASABKAsyFS5sYXJrLmNoYXQudjEuTW'
        'Vzc2FnZVIFZXZlbnQ=');

@$core.Deprecated('Use editMessageRequestDescriptor instead')
const EditMessageRequest$json = {
  '1': 'EditMessageRequest',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'seq', '3': 2, '4': 1, '5': 3, '10': 'seq'},
    {'1': 'text', '3': 3, '4': 1, '5': 9, '10': 'text'},
    {'1': 'mentions', '3': 4, '4': 3, '5': 9, '10': 'mentions'},
    {'1': 'mention_all', '3': 5, '4': 1, '5': 8, '10': 'mentionAll'},
  ],
};

/// Descriptor for `EditMessageRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List editMessageRequestDescriptor = $convert
    .base64Decode('ChJFZGl0TWVzc2FnZVJlcXVlc3QSJwoPY29udmVyc2F0aW9uX2lkGAEgASgDUg5jb252ZXJzYX'
        'Rpb25JZBIQCgNzZXEYAiABKANSA3NlcRISCgR0ZXh0GAMgASgJUgR0ZXh0EhoKCG1lbnRpb25z'
        'GAQgAygJUghtZW50aW9ucxIfCgttZW50aW9uX2FsbBgFIAEoCFIKbWVudGlvbkFsbA==');

@$core.Deprecated('Use editMessageResponseDescriptor instead')
const EditMessageResponse$json = {
  '1': 'EditMessageResponse',
  '2': [
    {'1': 'event', '3': 1, '4': 1, '5': 11, '6': '.lark.chat.v1.Message', '10': 'event'},
  ],
};

/// Descriptor for `EditMessageResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List editMessageResponseDescriptor = $convert
    .base64Decode('ChNFZGl0TWVzc2FnZVJlc3BvbnNlEisKBWV2ZW50GAEgASgLMhUubGFyay5jaGF0LnYxLk1lc3'
        'NhZ2VSBWV2ZW50');

@$core.Deprecated('Use createDirectConversationRequestDescriptor instead')
const CreateDirectConversationRequest$json = {
  '1': 'CreateDirectConversationRequest',
  '2': [
    {'1': 'peer_id', '3': 1, '4': 1, '5': 9, '10': 'peerId'},
  ],
};

/// Descriptor for `CreateDirectConversationRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createDirectConversationRequestDescriptor = $convert
    .base64Decode('Ch9DcmVhdGVEaXJlY3RDb252ZXJzYXRpb25SZXF1ZXN0EhcKB3BlZXJfaWQYASABKAlSBnBlZX'
        'JJZA==');

@$core.Deprecated('Use createGroupRequestDescriptor instead')
const CreateGroupRequest$json = {
  '1': 'CreateGroupRequest',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'avatar_key', '3': 2, '4': 1, '5': 9, '10': 'avatarKey'},
    {'1': 'member_ids', '3': 3, '4': 3, '5': 9, '10': 'memberIds'},
  ],
};

/// Descriptor for `CreateGroupRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createGroupRequestDescriptor = $convert
    .base64Decode('ChJDcmVhdGVHcm91cFJlcXVlc3QSEgoEbmFtZRgBIAEoCVIEbmFtZRIdCgphdmF0YXJfa2V5GA'
        'IgASgJUglhdmF0YXJLZXkSHQoKbWVtYmVyX2lkcxgDIAMoCVIJbWVtYmVySWRz');

@$core.Deprecated('Use getConversationRequestDescriptor instead')
const GetConversationRequest$json = {
  '1': 'GetConversationRequest',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
  ],
};

/// Descriptor for `GetConversationRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getConversationRequestDescriptor = $convert
    .base64Decode('ChZHZXRDb252ZXJzYXRpb25SZXF1ZXN0EicKD2NvbnZlcnNhdGlvbl9pZBgBIAEoA1IOY29udm'
        'Vyc2F0aW9uSWQ=');

@$core.Deprecated('Use listConversationsRequestDescriptor instead')
const ListConversationsRequest$json = {
  '1': 'ListConversationsRequest',
  '2': [
    {'1': 'page_size', '3': 1, '4': 1, '5': 5, '10': 'pageSize'},
    {'1': 'page_token', '3': 2, '4': 1, '5': 9, '10': 'pageToken'},
  ],
};

/// Descriptor for `ListConversationsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listConversationsRequestDescriptor = $convert
    .base64Decode('ChhMaXN0Q29udmVyc2F0aW9uc1JlcXVlc3QSGwoJcGFnZV9zaXplGAEgASgFUghwYWdlU2l6ZR'
        'IdCgpwYWdlX3Rva2VuGAIgASgJUglwYWdlVG9rZW4=');

@$core.Deprecated('Use listConversationsResponseDescriptor instead')
const ListConversationsResponse$json = {
  '1': 'ListConversationsResponse',
  '2': [
    {
      '1': 'conversations',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.lark.chat.v1.Conversation',
      '10': 'conversations'
    },
    {'1': 'next_page_token', '3': 2, '4': 1, '5': 9, '10': 'nextPageToken'},
  ],
};

/// Descriptor for `ListConversationsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listConversationsResponseDescriptor = $convert
    .base64Decode('ChlMaXN0Q29udmVyc2F0aW9uc1Jlc3BvbnNlEkAKDWNvbnZlcnNhdGlvbnMYASADKAsyGi5sYX'
        'JrLmNoYXQudjEuQ29udmVyc2F0aW9uUg1jb252ZXJzYXRpb25zEiYKD25leHRfcGFnZV90b2tl'
        'bhgCIAEoCVINbmV4dFBhZ2VUb2tlbg==');

@$core.Deprecated('Use updateGroupRequestDescriptor instead')
const UpdateGroupRequest$json = {
  '1': 'UpdateGroupRequest',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '9': 0, '10': 'name', '17': true},
    {'1': 'avatar_key', '3': 3, '4': 1, '5': 9, '9': 1, '10': 'avatarKey', '17': true},
  ],
  '8': [
    {'1': '_name'},
    {'1': '_avatar_key'},
  ],
};

/// Descriptor for `UpdateGroupRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateGroupRequestDescriptor = $convert
    .base64Decode('ChJVcGRhdGVHcm91cFJlcXVlc3QSJwoPY29udmVyc2F0aW9uX2lkGAEgASgDUg5jb252ZXJzYX'
        'Rpb25JZBIXCgRuYW1lGAIgASgJSABSBG5hbWWIAQESIgoKYXZhdGFyX2tleRgDIAEoCUgBUglh'
        'dmF0YXJLZXmIAQFCBwoFX25hbWVCDQoLX2F2YXRhcl9rZXk=');

@$core.Deprecated('Use disbandGroupRequestDescriptor instead')
const DisbandGroupRequest$json = {
  '1': 'DisbandGroupRequest',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
  ],
};

/// Descriptor for `DisbandGroupRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List disbandGroupRequestDescriptor = $convert
    .base64Decode('ChNEaXNiYW5kR3JvdXBSZXF1ZXN0EicKD2NvbnZlcnNhdGlvbl9pZBgBIAEoA1IOY29udmVyc2'
        'F0aW9uSWQ=');

@$core.Deprecated('Use disbandGroupResponseDescriptor instead')
const DisbandGroupResponse$json = {
  '1': 'DisbandGroupResponse',
};

/// Descriptor for `DisbandGroupResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List disbandGroupResponseDescriptor =
    $convert.base64Decode('ChREaXNiYW5kR3JvdXBSZXNwb25zZQ==');

@$core.Deprecated('Use hideConversationRequestDescriptor instead')
const HideConversationRequest$json = {
  '1': 'HideConversationRequest',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
  ],
};

/// Descriptor for `HideConversationRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List hideConversationRequestDescriptor = $convert
    .base64Decode('ChdIaWRlQ29udmVyc2F0aW9uUmVxdWVzdBInCg9jb252ZXJzYXRpb25faWQYASABKANSDmNvbn'
        'ZlcnNhdGlvbklk');

@$core.Deprecated('Use hideConversationResponseDescriptor instead')
const HideConversationResponse$json = {
  '1': 'HideConversationResponse',
};

/// Descriptor for `HideConversationResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List hideConversationResponseDescriptor =
    $convert.base64Decode('ChhIaWRlQ29udmVyc2F0aW9uUmVzcG9uc2U=');

@$core.Deprecated('Use setMutedRequestDescriptor instead')
const SetMutedRequest$json = {
  '1': 'SetMutedRequest',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'muted', '3': 2, '4': 1, '5': 8, '10': 'muted'},
  ],
};

/// Descriptor for `SetMutedRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setMutedRequestDescriptor = $convert
    .base64Decode('Cg9TZXRNdXRlZFJlcXVlc3QSJwoPY29udmVyc2F0aW9uX2lkGAEgASgDUg5jb252ZXJzYXRpb2'
        '5JZBIUCgVtdXRlZBgCIAEoCFIFbXV0ZWQ=');

@$core.Deprecated('Use setMutedResponseDescriptor instead')
const SetMutedResponse$json = {
  '1': 'SetMutedResponse',
};

/// Descriptor for `SetMutedResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setMutedResponseDescriptor =
    $convert.base64Decode('ChBTZXRNdXRlZFJlc3BvbnNl');

@$core.Deprecated('Use listMembersRequestDescriptor instead')
const ListMembersRequest$json = {
  '1': 'ListMembersRequest',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'page_size', '3': 2, '4': 1, '5': 5, '10': 'pageSize'},
    {'1': 'page_token', '3': 3, '4': 1, '5': 9, '10': 'pageToken'},
  ],
};

/// Descriptor for `ListMembersRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listMembersRequestDescriptor = $convert
    .base64Decode('ChJMaXN0TWVtYmVyc1JlcXVlc3QSJwoPY29udmVyc2F0aW9uX2lkGAEgASgDUg5jb252ZXJzYX'
        'Rpb25JZBIbCglwYWdlX3NpemUYAiABKAVSCHBhZ2VTaXplEh0KCnBhZ2VfdG9rZW4YAyABKAlS'
        'CXBhZ2VUb2tlbg==');

@$core.Deprecated('Use listMembersResponseDescriptor instead')
const ListMembersResponse$json = {
  '1': 'ListMembersResponse',
  '2': [
    {'1': 'members', '3': 1, '4': 3, '5': 11, '6': '.lark.chat.v1.Member', '10': 'members'},
    {'1': 'next_page_token', '3': 2, '4': 1, '5': 9, '10': 'nextPageToken'},
  ],
};

/// Descriptor for `ListMembersResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listMembersResponseDescriptor = $convert
    .base64Decode('ChNMaXN0TWVtYmVyc1Jlc3BvbnNlEi4KB21lbWJlcnMYASADKAsyFC5sYXJrLmNoYXQudjEuTW'
        'VtYmVyUgdtZW1iZXJzEiYKD25leHRfcGFnZV90b2tlbhgCIAEoCVINbmV4dFBhZ2VUb2tlbg==');

@$core.Deprecated('Use addMembersRequestDescriptor instead')
const AddMembersRequest$json = {
  '1': 'AddMembersRequest',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'user_ids', '3': 2, '4': 3, '5': 9, '10': 'userIds'},
  ],
};

/// Descriptor for `AddMembersRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List addMembersRequestDescriptor = $convert
    .base64Decode('ChFBZGRNZW1iZXJzUmVxdWVzdBInCg9jb252ZXJzYXRpb25faWQYASABKANSDmNvbnZlcnNhdG'
        'lvbklkEhkKCHVzZXJfaWRzGAIgAygJUgd1c2VySWRz');

@$core.Deprecated('Use addMembersResponseDescriptor instead')
const AddMembersResponse$json = {
  '1': 'AddMembersResponse',
  '2': [
    {'1': 'added_ids', '3': 1, '4': 3, '5': 9, '10': 'addedIds'},
  ],
};

/// Descriptor for `AddMembersResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List addMembersResponseDescriptor =
    $convert.base64Decode('ChJBZGRNZW1iZXJzUmVzcG9uc2USGwoJYWRkZWRfaWRzGAEgAygJUghhZGRlZElkcw==');

@$core.Deprecated('Use removeMemberRequestDescriptor instead')
const RemoveMemberRequest$json = {
  '1': 'RemoveMemberRequest',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'user_id', '3': 2, '4': 1, '5': 9, '10': 'userId'},
  ],
};

/// Descriptor for `RemoveMemberRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List removeMemberRequestDescriptor = $convert
    .base64Decode('ChNSZW1vdmVNZW1iZXJSZXF1ZXN0EicKD2NvbnZlcnNhdGlvbl9pZBgBIAEoA1IOY29udmVyc2'
        'F0aW9uSWQSFwoHdXNlcl9pZBgCIAEoCVIGdXNlcklk');

@$core.Deprecated('Use removeMemberResponseDescriptor instead')
const RemoveMemberResponse$json = {
  '1': 'RemoveMemberResponse',
};

/// Descriptor for `RemoveMemberResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List removeMemberResponseDescriptor =
    $convert.base64Decode('ChRSZW1vdmVNZW1iZXJSZXNwb25zZQ==');

@$core.Deprecated('Use leaveConversationRequestDescriptor instead')
const LeaveConversationRequest$json = {
  '1': 'LeaveConversationRequest',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
  ],
};

/// Descriptor for `LeaveConversationRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List leaveConversationRequestDescriptor = $convert
    .base64Decode('ChhMZWF2ZUNvbnZlcnNhdGlvblJlcXVlc3QSJwoPY29udmVyc2F0aW9uX2lkGAEgASgDUg5jb2'
        '52ZXJzYXRpb25JZA==');

@$core.Deprecated('Use leaveConversationResponseDescriptor instead')
const LeaveConversationResponse$json = {
  '1': 'LeaveConversationResponse',
};

/// Descriptor for `LeaveConversationResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List leaveConversationResponseDescriptor =
    $convert.base64Decode('ChlMZWF2ZUNvbnZlcnNhdGlvblJlc3BvbnNl');

@$core.Deprecated('Use setMemberRoleRequestDescriptor instead')
const SetMemberRoleRequest$json = {
  '1': 'SetMemberRoleRequest',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'user_id', '3': 2, '4': 1, '5': 9, '10': 'userId'},
    {'1': 'role', '3': 3, '4': 1, '5': 14, '6': '.lark.chat.v1.Role', '10': 'role'},
  ],
};

/// Descriptor for `SetMemberRoleRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setMemberRoleRequestDescriptor = $convert
    .base64Decode('ChRTZXRNZW1iZXJSb2xlUmVxdWVzdBInCg9jb252ZXJzYXRpb25faWQYASABKANSDmNvbnZlcn'
        'NhdGlvbklkEhcKB3VzZXJfaWQYAiABKAlSBnVzZXJJZBImCgRyb2xlGAMgASgOMhIubGFyay5j'
        'aGF0LnYxLlJvbGVSBHJvbGU=');

@$core.Deprecated('Use setMemberRoleResponseDescriptor instead')
const SetMemberRoleResponse$json = {
  '1': 'SetMemberRoleResponse',
};

/// Descriptor for `SetMemberRoleResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setMemberRoleResponseDescriptor =
    $convert.base64Decode('ChVTZXRNZW1iZXJSb2xlUmVzcG9uc2U=');

@$core.Deprecated('Use transferOwnershipRequestDescriptor instead')
const TransferOwnershipRequest$json = {
  '1': 'TransferOwnershipRequest',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'user_id', '3': 2, '4': 1, '5': 9, '10': 'userId'},
  ],
};

/// Descriptor for `TransferOwnershipRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List transferOwnershipRequestDescriptor = $convert
    .base64Decode('ChhUcmFuc2Zlck93bmVyc2hpcFJlcXVlc3QSJwoPY29udmVyc2F0aW9uX2lkGAEgASgDUg5jb2'
        '52ZXJzYXRpb25JZBIXCgd1c2VyX2lkGAIgASgJUgZ1c2VySWQ=');

@$core.Deprecated('Use transferOwnershipResponseDescriptor instead')
const TransferOwnershipResponse$json = {
  '1': 'TransferOwnershipResponse',
};

/// Descriptor for `TransferOwnershipResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List transferOwnershipResponseDescriptor =
    $convert.base64Decode('ChlUcmFuc2Zlck93bmVyc2hpcFJlc3BvbnNl');

@$core.Deprecated('Use createUploadRequestDescriptor instead')
const CreateUploadRequest$json = {
  '1': 'CreateUploadRequest',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'kind', '3': 2, '4': 1, '5': 14, '6': '.lark.chat.v1.MessageKind', '10': 'kind'},
    {'1': 'content_type', '3': 3, '4': 1, '5': 9, '10': 'contentType'},
    {'1': 'size', '3': 4, '4': 1, '5': 3, '10': 'size'},
    {'1': 'method', '3': 5, '4': 1, '5': 14, '6': '.lark.chat.v1.UploadMethod', '10': 'method'},
  ],
};

/// Descriptor for `CreateUploadRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createUploadRequestDescriptor = $convert
    .base64Decode('ChNDcmVhdGVVcGxvYWRSZXF1ZXN0EicKD2NvbnZlcnNhdGlvbl9pZBgBIAEoA1IOY29udmVyc2'
        'F0aW9uSWQSLQoEa2luZBgCIAEoDjIZLmxhcmsuY2hhdC52MS5NZXNzYWdlS2luZFIEa2luZBIh'
        'Cgxjb250ZW50X3R5cGUYAyABKAlSC2NvbnRlbnRUeXBlEhIKBHNpemUYBCABKANSBHNpemUSMg'
        'oGbWV0aG9kGAUgASgOMhoubGFyay5jaGF0LnYxLlVwbG9hZE1ldGhvZFIGbWV0aG9k');

@$core.Deprecated('Use createUploadResponseDescriptor instead')
const CreateUploadResponse$json = {
  '1': 'CreateUploadResponse',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'method', '3': 2, '4': 1, '5': 9, '10': 'method'},
    {'1': 'url', '3': 3, '4': 1, '5': 9, '10': 'url'},
    {
      '1': 'headers',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.lark.chat.v1.CreateUploadResponse.HeadersEntry',
      '10': 'headers'
    },
    {
      '1': 'fields',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.lark.chat.v1.CreateUploadResponse.FieldsEntry',
      '10': 'fields'
    },
    {
      '1': 'expire_time',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'expireTime'
    },
  ],
  '3': [CreateUploadResponse_HeadersEntry$json, CreateUploadResponse_FieldsEntry$json],
};

@$core.Deprecated('Use createUploadResponseDescriptor instead')
const CreateUploadResponse_HeadersEntry$json = {
  '1': 'HeadersEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

@$core.Deprecated('Use createUploadResponseDescriptor instead')
const CreateUploadResponse_FieldsEntry$json = {
  '1': 'FieldsEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `CreateUploadResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createUploadResponseDescriptor = $convert
    .base64Decode('ChRDcmVhdGVVcGxvYWRSZXNwb25zZRIQCgNrZXkYASABKAlSA2tleRIWCgZtZXRob2QYAiABKA'
        'lSBm1ldGhvZBIQCgN1cmwYAyABKAlSA3VybBJJCgdoZWFkZXJzGAQgAygLMi8ubGFyay5jaGF0'
        'LnYxLkNyZWF0ZVVwbG9hZFJlc3BvbnNlLkhlYWRlcnNFbnRyeVIHaGVhZGVycxJGCgZmaWVsZH'
        'MYBSADKAsyLi5sYXJrLmNoYXQudjEuQ3JlYXRlVXBsb2FkUmVzcG9uc2UuRmllbGRzRW50cnlS'
        'BmZpZWxkcxI7CgtleHBpcmVfdGltZRgGIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbX'
        'BSCmV4cGlyZVRpbWUaOgoMSGVhZGVyc0VudHJ5EhAKA2tleRgBIAEoCVIDa2V5EhQKBXZhbHVl'
        'GAIgASgJUgV2YWx1ZToCOAEaOQoLRmllbGRzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdm'
        'FsdWUYAiABKAlSBXZhbHVlOgI4AQ==');

@$core.Deprecated('Use getDownloadURLRequestDescriptor instead')
const GetDownloadURLRequest$json = {
  '1': 'GetDownloadURLRequest',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'key', '3': 2, '4': 1, '5': 9, '10': 'key'},
  ],
};

/// Descriptor for `GetDownloadURLRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getDownloadURLRequestDescriptor = $convert
    .base64Decode('ChVHZXREb3dubG9hZFVSTFJlcXVlc3QSJwoPY29udmVyc2F0aW9uX2lkGAEgASgDUg5jb252ZX'
        'JzYXRpb25JZBIQCgNrZXkYAiABKAlSA2tleQ==');

@$core.Deprecated('Use getDownloadURLResponseDescriptor instead')
const GetDownloadURLResponse$json = {
  '1': 'GetDownloadURLResponse',
  '2': [
    {'1': 'url', '3': 1, '4': 1, '5': 9, '10': 'url'},
    {
      '1': 'expire_time',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'expireTime'
    },
  ],
};

/// Descriptor for `GetDownloadURLResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getDownloadURLResponseDescriptor = $convert
    .base64Decode('ChZHZXREb3dubG9hZFVSTFJlc3BvbnNlEhAKA3VybBgBIAEoCVIDdXJsEjsKC2V4cGlyZV90aW'
        '1lGAIgASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcFIKZXhwaXJlVGltZQ==');

const $core.Map<$core.String, $core.dynamic> ChatServiceBase$json = {
  '1': 'ChatService',
  '2': [
    {
      '1': 'SendMessage',
      '2': '.lark.chat.v1.SendMessageRequest',
      '3': '.lark.chat.v1.SendMessageResponse',
      '4': {}
    },
    {
      '1': 'PullMessages',
      '2': '.lark.chat.v1.PullMessagesRequest',
      '3': '.lark.chat.v1.PullMessagesResponse',
      '4': {}
    },
    {
      '1': 'MarkRead',
      '2': '.lark.chat.v1.MarkReadRequest',
      '3': '.lark.chat.v1.MarkReadResponse',
      '4': {}
    },
    {
      '1': 'Typing',
      '2': '.lark.chat.v1.TypingRequest',
      '3': '.lark.chat.v1.TypingResponse',
      '4': {}
    },
    {'1': 'Sync', '2': '.lark.chat.v1.SyncRequest', '3': '.lark.chat.v1.SyncResponse', '4': {}},
    {
      '1': 'RecallMessage',
      '2': '.lark.chat.v1.RecallMessageRequest',
      '3': '.lark.chat.v1.RecallMessageResponse',
      '4': {}
    },
    {
      '1': 'EditMessage',
      '2': '.lark.chat.v1.EditMessageRequest',
      '3': '.lark.chat.v1.EditMessageResponse',
      '4': {}
    },
    {
      '1': 'CreateDirectConversation',
      '2': '.lark.chat.v1.CreateDirectConversationRequest',
      '3': '.lark.chat.v1.Conversation',
      '4': {}
    },
    {
      '1': 'CreateGroup',
      '2': '.lark.chat.v1.CreateGroupRequest',
      '3': '.lark.chat.v1.Conversation',
      '4': {}
    },
    {
      '1': 'GetConversation',
      '2': '.lark.chat.v1.GetConversationRequest',
      '3': '.lark.chat.v1.Conversation',
      '4': {}
    },
    {
      '1': 'ListConversations',
      '2': '.lark.chat.v1.ListConversationsRequest',
      '3': '.lark.chat.v1.ListConversationsResponse',
      '4': {}
    },
    {
      '1': 'UpdateGroup',
      '2': '.lark.chat.v1.UpdateGroupRequest',
      '3': '.lark.chat.v1.Conversation',
      '4': {}
    },
    {
      '1': 'DisbandGroup',
      '2': '.lark.chat.v1.DisbandGroupRequest',
      '3': '.lark.chat.v1.DisbandGroupResponse',
      '4': {}
    },
    {
      '1': 'HideConversation',
      '2': '.lark.chat.v1.HideConversationRequest',
      '3': '.lark.chat.v1.HideConversationResponse',
      '4': {}
    },
    {
      '1': 'SetMuted',
      '2': '.lark.chat.v1.SetMutedRequest',
      '3': '.lark.chat.v1.SetMutedResponse',
      '4': {}
    },
    {
      '1': 'ListMembers',
      '2': '.lark.chat.v1.ListMembersRequest',
      '3': '.lark.chat.v1.ListMembersResponse',
      '4': {}
    },
    {
      '1': 'AddMembers',
      '2': '.lark.chat.v1.AddMembersRequest',
      '3': '.lark.chat.v1.AddMembersResponse',
      '4': {}
    },
    {
      '1': 'RemoveMember',
      '2': '.lark.chat.v1.RemoveMemberRequest',
      '3': '.lark.chat.v1.RemoveMemberResponse',
      '4': {}
    },
    {
      '1': 'LeaveConversation',
      '2': '.lark.chat.v1.LeaveConversationRequest',
      '3': '.lark.chat.v1.LeaveConversationResponse',
      '4': {}
    },
    {
      '1': 'SetMemberRole',
      '2': '.lark.chat.v1.SetMemberRoleRequest',
      '3': '.lark.chat.v1.SetMemberRoleResponse',
      '4': {}
    },
    {
      '1': 'TransferOwnership',
      '2': '.lark.chat.v1.TransferOwnershipRequest',
      '3': '.lark.chat.v1.TransferOwnershipResponse',
      '4': {}
    },
    {
      '1': 'CreateUpload',
      '2': '.lark.chat.v1.CreateUploadRequest',
      '3': '.lark.chat.v1.CreateUploadResponse',
      '4': {}
    },
    {
      '1': 'GetDownloadURL',
      '2': '.lark.chat.v1.GetDownloadURLRequest',
      '3': '.lark.chat.v1.GetDownloadURLResponse',
      '4': {}
    },
  ],
};

@$core.Deprecated('Use chatServiceDescriptor instead')
const $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>> ChatServiceBase$messageJson =
    {
  '.lark.chat.v1.SendMessageRequest': SendMessageRequest$json,
  '.lark.chat.v1.Attachment': $0.Attachment$json,
  '.lark.chat.v1.Custom': $0.Custom$json,
  '.lark.chat.v1.SendMessageResponse': SendMessageResponse$json,
  '.lark.chat.v1.Message': $0.Message$json,
  '.lark.chat.v1.SystemEvent': $0.SystemEvent$json,
  '.google.protobuf.Timestamp': $1.Timestamp$json,
  '.lark.chat.v1.PullMessagesRequest': PullMessagesRequest$json,
  '.lark.chat.v1.PullMessagesResponse': PullMessagesResponse$json,
  '.lark.chat.v1.MarkReadRequest': MarkReadRequest$json,
  '.lark.chat.v1.MarkReadResponse': MarkReadResponse$json,
  '.lark.chat.v1.TypingRequest': TypingRequest$json,
  '.lark.chat.v1.TypingResponse': TypingResponse$json,
  '.lark.chat.v1.SyncRequest': SyncRequest$json,
  '.lark.chat.v1.SyncResponse': SyncResponse$json,
  '.lark.chat.v1.Change': $0.Change$json,
  '.lark.chat.v1.Conversation': $0.Conversation$json,
  '.lark.chat.v1.Membership': $0.Membership$json,
  '.lark.chat.v1.ConversationActivity': $0.ConversationActivity$json,
  '.lark.chat.v1.RecallMessageRequest': RecallMessageRequest$json,
  '.lark.chat.v1.RecallMessageResponse': RecallMessageResponse$json,
  '.lark.chat.v1.EditMessageRequest': EditMessageRequest$json,
  '.lark.chat.v1.EditMessageResponse': EditMessageResponse$json,
  '.lark.chat.v1.CreateDirectConversationRequest': CreateDirectConversationRequest$json,
  '.lark.chat.v1.CreateGroupRequest': CreateGroupRequest$json,
  '.lark.chat.v1.GetConversationRequest': GetConversationRequest$json,
  '.lark.chat.v1.ListConversationsRequest': ListConversationsRequest$json,
  '.lark.chat.v1.ListConversationsResponse': ListConversationsResponse$json,
  '.lark.chat.v1.UpdateGroupRequest': UpdateGroupRequest$json,
  '.lark.chat.v1.DisbandGroupRequest': DisbandGroupRequest$json,
  '.lark.chat.v1.DisbandGroupResponse': DisbandGroupResponse$json,
  '.lark.chat.v1.HideConversationRequest': HideConversationRequest$json,
  '.lark.chat.v1.HideConversationResponse': HideConversationResponse$json,
  '.lark.chat.v1.SetMutedRequest': SetMutedRequest$json,
  '.lark.chat.v1.SetMutedResponse': SetMutedResponse$json,
  '.lark.chat.v1.ListMembersRequest': ListMembersRequest$json,
  '.lark.chat.v1.ListMembersResponse': ListMembersResponse$json,
  '.lark.chat.v1.Member': $0.Member$json,
  '.lark.chat.v1.AddMembersRequest': AddMembersRequest$json,
  '.lark.chat.v1.AddMembersResponse': AddMembersResponse$json,
  '.lark.chat.v1.RemoveMemberRequest': RemoveMemberRequest$json,
  '.lark.chat.v1.RemoveMemberResponse': RemoveMemberResponse$json,
  '.lark.chat.v1.LeaveConversationRequest': LeaveConversationRequest$json,
  '.lark.chat.v1.LeaveConversationResponse': LeaveConversationResponse$json,
  '.lark.chat.v1.SetMemberRoleRequest': SetMemberRoleRequest$json,
  '.lark.chat.v1.SetMemberRoleResponse': SetMemberRoleResponse$json,
  '.lark.chat.v1.TransferOwnershipRequest': TransferOwnershipRequest$json,
  '.lark.chat.v1.TransferOwnershipResponse': TransferOwnershipResponse$json,
  '.lark.chat.v1.CreateUploadRequest': CreateUploadRequest$json,
  '.lark.chat.v1.CreateUploadResponse': CreateUploadResponse$json,
  '.lark.chat.v1.CreateUploadResponse.HeadersEntry': CreateUploadResponse_HeadersEntry$json,
  '.lark.chat.v1.CreateUploadResponse.FieldsEntry': CreateUploadResponse_FieldsEntry$json,
  '.lark.chat.v1.GetDownloadURLRequest': GetDownloadURLRequest$json,
  '.lark.chat.v1.GetDownloadURLResponse': GetDownloadURLResponse$json,
};

/// Descriptor for `ChatService`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List chatServiceDescriptor = $convert
    .base64Decode('CgtDaGF0U2VydmljZRKiAQoLU2VuZE1lc3NhZ2USIC5sYXJrLmNoYXQudjEuU2VuZE1lc3NhZ2'
        'VSZXF1ZXN0GiEubGFyay5jaGF0LnYxLlNlbmRNZXNzYWdlUmVzcG9uc2UiTpr/GgCC0+STAkQi'
        'LC92MS9jb252ZXJzYXRpb25zL3tjb252ZXJzYXRpb25faWR9L21lc3NhZ2VzOgEqWhEiDC92MS'
        '9tZXNzYWdlczoBKhKPAQoMUHVsbE1lc3NhZ2VzEiEubGFyay5jaGF0LnYxLlB1bGxNZXNzYWdl'
        'c1JlcXVlc3QaIi5sYXJrLmNoYXQudjEuUHVsbE1lc3NhZ2VzUmVzcG9uc2UiOJr/GgCC0+STAi'
        '4SLC92MS9jb252ZXJzYXRpb25zL3tjb252ZXJzYXRpb25faWR9L21lc3NhZ2VzEoYBCghNYXJr'
        'UmVhZBIdLmxhcmsuY2hhdC52MS5NYXJrUmVhZFJlcXVlc3QaHi5sYXJrLmNoYXQudjEuTWFya1'
        'JlYWRSZXNwb25zZSI7mv8aAILT5JMCMSIsL3YxL2NvbnZlcnNhdGlvbnMve2NvbnZlcnNhdGlv'
        'bl9pZH06bWFya1JlYWQ6ASoSfgoGVHlwaW5nEhsubGFyay5jaGF0LnYxLlR5cGluZ1JlcXVlc3'
        'QaHC5sYXJrLmNoYXQudjEuVHlwaW5nUmVzcG9uc2UiOZr/GgCC0+STAi8iKi92MS9jb252ZXJz'
        'YXRpb25zL3tjb252ZXJzYXRpb25faWR9OnR5cGluZzoBKhJWCgRTeW5jEhkubGFyay5jaGF0Ln'
        'YxLlN5bmNSZXF1ZXN0GhoubGFyay5jaGF0LnYxLlN5bmNSZXNwb25zZSIXmv8aAILT5JMCDSII'
        'L3YxL3N5bmM6ASoSogEKDVJlY2FsbE1lc3NhZ2USIi5sYXJrLmNoYXQudjEuUmVjYWxsTWVzc2'
        'FnZVJlcXVlc3QaIy5sYXJrLmNoYXQudjEuUmVjYWxsTWVzc2FnZVJlc3BvbnNlIkia/xoAgtPk'
        'kwI+IjkvdjEvY29udmVyc2F0aW9ucy97Y29udmVyc2F0aW9uX2lkfS9tZXNzYWdlcy97c2VxfT'
        'pyZWNhbGw6ASoSmgEKC0VkaXRNZXNzYWdlEiAubGFyay5jaGF0LnYxLkVkaXRNZXNzYWdlUmVx'
        'dWVzdBohLmxhcmsuY2hhdC52MS5FZGl0TWVzc2FnZVJlc3BvbnNlIkaa/xoAgtPkkwI8Ijcvdj'
        'EvY29udmVyc2F0aW9ucy97Y29udmVyc2F0aW9uX2lkfS9tZXNzYWdlcy97c2VxfTplZGl0OgEq'
        'Eo4BChhDcmVhdGVEaXJlY3RDb252ZXJzYXRpb24SLS5sYXJrLmNoYXQudjEuQ3JlYXRlRGlyZW'
        'N0Q29udmVyc2F0aW9uUmVxdWVzdBoaLmxhcmsuY2hhdC52MS5Db252ZXJzYXRpb24iJ5r/GgCC'
        '0+STAh0iGC92MS9jb252ZXJzYXRpb25zOmRpcmVjdDoBKhJzCgtDcmVhdGVHcm91cBIgLmxhcm'
        'suY2hhdC52MS5DcmVhdGVHcm91cFJlcXVlc3QaGi5sYXJrLmNoYXQudjEuQ29udmVyc2F0aW9u'
        'Iiaa/xoAgtPkkwIcIhcvdjEvY29udmVyc2F0aW9uczpncm91cDoBKhKEAQoPR2V0Q29udmVyc2'
        'F0aW9uEiQubGFyay5jaGF0LnYxLkdldENvbnZlcnNhdGlvblJlcXVlc3QaGi5sYXJrLmNoYXQu'
        'djEuQ29udmVyc2F0aW9uIi+a/xoAgtPkkwIlEiMvdjEvY29udmVyc2F0aW9ucy97Y29udmVyc2'
        'F0aW9uX2lkfRKDAQoRTGlzdENvbnZlcnNhdGlvbnMSJi5sYXJrLmNoYXQudjEuTGlzdENvbnZl'
        'cnNhdGlvbnNSZXF1ZXN0GicubGFyay5jaGF0LnYxLkxpc3RDb252ZXJzYXRpb25zUmVzcG9uc2'
        'UiHZr/GgCC0+STAhMSES92MS9jb252ZXJzYXRpb25zEoYBCgtVcGRhdGVHcm91cBIgLmxhcmsu'
        'Y2hhdC52MS5VcGRhdGVHcm91cFJlcXVlc3QaGi5sYXJrLmNoYXQudjEuQ29udmVyc2F0aW9uIj'
        'ma/xoAgtPkkwIvIiovdjEvY29udmVyc2F0aW9ucy97Y29udmVyc2F0aW9uX2lkfTp1cGRhdGU6'
        'ASoSkQEKDERpc2JhbmRHcm91cBIhLmxhcmsuY2hhdC52MS5EaXNiYW5kR3JvdXBSZXF1ZXN0Gi'
        'IubGFyay5jaGF0LnYxLkRpc2JhbmRHcm91cFJlc3BvbnNlIjqa/xoAgtPkkwIwIisvdjEvY29u'
        'dmVyc2F0aW9ucy97Y29udmVyc2F0aW9uX2lkfTpkaXNiYW5kOgEqEpoBChBIaWRlQ29udmVyc2'
        'F0aW9uEiUubGFyay5jaGF0LnYxLkhpZGVDb252ZXJzYXRpb25SZXF1ZXN0GiYubGFyay5jaGF0'
        'LnYxLkhpZGVDb252ZXJzYXRpb25SZXNwb25zZSI3mv8aAILT5JMCLSIoL3YxL2NvbnZlcnNhdG'
        'lvbnMve2NvbnZlcnNhdGlvbl9pZH06aGlkZToBKhKGAQoIU2V0TXV0ZWQSHS5sYXJrLmNoYXQu'
        'djEuU2V0TXV0ZWRSZXF1ZXN0Gh4ubGFyay5jaGF0LnYxLlNldE11dGVkUmVzcG9uc2UiO5r/Gg'
        'CC0+STAjEiLC92MS9jb252ZXJzYXRpb25zL3tjb252ZXJzYXRpb25faWR9OnNldE11dGVkOgEq'
        'EosBCgtMaXN0TWVtYmVycxIgLmxhcmsuY2hhdC52MS5MaXN0TWVtYmVyc1JlcXVlc3QaIS5sYX'
        'JrLmNoYXQudjEuTGlzdE1lbWJlcnNSZXNwb25zZSI3mv8aAILT5JMCLRIrL3YxL2NvbnZlcnNh'
        'dGlvbnMve2NvbnZlcnNhdGlvbl9pZH0vbWVtYmVycxKLAQoKQWRkTWVtYmVycxIfLmxhcmsuY2'
        'hhdC52MS5BZGRNZW1iZXJzUmVxdWVzdBogLmxhcmsuY2hhdC52MS5BZGRNZW1iZXJzUmVzcG9u'
        'c2UiOpr/GgCC0+STAjAiKy92MS9jb252ZXJzYXRpb25zL3tjb252ZXJzYXRpb25faWR9L21lbW'
        'JlcnM6ASoSogEKDFJlbW92ZU1lbWJlchIhLmxhcmsuY2hhdC52MS5SZW1vdmVNZW1iZXJSZXF1'
        'ZXN0GiIubGFyay5jaGF0LnYxLlJlbW92ZU1lbWJlclJlc3BvbnNlIkua/xoAgtPkkwJBIjwvdj'
        'EvY29udmVyc2F0aW9ucy97Y29udmVyc2F0aW9uX2lkfS9tZW1iZXJzL3t1c2VyX2lkfTpyZW1v'
        'dmU6ASoSngEKEUxlYXZlQ29udmVyc2F0aW9uEiYubGFyay5jaGF0LnYxLkxlYXZlQ29udmVyc2'
        'F0aW9uUmVxdWVzdBonLmxhcmsuY2hhdC52MS5MZWF2ZUNvbnZlcnNhdGlvblJlc3BvbnNlIjia'
        '/xoAgtPkkwIuIikvdjEvY29udmVyc2F0aW9ucy97Y29udmVyc2F0aW9uX2lkfTpsZWF2ZToBKh'
        'KmAQoNU2V0TWVtYmVyUm9sZRIiLmxhcmsuY2hhdC52MS5TZXRNZW1iZXJSb2xlUmVxdWVzdBoj'
        'LmxhcmsuY2hhdC52MS5TZXRNZW1iZXJSb2xlUmVzcG9uc2UiTJr/GgCC0+STAkIiPS92MS9jb2'
        '52ZXJzYXRpb25zL3tjb252ZXJzYXRpb25faWR9L21lbWJlcnMve3VzZXJfaWR9OnNldFJvbGU6'
        'ASoSqgEKEVRyYW5zZmVyT3duZXJzaGlwEiYubGFyay5jaGF0LnYxLlRyYW5zZmVyT3duZXJzaG'
        'lwUmVxdWVzdBonLmxhcmsuY2hhdC52MS5UcmFuc2Zlck93bmVyc2hpcFJlc3BvbnNlIkSa/xoA'
        'gtPkkwI6IjUvdjEvY29udmVyc2F0aW9ucy97Y29udmVyc2F0aW9uX2lkfTp0cmFuc2Zlck93bm'
        'Vyc2hpcDoBKhKRAQoMQ3JlYXRlVXBsb2FkEiEubGFyay5jaGF0LnYxLkNyZWF0ZVVwbG9hZFJl'
        'cXVlc3QaIi5sYXJrLmNoYXQudjEuQ3JlYXRlVXBsb2FkUmVzcG9uc2UiOpr/GgCC0+STAjAiKy'
        '92MS9jb252ZXJzYXRpb25zL3tjb252ZXJzYXRpb25faWR9L3VwbG9hZHM6ASoSlgEKDkdldERv'
        'd25sb2FkVVJMEiMubGFyay5jaGF0LnYxLkdldERvd25sb2FkVVJMUmVxdWVzdBokLmxhcmsuY2'
        'hhdC52MS5HZXREb3dubG9hZFVSTFJlc3BvbnNlIjma/xoAgtPkkwIvEi0vdjEvY29udmVyc2F0'
        'aW9ucy97Y29udmVyc2F0aW9uX2lkfS9kb3dubG9hZHM=');
