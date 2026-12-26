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

@$core.Deprecated('Use searchFieldDescriptor instead')
const SearchField$json = {
  '1': 'SearchField',
  '2': [
    {'1': 'SEARCH_FIELD_UNSPECIFIED', '2': 0},
    {'1': 'SEARCH_FIELD_TEXT', '2': 1},
    {'1': 'SEARCH_FIELD_CAPTION', '2': 2},
    {'1': 'SEARCH_FIELD_FILE_NAME', '2': 3},
    {'1': 'SEARCH_FIELD_FALLBACK_TEXT', '2': 4},
  ],
};

/// Descriptor for `SearchField`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List searchFieldDescriptor = $convert
    .base64Decode('CgtTZWFyY2hGaWVsZBIcChhTRUFSQ0hfRklFTERfVU5TUEVDSUZJRUQQABIVChFTRUFSQ0hfRk'
        'lFTERfVEVYVBABEhgKFFNFQVJDSF9GSUVMRF9DQVBUSU9OEAISGgoWU0VBUkNIX0ZJRUxEX0ZJ'
        'TEVfTkFNRRADEh4KGlNFQVJDSF9GSUVMRF9GQUxMQkFDS19URVhUEAQ=');

@$core.Deprecated('Use conversationOrderDescriptor instead')
const ConversationOrder$json = {
  '1': 'ConversationOrder',
  '2': [
    {'1': 'CONVERSATION_ORDER_UNSPECIFIED', '2': 0},
    {'1': 'CONVERSATION_ORDER_PINNED_FIRST', '2': 1},
  ],
};

/// Descriptor for `ConversationOrder`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List conversationOrderDescriptor = $convert
    .base64Decode('ChFDb252ZXJzYXRpb25PcmRlchIiCh5DT05WRVJTQVRJT05fT1JERVJfVU5TUEVDSUZJRUQQAB'
        'IjCh9DT05WRVJTQVRJT05fT1JERVJfUElOTkVEX0ZJUlNUEAE=');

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

@$core.Deprecated('Use searchMessagesRequestDescriptor instead')
const SearchMessagesRequest$json = {
  '1': 'SearchMessagesRequest',
  '2': [
    {'1': 'query', '3': 1, '4': 1, '5': 9, '10': 'query'},
    {'1': 'conversation_id', '3': 2, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'sender_id', '3': 3, '4': 1, '5': 9, '10': 'senderId'},
    {'1': 'kinds', '3': 4, '4': 3, '5': 14, '6': '.lark.chat.v1.MessageKind', '10': 'kinds'},
    {
      '1': 'start_time',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'startTime'
    },
    {'1': 'end_time', '3': 6, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'endTime'},
    {'1': 'page_size', '3': 7, '4': 1, '5': 5, '10': 'pageSize'},
    {'1': 'page_token', '3': 8, '4': 1, '5': 9, '10': 'pageToken'},
  ],
};

/// Descriptor for `SearchMessagesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List searchMessagesRequestDescriptor = $convert
    .base64Decode('ChVTZWFyY2hNZXNzYWdlc1JlcXVlc3QSFAoFcXVlcnkYASABKAlSBXF1ZXJ5EicKD2NvbnZlcn'
        'NhdGlvbl9pZBgCIAEoA1IOY29udmVyc2F0aW9uSWQSGwoJc2VuZGVyX2lkGAMgASgJUghzZW5k'
        'ZXJJZBIvCgVraW5kcxgEIAMoDjIZLmxhcmsuY2hhdC52MS5NZXNzYWdlS2luZFIFa2luZHMSOQ'
        'oKc3RhcnRfdGltZRgFIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSCXN0YXJ0VGlt'
        'ZRI1CghlbmRfdGltZRgGIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSB2VuZFRpbW'
        'USGwoJcGFnZV9zaXplGAcgASgFUghwYWdlU2l6ZRIdCgpwYWdlX3Rva2VuGAggASgJUglwYWdl'
        'VG9rZW4=');

@$core.Deprecated('Use searchMessagesResponseDescriptor instead')
const SearchMessagesResponse$json = {
  '1': 'SearchMessagesResponse',
  '2': [
    {'1': 'hits', '3': 1, '4': 3, '5': 11, '6': '.lark.chat.v1.SearchHit', '10': 'hits'},
    {'1': 'next_page_token', '3': 2, '4': 1, '5': 9, '10': 'nextPageToken'},
  ],
};

/// Descriptor for `SearchMessagesResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List searchMessagesResponseDescriptor = $convert
    .base64Decode('ChZTZWFyY2hNZXNzYWdlc1Jlc3BvbnNlEisKBGhpdHMYASADKAsyFy5sYXJrLmNoYXQudjEuU2'
        'VhcmNoSGl0UgRoaXRzEiYKD25leHRfcGFnZV90b2tlbhgCIAEoCVINbmV4dFBhZ2VUb2tlbg==');

@$core.Deprecated('Use searchHitDescriptor instead')
const SearchHit$json = {
  '1': 'SearchHit',
  '2': [
    {'1': 'message', '3': 1, '4': 1, '5': 11, '6': '.lark.chat.v1.Message', '10': 'message'},
    {
      '1': 'highlights',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.lark.chat.v1.Highlight',
      '10': 'highlights'
    },
  ],
};

/// Descriptor for `SearchHit`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List searchHitDescriptor = $convert
    .base64Decode('CglTZWFyY2hIaXQSLwoHbWVzc2FnZRgBIAEoCzIVLmxhcmsuY2hhdC52MS5NZXNzYWdlUgdtZX'
        'NzYWdlEjcKCmhpZ2hsaWdodHMYAiADKAsyFy5sYXJrLmNoYXQudjEuSGlnaGxpZ2h0UgpoaWdo'
        'bGlnaHRz');

@$core.Deprecated('Use highlightDescriptor instead')
const Highlight$json = {
  '1': 'Highlight',
  '2': [
    {'1': 'field', '3': 1, '4': 1, '5': 14, '6': '.lark.chat.v1.SearchField', '10': 'field'},
    {'1': 'start', '3': 2, '4': 1, '5': 5, '10': 'start'},
    {'1': 'end', '3': 3, '4': 1, '5': 5, '10': 'end'},
  ],
};

/// Descriptor for `Highlight`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List highlightDescriptor = $convert
    .base64Decode('CglIaWdobGlnaHQSLwoFZmllbGQYASABKA4yGS5sYXJrLmNoYXQudjEuU2VhcmNoRmllbGRSBW'
        'ZpZWxkEhQKBXN0YXJ0GAIgASgFUgVzdGFydBIQCgNlbmQYAyABKAVSA2VuZA==');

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

@$core.Deprecated('Use markUnreadRequestDescriptor instead')
const MarkUnreadRequest$json = {
  '1': 'MarkUnreadRequest',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
  ],
};

/// Descriptor for `MarkUnreadRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List markUnreadRequestDescriptor = $convert
    .base64Decode('ChFNYXJrVW5yZWFkUmVxdWVzdBInCg9jb252ZXJzYXRpb25faWQYASABKANSDmNvbnZlcnNhdG'
        'lvbklk');

@$core.Deprecated('Use markUnreadResponseDescriptor instead')
const MarkUnreadResponse$json = {
  '1': 'MarkUnreadResponse',
};

/// Descriptor for `MarkUnreadResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List markUnreadResponseDescriptor =
    $convert.base64Decode('ChJNYXJrVW5yZWFkUmVzcG9uc2U=');

@$core.Deprecated('Use clearHistoryRequestDescriptor instead')
const ClearHistoryRequest$json = {
  '1': 'ClearHistoryRequest',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'through_seq', '3': 2, '4': 1, '5': 3, '10': 'throughSeq'},
  ],
};

/// Descriptor for `ClearHistoryRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List clearHistoryRequestDescriptor = $convert
    .base64Decode('ChNDbGVhckhpc3RvcnlSZXF1ZXN0EicKD2NvbnZlcnNhdGlvbl9pZBgBIAEoA1IOY29udmVyc2'
        'F0aW9uSWQSHwoLdGhyb3VnaF9zZXEYAiABKANSCnRocm91Z2hTZXE=');

@$core.Deprecated('Use clearHistoryResponseDescriptor instead')
const ClearHistoryResponse$json = {
  '1': 'ClearHistoryResponse',
  '2': [
    {'1': 'cleared_through', '3': 1, '4': 1, '5': 3, '10': 'clearedThrough'},
    {'1': 'read_seq', '3': 2, '4': 1, '5': 3, '10': 'readSeq'},
    {'1': 'unread_count', '3': 3, '4': 1, '5': 3, '10': 'unreadCount'},
  ],
};

/// Descriptor for `ClearHistoryResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List clearHistoryResponseDescriptor = $convert
    .base64Decode('ChRDbGVhckhpc3RvcnlSZXNwb25zZRInCg9jbGVhcmVkX3Rocm91Z2gYASABKANSDmNsZWFyZW'
        'RUaHJvdWdoEhkKCHJlYWRfc2VxGAIgASgDUgdyZWFkU2VxEiEKDHVucmVhZF9jb3VudBgDIAEo'
        'A1ILdW5yZWFkQ291bnQ=');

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

@$core.Deprecated('Use addReactionRequestDescriptor instead')
const AddReactionRequest$json = {
  '1': 'AddReactionRequest',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'seq', '3': 2, '4': 1, '5': 3, '10': 'seq'},
    {'1': 'emoji', '3': 3, '4': 1, '5': 9, '10': 'emoji'},
  ],
};

/// Descriptor for `AddReactionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List addReactionRequestDescriptor = $convert
    .base64Decode('ChJBZGRSZWFjdGlvblJlcXVlc3QSJwoPY29udmVyc2F0aW9uX2lkGAEgASgDUg5jb252ZXJzYX'
        'Rpb25JZBIQCgNzZXEYAiABKANSA3NlcRIUCgVlbW9qaRgDIAEoCVIFZW1vamk=');

@$core.Deprecated('Use addReactionResponseDescriptor instead')
const AddReactionResponse$json = {
  '1': 'AddReactionResponse',
  '2': [
    {'1': 'event', '3': 1, '4': 1, '5': 11, '6': '.lark.chat.v1.Message', '10': 'event'},
    {
      '1': 'reactions',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.lark.chat.v1.ReactionCount',
      '10': 'reactions'
    },
  ],
};

/// Descriptor for `AddReactionResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List addReactionResponseDescriptor = $convert
    .base64Decode('ChNBZGRSZWFjdGlvblJlc3BvbnNlEisKBWV2ZW50GAEgASgLMhUubGFyay5jaGF0LnYxLk1lc3'
        'NhZ2VSBWV2ZW50EjkKCXJlYWN0aW9ucxgCIAMoCzIbLmxhcmsuY2hhdC52MS5SZWFjdGlvbkNv'
        'dW50UglyZWFjdGlvbnM=');

@$core.Deprecated('Use removeReactionRequestDescriptor instead')
const RemoveReactionRequest$json = {
  '1': 'RemoveReactionRequest',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'seq', '3': 2, '4': 1, '5': 3, '10': 'seq'},
    {'1': 'emoji', '3': 3, '4': 1, '5': 9, '10': 'emoji'},
  ],
};

/// Descriptor for `RemoveReactionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List removeReactionRequestDescriptor = $convert
    .base64Decode('ChVSZW1vdmVSZWFjdGlvblJlcXVlc3QSJwoPY29udmVyc2F0aW9uX2lkGAEgASgDUg5jb252ZX'
        'JzYXRpb25JZBIQCgNzZXEYAiABKANSA3NlcRIUCgVlbW9qaRgDIAEoCVIFZW1vamk=');

@$core.Deprecated('Use removeReactionResponseDescriptor instead')
const RemoveReactionResponse$json = {
  '1': 'RemoveReactionResponse',
  '2': [
    {'1': 'event', '3': 1, '4': 1, '5': 11, '6': '.lark.chat.v1.Message', '10': 'event'},
    {
      '1': 'reactions',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.lark.chat.v1.ReactionCount',
      '10': 'reactions'
    },
  ],
};

/// Descriptor for `RemoveReactionResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List removeReactionResponseDescriptor = $convert
    .base64Decode('ChZSZW1vdmVSZWFjdGlvblJlc3BvbnNlEisKBWV2ZW50GAEgASgLMhUubGFyay5jaGF0LnYxLk'
        '1lc3NhZ2VSBWV2ZW50EjkKCXJlYWN0aW9ucxgCIAMoCzIbLmxhcmsuY2hhdC52MS5SZWFjdGlv'
        'bkNvdW50UglyZWFjdGlvbnM=');

@$core.Deprecated('Use listReactionsRequestDescriptor instead')
const ListReactionsRequest$json = {
  '1': 'ListReactionsRequest',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'seq', '3': 2, '4': 1, '5': 3, '10': 'seq'},
    {'1': 'emoji', '3': 3, '4': 1, '5': 9, '10': 'emoji'},
    {'1': 'page_size', '3': 4, '4': 1, '5': 5, '10': 'pageSize'},
    {'1': 'page_token', '3': 5, '4': 1, '5': 9, '10': 'pageToken'},
  ],
};

/// Descriptor for `ListReactionsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listReactionsRequestDescriptor = $convert
    .base64Decode('ChRMaXN0UmVhY3Rpb25zUmVxdWVzdBInCg9jb252ZXJzYXRpb25faWQYASABKANSDmNvbnZlcn'
        'NhdGlvbklkEhAKA3NlcRgCIAEoA1IDc2VxEhQKBWVtb2ppGAMgASgJUgVlbW9qaRIbCglwYWdl'
        'X3NpemUYBCABKAVSCHBhZ2VTaXplEh0KCnBhZ2VfdG9rZW4YBSABKAlSCXBhZ2VUb2tlbg==');

@$core.Deprecated('Use listReactionsResponseDescriptor instead')
const ListReactionsResponse$json = {
  '1': 'ListReactionsResponse',
  '2': [
    {'1': 'reactions', '3': 1, '4': 3, '5': 11, '6': '.lark.chat.v1.Reaction', '10': 'reactions'},
    {'1': 'next_page_token', '3': 2, '4': 1, '5': 9, '10': 'nextPageToken'},
  ],
};

/// Descriptor for `ListReactionsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listReactionsResponseDescriptor = $convert
    .base64Decode('ChVMaXN0UmVhY3Rpb25zUmVzcG9uc2USNAoJcmVhY3Rpb25zGAEgAygLMhYubGFyay5jaGF0Ln'
        'YxLlJlYWN0aW9uUglyZWFjdGlvbnMSJgoPbmV4dF9wYWdlX3Rva2VuGAIgASgJUg1uZXh0UGFn'
        'ZVRva2Vu');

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
    {'1': 'client_group_id', '3': 4, '4': 1, '5': 9, '10': 'clientGroupId'},
  ],
};

/// Descriptor for `CreateGroupRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createGroupRequestDescriptor = $convert
    .base64Decode('ChJDcmVhdGVHcm91cFJlcXVlc3QSEgoEbmFtZRgBIAEoCVIEbmFtZRIdCgphdmF0YXJfa2V5GA'
        'IgASgJUglhdmF0YXJLZXkSHQoKbWVtYmVyX2lkcxgDIAMoCVIJbWVtYmVySWRzEiYKD2NsaWVu'
        'dF9ncm91cF9pZBgEIAEoCVINY2xpZW50R3JvdXBJZA==');

@$core.Deprecated('Use getConversationRequestDescriptor instead')
const GetConversationRequest$json = {
  '1': 'GetConversationRequest',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'include_summary', '3': 2, '4': 1, '5': 8, '10': 'includeSummary'},
  ],
};

/// Descriptor for `GetConversationRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getConversationRequestDescriptor = $convert
    .base64Decode('ChZHZXRDb252ZXJzYXRpb25SZXF1ZXN0EicKD2NvbnZlcnNhdGlvbl9pZBgBIAEoA1IOY29udm'
        'Vyc2F0aW9uSWQSJwoPaW5jbHVkZV9zdW1tYXJ5GAIgASgIUg5pbmNsdWRlU3VtbWFyeQ==');

@$core.Deprecated('Use listConversationsRequestDescriptor instead')
const ListConversationsRequest$json = {
  '1': 'ListConversationsRequest',
  '2': [
    {'1': 'page_size', '3': 1, '4': 1, '5': 5, '10': 'pageSize'},
    {'1': 'page_token', '3': 2, '4': 1, '5': 9, '10': 'pageToken'},
    {'1': 'order', '3': 3, '4': 1, '5': 14, '6': '.lark.chat.v1.ConversationOrder', '10': 'order'},
    {'1': 'include_summary', '3': 4, '4': 1, '5': 8, '10': 'includeSummary'},
    {'1': 'attribute_key', '3': 5, '4': 1, '5': 9, '10': 'attributeKey'},
    {'1': 'attribute_value', '3': 6, '4': 1, '5': 9, '10': 'attributeValue'},
  ],
};

/// Descriptor for `ListConversationsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listConversationsRequestDescriptor = $convert
    .base64Decode('ChhMaXN0Q29udmVyc2F0aW9uc1JlcXVlc3QSGwoJcGFnZV9zaXplGAEgASgFUghwYWdlU2l6ZR'
        'IdCgpwYWdlX3Rva2VuGAIgASgJUglwYWdlVG9rZW4SNQoFb3JkZXIYAyABKA4yHy5sYXJrLmNo'
        'YXQudjEuQ29udmVyc2F0aW9uT3JkZXJSBW9yZGVyEicKD2luY2x1ZGVfc3VtbWFyeRgEIAEoCF'
        'IOaW5jbHVkZVN1bW1hcnkSIwoNYXR0cmlidXRlX2tleRgFIAEoCVIMYXR0cmlidXRlS2V5EicK'
        'D2F0dHJpYnV0ZV92YWx1ZRgGIAEoCVIOYXR0cmlidXRlVmFsdWU=');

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

@$core.Deprecated('Use unhideConversationRequestDescriptor instead')
const UnhideConversationRequest$json = {
  '1': 'UnhideConversationRequest',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
  ],
};

/// Descriptor for `UnhideConversationRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List unhideConversationRequestDescriptor = $convert
    .base64Decode('ChlVbmhpZGVDb252ZXJzYXRpb25SZXF1ZXN0EicKD2NvbnZlcnNhdGlvbl9pZBgBIAEoA1IOY2'
        '9udmVyc2F0aW9uSWQ=');

@$core.Deprecated('Use unhideConversationResponseDescriptor instead')
const UnhideConversationResponse$json = {
  '1': 'UnhideConversationResponse',
};

/// Descriptor for `UnhideConversationResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List unhideConversationResponseDescriptor =
    $convert.base64Decode('ChpVbmhpZGVDb252ZXJzYXRpb25SZXNwb25zZQ==');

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

@$core.Deprecated('Use setPinnedRequestDescriptor instead')
const SetPinnedRequest$json = {
  '1': 'SetPinnedRequest',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'pinned', '3': 2, '4': 1, '5': 8, '10': 'pinned'},
  ],
};

/// Descriptor for `SetPinnedRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setPinnedRequestDescriptor = $convert
    .base64Decode('ChBTZXRQaW5uZWRSZXF1ZXN0EicKD2NvbnZlcnNhdGlvbl9pZBgBIAEoA1IOY29udmVyc2F0aW'
        '9uSWQSFgoGcGlubmVkGAIgASgIUgZwaW5uZWQ=');

@$core.Deprecated('Use setPinnedResponseDescriptor instead')
const SetPinnedResponse$json = {
  '1': 'SetPinnedResponse',
  '2': [
    {'1': 'pin_time', '3': 1, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'pinTime'},
  ],
};

/// Descriptor for `SetPinnedResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setPinnedResponseDescriptor = $convert
    .base64Decode('ChFTZXRQaW5uZWRSZXNwb25zZRI1CghwaW5fdGltZRgBIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi'
        '5UaW1lc3RhbXBSB3BpblRpbWU=');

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

@$core.Deprecated('Use setMemberSilenceRequestDescriptor instead')
const SetMemberSilenceRequest$json = {
  '1': 'SetMemberSilenceRequest',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'user_id', '3': 2, '4': 1, '5': 9, '10': 'userId'},
    {'1': 'until', '3': 3, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'until'},
    {'1': 'clear', '3': 4, '4': 1, '5': 8, '10': 'clear'},
  ],
};

/// Descriptor for `SetMemberSilenceRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setMemberSilenceRequestDescriptor = $convert
    .base64Decode('ChdTZXRNZW1iZXJTaWxlbmNlUmVxdWVzdBInCg9jb252ZXJzYXRpb25faWQYASABKANSDmNvbn'
        'ZlcnNhdGlvbklkEhcKB3VzZXJfaWQYAiABKAlSBnVzZXJJZBIwCgV1bnRpbBgDIAEoCzIaLmdv'
        'b2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSBXVudGlsEhQKBWNsZWFyGAQgASgIUgVjbGVhcg==');

@$core.Deprecated('Use setMemberSilenceResponseDescriptor instead')
const SetMemberSilenceResponse$json = {
  '1': 'SetMemberSilenceResponse',
};

/// Descriptor for `SetMemberSilenceResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setMemberSilenceResponseDescriptor =
    $convert.base64Decode('ChhTZXRNZW1iZXJTaWxlbmNlUmVzcG9uc2U=');

@$core.Deprecated('Use setGroupSilenceRequestDescriptor instead')
const SetGroupSilenceRequest$json = {
  '1': 'SetGroupSilenceRequest',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'silence_all', '3': 2, '4': 1, '5': 8, '10': 'silenceAll'},
  ],
};

/// Descriptor for `SetGroupSilenceRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setGroupSilenceRequestDescriptor = $convert
    .base64Decode('ChZTZXRHcm91cFNpbGVuY2VSZXF1ZXN0EicKD2NvbnZlcnNhdGlvbl9pZBgBIAEoA1IOY29udm'
        'Vyc2F0aW9uSWQSHwoLc2lsZW5jZV9hbGwYAiABKAhSCnNpbGVuY2VBbGw=');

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

@$core.Deprecated('Use startStreamRequestDescriptor instead')
const StartStreamRequest$json = {
  '1': 'StartStreamRequest',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'client_msg_id', '3': 2, '4': 1, '5': 9, '10': 'clientMsgId'},
    {'1': 'mentions', '3': 3, '4': 3, '5': 9, '10': 'mentions'},
    {'1': 'mention_all', '3': 4, '4': 1, '5': 8, '10': 'mentionAll'},
    {'1': 'reply_to_seq', '3': 5, '4': 1, '5': 3, '10': 'replyToSeq'},
  ],
};

/// Descriptor for `StartStreamRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List startStreamRequestDescriptor = $convert
    .base64Decode('ChJTdGFydFN0cmVhbVJlcXVlc3QSJwoPY29udmVyc2F0aW9uX2lkGAEgASgDUg5jb252ZXJzYX'
        'Rpb25JZBIiCg1jbGllbnRfbXNnX2lkGAIgASgJUgtjbGllbnRNc2dJZBIaCghtZW50aW9ucxgD'
        'IAMoCVIIbWVudGlvbnMSHwoLbWVudGlvbl9hbGwYBCABKAhSCm1lbnRpb25BbGwSIAoMcmVwbH'
        'lfdG9fc2VxGAUgASgDUgpyZXBseVRvU2Vx');

@$core.Deprecated('Use startStreamResponseDescriptor instead')
const StartStreamResponse$json = {
  '1': 'StartStreamResponse',
  '2': [
    {'1': 'stream', '3': 1, '4': 1, '5': 11, '6': '.lark.chat.v1.Stream', '10': 'stream'},
    {'1': 'duplicate', '3': 2, '4': 1, '5': 8, '10': 'duplicate'},
  ],
};

/// Descriptor for `StartStreamResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List startStreamResponseDescriptor = $convert
    .base64Decode('ChNTdGFydFN0cmVhbVJlc3BvbnNlEiwKBnN0cmVhbRgBIAEoCzIULmxhcmsuY2hhdC52MS5TdH'
        'JlYW1SBnN0cmVhbRIcCglkdXBsaWNhdGUYAiABKAhSCWR1cGxpY2F0ZQ==');

@$core.Deprecated('Use appendStreamRequestDescriptor instead')
const AppendStreamRequest$json = {
  '1': 'AppendStreamRequest',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'stream_id', '3': 2, '4': 1, '5': 3, '10': 'streamId'},
    {'1': 'index', '3': 3, '4': 1, '5': 5, '10': 'index'},
    {'1': 'text', '3': 4, '4': 1, '5': 9, '10': 'text'},
  ],
};

/// Descriptor for `AppendStreamRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List appendStreamRequestDescriptor = $convert
    .base64Decode('ChNBcHBlbmRTdHJlYW1SZXF1ZXN0EicKD2NvbnZlcnNhdGlvbl9pZBgBIAEoA1IOY29udmVyc2'
        'F0aW9uSWQSGwoJc3RyZWFtX2lkGAIgASgDUghzdHJlYW1JZBIUCgVpbmRleBgDIAEoBVIFaW5k'
        'ZXgSEgoEdGV4dBgEIAEoCVIEdGV4dA==');

@$core.Deprecated('Use appendStreamResponseDescriptor instead')
const AppendStreamResponse$json = {
  '1': 'AppendStreamResponse',
  '2': [
    {'1': 'next_index', '3': 1, '4': 1, '5': 5, '10': 'nextIndex'},
    {'1': 'duplicate', '3': 2, '4': 1, '5': 8, '10': 'duplicate'},
    {
      '1': 'expire_time',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'expireTime'
    },
  ],
};

/// Descriptor for `AppendStreamResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List appendStreamResponseDescriptor = $convert
    .base64Decode('ChRBcHBlbmRTdHJlYW1SZXNwb25zZRIdCgpuZXh0X2luZGV4GAEgASgFUgluZXh0SW5kZXgSHA'
        'oJZHVwbGljYXRlGAIgASgIUglkdXBsaWNhdGUSOwoLZXhwaXJlX3RpbWUYAyABKAsyGi5nb29n'
        'bGUucHJvdG9idWYuVGltZXN0YW1wUgpleHBpcmVUaW1l');

@$core.Deprecated('Use finishStreamRequestDescriptor instead')
const FinishStreamRequest$json = {
  '1': 'FinishStreamRequest',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'stream_id', '3': 2, '4': 1, '5': 3, '10': 'streamId'},
    {'1': 'next_index', '3': 3, '4': 1, '5': 5, '10': 'nextIndex'},
  ],
};

/// Descriptor for `FinishStreamRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List finishStreamRequestDescriptor = $convert
    .base64Decode('ChNGaW5pc2hTdHJlYW1SZXF1ZXN0EicKD2NvbnZlcnNhdGlvbl9pZBgBIAEoA1IOY29udmVyc2'
        'F0aW9uSWQSGwoJc3RyZWFtX2lkGAIgASgDUghzdHJlYW1JZBIdCgpuZXh0X2luZGV4GAMgASgF'
        'UgluZXh0SW5kZXg=');

@$core.Deprecated('Use finishStreamResponseDescriptor instead')
const FinishStreamResponse$json = {
  '1': 'FinishStreamResponse',
  '2': [
    {'1': 'message', '3': 1, '4': 1, '5': 11, '6': '.lark.chat.v1.Message', '10': 'message'},
    {'1': 'duplicate', '3': 2, '4': 1, '5': 8, '10': 'duplicate'},
  ],
};

/// Descriptor for `FinishStreamResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List finishStreamResponseDescriptor = $convert
    .base64Decode('ChRGaW5pc2hTdHJlYW1SZXNwb25zZRIvCgdtZXNzYWdlGAEgASgLMhUubGFyay5jaGF0LnYxLk'
        '1lc3NhZ2VSB21lc3NhZ2USHAoJZHVwbGljYXRlGAIgASgIUglkdXBsaWNhdGU=');

@$core.Deprecated('Use abortStreamRequestDescriptor instead')
const AbortStreamRequest$json = {
  '1': 'AbortStreamRequest',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'stream_id', '3': 2, '4': 1, '5': 3, '10': 'streamId'},
  ],
};

/// Descriptor for `AbortStreamRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List abortStreamRequestDescriptor = $convert
    .base64Decode('ChJBYm9ydFN0cmVhbVJlcXVlc3QSJwoPY29udmVyc2F0aW9uX2lkGAEgASgDUg5jb252ZXJzYX'
        'Rpb25JZBIbCglzdHJlYW1faWQYAiABKANSCHN0cmVhbUlk');

@$core.Deprecated('Use listStreamsRequestDescriptor instead')
const ListStreamsRequest$json = {
  '1': 'ListStreamsRequest',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'page_token', '3': 2, '4': 1, '5': 9, '10': 'pageToken'},
  ],
};

/// Descriptor for `ListStreamsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listStreamsRequestDescriptor = $convert
    .base64Decode('ChJMaXN0U3RyZWFtc1JlcXVlc3QSJwoPY29udmVyc2F0aW9uX2lkGAEgASgDUg5jb252ZXJzYX'
        'Rpb25JZBIdCgpwYWdlX3Rva2VuGAIgASgJUglwYWdlVG9rZW4=');

@$core.Deprecated('Use listStreamsResponseDescriptor instead')
const ListStreamsResponse$json = {
  '1': 'ListStreamsResponse',
  '2': [
    {'1': 'streams', '3': 1, '4': 3, '5': 11, '6': '.lark.chat.v1.Stream', '10': 'streams'},
    {'1': 'next_page_token', '3': 2, '4': 1, '5': 9, '10': 'nextPageToken'},
  ],
};

/// Descriptor for `ListStreamsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listStreamsResponseDescriptor = $convert
    .base64Decode('ChNMaXN0U3RyZWFtc1Jlc3BvbnNlEi4KB3N0cmVhbXMYASADKAsyFC5sYXJrLmNoYXQudjEuU3'
        'RyZWFtUgdzdHJlYW1zEiYKD25leHRfcGFnZV90b2tlbhgCIAEoCVINbmV4dFBhZ2VUb2tlbg==');

@$core.Deprecated('Use getStreamRequestDescriptor instead')
const GetStreamRequest$json = {
  '1': 'GetStreamRequest',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'stream_id', '3': 2, '4': 1, '5': 3, '10': 'streamId'},
  ],
};

/// Descriptor for `GetStreamRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getStreamRequestDescriptor = $convert
    .base64Decode('ChBHZXRTdHJlYW1SZXF1ZXN0EicKD2NvbnZlcnNhdGlvbl9pZBgBIAEoA1IOY29udmVyc2F0aW'
        '9uSWQSGwoJc3RyZWFtX2lkGAIgASgDUghzdHJlYW1JZA==');

@$core.Deprecated('Use reportMessagesRequestDescriptor instead')
const ReportMessagesRequest$json = {
  '1': 'ReportMessagesRequest',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'seqs', '3': 2, '4': 3, '5': 3, '10': 'seqs'},
    {'1': 'kind', '3': 3, '4': 1, '5': 9, '10': 'kind'},
    {'1': 'note', '3': 4, '4': 1, '5': 9, '10': 'note'},
  ],
};

/// Descriptor for `ReportMessagesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List reportMessagesRequestDescriptor = $convert
    .base64Decode('ChVSZXBvcnRNZXNzYWdlc1JlcXVlc3QSJwoPY29udmVyc2F0aW9uX2lkGAEgASgDUg5jb252ZX'
        'JzYXRpb25JZBISCgRzZXFzGAIgAygDUgRzZXFzEhIKBGtpbmQYAyABKAlSBGtpbmQSEgoEbm90'
        'ZRgEIAEoCVIEbm90ZQ==');

@$core.Deprecated('Use reportMessagesResponseDescriptor instead')
const ReportMessagesResponse$json = {
  '1': 'ReportMessagesResponse',
  '2': [
    {'1': 'report_id', '3': 1, '4': 1, '5': 3, '10': 'reportId'},
    {'1': 'duplicate', '3': 2, '4': 1, '5': 8, '10': 'duplicate'},
  ],
};

/// Descriptor for `ReportMessagesResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List reportMessagesResponseDescriptor = $convert
    .base64Decode('ChZSZXBvcnRNZXNzYWdlc1Jlc3BvbnNlEhsKCXJlcG9ydF9pZBgBIAEoA1IIcmVwb3J0SWQSHA'
        'oJZHVwbGljYXRlGAIgASgIUglkdXBsaWNhdGU=');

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
      '1': 'SearchMessages',
      '2': '.lark.chat.v1.SearchMessagesRequest',
      '3': '.lark.chat.v1.SearchMessagesResponse',
      '4': {}
    },
    {
      '1': 'MarkRead',
      '2': '.lark.chat.v1.MarkReadRequest',
      '3': '.lark.chat.v1.MarkReadResponse',
      '4': {}
    },
    {
      '1': 'MarkUnread',
      '2': '.lark.chat.v1.MarkUnreadRequest',
      '3': '.lark.chat.v1.MarkUnreadResponse',
      '4': {}
    },
    {
      '1': 'ClearHistory',
      '2': '.lark.chat.v1.ClearHistoryRequest',
      '3': '.lark.chat.v1.ClearHistoryResponse',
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
      '1': 'ReportMessages',
      '2': '.lark.chat.v1.ReportMessagesRequest',
      '3': '.lark.chat.v1.ReportMessagesResponse',
      '4': {}
    },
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
      '1': 'AddReaction',
      '2': '.lark.chat.v1.AddReactionRequest',
      '3': '.lark.chat.v1.AddReactionResponse',
      '4': {}
    },
    {
      '1': 'RemoveReaction',
      '2': '.lark.chat.v1.RemoveReactionRequest',
      '3': '.lark.chat.v1.RemoveReactionResponse',
      '4': {}
    },
    {
      '1': 'ListReactions',
      '2': '.lark.chat.v1.ListReactionsRequest',
      '3': '.lark.chat.v1.ListReactionsResponse',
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
      '1': 'UnhideConversation',
      '2': '.lark.chat.v1.UnhideConversationRequest',
      '3': '.lark.chat.v1.UnhideConversationResponse',
      '4': {}
    },
    {
      '1': 'SetMuted',
      '2': '.lark.chat.v1.SetMutedRequest',
      '3': '.lark.chat.v1.SetMutedResponse',
      '4': {}
    },
    {
      '1': 'SetPinned',
      '2': '.lark.chat.v1.SetPinnedRequest',
      '3': '.lark.chat.v1.SetPinnedResponse',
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
      '1': 'SetMemberSilence',
      '2': '.lark.chat.v1.SetMemberSilenceRequest',
      '3': '.lark.chat.v1.SetMemberSilenceResponse',
      '4': {}
    },
    {
      '1': 'SetGroupSilence',
      '2': '.lark.chat.v1.SetGroupSilenceRequest',
      '3': '.lark.chat.v1.Conversation',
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
    {
      '1': 'StartStream',
      '2': '.lark.chat.v1.StartStreamRequest',
      '3': '.lark.chat.v1.StartStreamResponse',
      '4': {}
    },
    {
      '1': 'AppendStream',
      '2': '.lark.chat.v1.AppendStreamRequest',
      '3': '.lark.chat.v1.AppendStreamResponse',
      '4': {}
    },
    {
      '1': 'FinishStream',
      '2': '.lark.chat.v1.FinishStreamRequest',
      '3': '.lark.chat.v1.FinishStreamResponse',
      '4': {}
    },
    {
      '1': 'AbortStream',
      '2': '.lark.chat.v1.AbortStreamRequest',
      '3': '.lark.chat.v1.Stream',
      '4': {}
    },
    {
      '1': 'ListStreams',
      '2': '.lark.chat.v1.ListStreamsRequest',
      '3': '.lark.chat.v1.ListStreamsResponse',
      '4': {}
    },
    {'1': 'GetStream', '2': '.lark.chat.v1.GetStreamRequest', '3': '.lark.chat.v1.Stream', '4': {}},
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
  '.lark.chat.v1.SystemEvent.AttributesEntry': $0.SystemEvent_AttributesEntry$json,
  '.google.protobuf.Timestamp': $1.Timestamp$json,
  '.lark.chat.v1.ReactionCount': $0.ReactionCount$json,
  '.lark.chat.v1.ReactionChange': $0.ReactionChange$json,
  '.lark.chat.v1.PullMessagesRequest': PullMessagesRequest$json,
  '.lark.chat.v1.PullMessagesResponse': PullMessagesResponse$json,
  '.lark.chat.v1.SearchMessagesRequest': SearchMessagesRequest$json,
  '.lark.chat.v1.SearchMessagesResponse': SearchMessagesResponse$json,
  '.lark.chat.v1.SearchHit': SearchHit$json,
  '.lark.chat.v1.Highlight': Highlight$json,
  '.lark.chat.v1.MarkReadRequest': MarkReadRequest$json,
  '.lark.chat.v1.MarkReadResponse': MarkReadResponse$json,
  '.lark.chat.v1.MarkUnreadRequest': MarkUnreadRequest$json,
  '.lark.chat.v1.MarkUnreadResponse': MarkUnreadResponse$json,
  '.lark.chat.v1.ClearHistoryRequest': ClearHistoryRequest$json,
  '.lark.chat.v1.ClearHistoryResponse': ClearHistoryResponse$json,
  '.lark.chat.v1.TypingRequest': TypingRequest$json,
  '.lark.chat.v1.TypingResponse': TypingResponse$json,
  '.lark.chat.v1.SyncRequest': SyncRequest$json,
  '.lark.chat.v1.SyncResponse': SyncResponse$json,
  '.lark.chat.v1.Change': $0.Change$json,
  '.lark.chat.v1.Conversation': $0.Conversation$json,
  '.lark.chat.v1.Membership': $0.Membership$json,
  '.lark.chat.v1.ConversationSummary': $0.ConversationSummary$json,
  '.lark.chat.v1.MessagePreview': $0.MessagePreview$json,
  '.lark.chat.v1.Conversation.AttributesEntry': $0.Conversation_AttributesEntry$json,
  '.lark.chat.v1.ConversationActivity': $0.ConversationActivity$json,
  '.lark.chat.v1.ConversationActivity.AttributesEntry':
      $0.ConversationActivity_AttributesEntry$json,
  '.lark.chat.v1.ReportMessagesRequest': ReportMessagesRequest$json,
  '.lark.chat.v1.ReportMessagesResponse': ReportMessagesResponse$json,
  '.lark.chat.v1.RecallMessageRequest': RecallMessageRequest$json,
  '.lark.chat.v1.RecallMessageResponse': RecallMessageResponse$json,
  '.lark.chat.v1.EditMessageRequest': EditMessageRequest$json,
  '.lark.chat.v1.EditMessageResponse': EditMessageResponse$json,
  '.lark.chat.v1.AddReactionRequest': AddReactionRequest$json,
  '.lark.chat.v1.AddReactionResponse': AddReactionResponse$json,
  '.lark.chat.v1.RemoveReactionRequest': RemoveReactionRequest$json,
  '.lark.chat.v1.RemoveReactionResponse': RemoveReactionResponse$json,
  '.lark.chat.v1.ListReactionsRequest': ListReactionsRequest$json,
  '.lark.chat.v1.ListReactionsResponse': ListReactionsResponse$json,
  '.lark.chat.v1.Reaction': $0.Reaction$json,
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
  '.lark.chat.v1.UnhideConversationRequest': UnhideConversationRequest$json,
  '.lark.chat.v1.UnhideConversationResponse': UnhideConversationResponse$json,
  '.lark.chat.v1.SetMutedRequest': SetMutedRequest$json,
  '.lark.chat.v1.SetMutedResponse': SetMutedResponse$json,
  '.lark.chat.v1.SetPinnedRequest': SetPinnedRequest$json,
  '.lark.chat.v1.SetPinnedResponse': SetPinnedResponse$json,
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
  '.lark.chat.v1.SetMemberSilenceRequest': SetMemberSilenceRequest$json,
  '.lark.chat.v1.SetMemberSilenceResponse': SetMemberSilenceResponse$json,
  '.lark.chat.v1.SetGroupSilenceRequest': SetGroupSilenceRequest$json,
  '.lark.chat.v1.CreateUploadRequest': CreateUploadRequest$json,
  '.lark.chat.v1.CreateUploadResponse': CreateUploadResponse$json,
  '.lark.chat.v1.CreateUploadResponse.HeadersEntry': CreateUploadResponse_HeadersEntry$json,
  '.lark.chat.v1.CreateUploadResponse.FieldsEntry': CreateUploadResponse_FieldsEntry$json,
  '.lark.chat.v1.GetDownloadURLRequest': GetDownloadURLRequest$json,
  '.lark.chat.v1.GetDownloadURLResponse': GetDownloadURLResponse$json,
  '.lark.chat.v1.StartStreamRequest': StartStreamRequest$json,
  '.lark.chat.v1.StartStreamResponse': StartStreamResponse$json,
  '.lark.chat.v1.Stream': $0.Stream$json,
  '.lark.chat.v1.AppendStreamRequest': AppendStreamRequest$json,
  '.lark.chat.v1.AppendStreamResponse': AppendStreamResponse$json,
  '.lark.chat.v1.FinishStreamRequest': FinishStreamRequest$json,
  '.lark.chat.v1.FinishStreamResponse': FinishStreamResponse$json,
  '.lark.chat.v1.AbortStreamRequest': AbortStreamRequest$json,
  '.lark.chat.v1.ListStreamsRequest': ListStreamsRequest$json,
  '.lark.chat.v1.ListStreamsResponse': ListStreamsResponse$json,
  '.lark.chat.v1.GetStreamRequest': GetStreamRequest$json,
};

/// Descriptor for `ChatService`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List chatServiceDescriptor = $convert
    .base64Decode('CgtDaGF0U2VydmljZRKiAQoLU2VuZE1lc3NhZ2USIC5sYXJrLmNoYXQudjEuU2VuZE1lc3NhZ2'
        'VSZXF1ZXN0GiEubGFyay5jaGF0LnYxLlNlbmRNZXNzYWdlUmVzcG9uc2UiTpr/GgCC0+STAkQi'
        'LC92MS9jb252ZXJzYXRpb25zL3tjb252ZXJzYXRpb25faWR9L21lc3NhZ2VzOgEqWhEiDC92MS'
        '9tZXNzYWdlczoBKhKPAQoMUHVsbE1lc3NhZ2VzEiEubGFyay5jaGF0LnYxLlB1bGxNZXNzYWdl'
        'c1JlcXVlc3QaIi5sYXJrLmNoYXQudjEuUHVsbE1lc3NhZ2VzUmVzcG9uc2UiOJr/GgCC0+STAi'
        '4SLC92MS9jb252ZXJzYXRpb25zL3tjb252ZXJzYXRpb25faWR9L21lc3NhZ2VzErkBCg5TZWFy'
        'Y2hNZXNzYWdlcxIjLmxhcmsuY2hhdC52MS5TZWFyY2hNZXNzYWdlc1JlcXVlc3QaJC5sYXJrLm'
        'NoYXQudjEuU2VhcmNoTWVzc2FnZXNSZXNwb25zZSJcmv8aAILT5JMCUiITL3YxL21lc3NhZ2Vz'
        'OnNlYXJjaDoBKlo4IjMvdjEvY29udmVyc2F0aW9ucy97Y29udmVyc2F0aW9uX2lkfS9tZXNzYW'
        'dlczpzZWFyY2g6ASoShgEKCE1hcmtSZWFkEh0ubGFyay5jaGF0LnYxLk1hcmtSZWFkUmVxdWVz'
        'dBoeLmxhcmsuY2hhdC52MS5NYXJrUmVhZFJlc3BvbnNlIjua/xoAgtPkkwIxIiwvdjEvY29udm'
        'Vyc2F0aW9ucy97Y29udmVyc2F0aW9uX2lkfTptYXJrUmVhZDoBKhKOAQoKTWFya1VucmVhZBIf'
        'LmxhcmsuY2hhdC52MS5NYXJrVW5yZWFkUmVxdWVzdBogLmxhcmsuY2hhdC52MS5NYXJrVW5yZW'
        'FkUmVzcG9uc2UiPZr/GgCC0+STAjMiLi92MS9jb252ZXJzYXRpb25zL3tjb252ZXJzYXRpb25f'
        'aWR9Om1hcmtVbnJlYWQ6ASoSlgEKDENsZWFySGlzdG9yeRIhLmxhcmsuY2hhdC52MS5DbGVhck'
        'hpc3RvcnlSZXF1ZXN0GiIubGFyay5jaGF0LnYxLkNsZWFySGlzdG9yeVJlc3BvbnNlIj+a/xoA'
        'gtPkkwI1IjAvdjEvY29udmVyc2F0aW9ucy97Y29udmVyc2F0aW9uX2lkfTpjbGVhckhpc3Rvcn'
        'k6ASoSfgoGVHlwaW5nEhsubGFyay5jaGF0LnYxLlR5cGluZ1JlcXVlc3QaHC5sYXJrLmNoYXQu'
        'djEuVHlwaW5nUmVzcG9uc2UiOZr/GgCC0+STAi8iKi92MS9jb252ZXJzYXRpb25zL3tjb252ZX'
        'JzYXRpb25faWR9OnR5cGluZzoBKhJWCgRTeW5jEhkubGFyay5jaGF0LnYxLlN5bmNSZXF1ZXN0'
        'GhoubGFyay5jaGF0LnYxLlN5bmNSZXNwb25zZSIXmv8aAILT5JMCDSIIL3YxL3N5bmM6ASoSlg'
        'EKDlJlcG9ydE1lc3NhZ2VzEiMubGFyay5jaGF0LnYxLlJlcG9ydE1lc3NhZ2VzUmVxdWVzdBok'
        'LmxhcmsuY2hhdC52MS5SZXBvcnRNZXNzYWdlc1Jlc3BvbnNlIjma/xoAgtPkkwIvIiovdjEvY2'
        '9udmVyc2F0aW9ucy97Y29udmVyc2F0aW9uX2lkfTpyZXBvcnQ6ASoSogEKDVJlY2FsbE1lc3Nh'
        'Z2USIi5sYXJrLmNoYXQudjEuUmVjYWxsTWVzc2FnZVJlcXVlc3QaIy5sYXJrLmNoYXQudjEuUm'
        'VjYWxsTWVzc2FnZVJlc3BvbnNlIkia/xoAgtPkkwI+IjkvdjEvY29udmVyc2F0aW9ucy97Y29u'
        'dmVyc2F0aW9uX2lkfS9tZXNzYWdlcy97c2VxfTpyZWNhbGw6ASoSmgEKC0VkaXRNZXNzYWdlEi'
        'AubGFyay5jaGF0LnYxLkVkaXRNZXNzYWdlUmVxdWVzdBohLmxhcmsuY2hhdC52MS5FZGl0TWVz'
        'c2FnZVJlc3BvbnNlIkaa/xoAgtPkkwI8IjcvdjEvY29udmVyc2F0aW9ucy97Y29udmVyc2F0aW'
        '9uX2lkfS9tZXNzYWdlcy97c2VxfTplZGl0OgEqEqEBCgtBZGRSZWFjdGlvbhIgLmxhcmsuY2hh'
        'dC52MS5BZGRSZWFjdGlvblJlcXVlc3QaIS5sYXJrLmNoYXQudjEuQWRkUmVhY3Rpb25SZXNwb2'
        '5zZSJNmv8aAILT5JMCQyI+L3YxL2NvbnZlcnNhdGlvbnMve2NvbnZlcnNhdGlvbl9pZH0vbWVz'
        'c2FnZXMve3NlcX06YWRkUmVhY3Rpb246ASoSrQEKDlJlbW92ZVJlYWN0aW9uEiMubGFyay5jaG'
        'F0LnYxLlJlbW92ZVJlYWN0aW9uUmVxdWVzdBokLmxhcmsuY2hhdC52MS5SZW1vdmVSZWFjdGlv'
        'blJlc3BvbnNlIlCa/xoAgtPkkwJGIkEvdjEvY29udmVyc2F0aW9ucy97Y29udmVyc2F0aW9uX2'
        'lkfS9tZXNzYWdlcy97c2VxfTpyZW1vdmVSZWFjdGlvbjoBKhKiAQoNTGlzdFJlYWN0aW9ucxIi'
        'LmxhcmsuY2hhdC52MS5MaXN0UmVhY3Rpb25zUmVxdWVzdBojLmxhcmsuY2hhdC52MS5MaXN0Um'
        'VhY3Rpb25zUmVzcG9uc2UiSJr/GgCC0+STAj4SPC92MS9jb252ZXJzYXRpb25zL3tjb252ZXJz'
        'YXRpb25faWR9L21lc3NhZ2VzL3tzZXF9L3JlYWN0aW9ucxKOAQoYQ3JlYXRlRGlyZWN0Q29udm'
        'Vyc2F0aW9uEi0ubGFyay5jaGF0LnYxLkNyZWF0ZURpcmVjdENvbnZlcnNhdGlvblJlcXVlc3Qa'
        'Gi5sYXJrLmNoYXQudjEuQ29udmVyc2F0aW9uIiea/xoAgtPkkwIdIhgvdjEvY29udmVyc2F0aW'
        '9uczpkaXJlY3Q6ASoScwoLQ3JlYXRlR3JvdXASIC5sYXJrLmNoYXQudjEuQ3JlYXRlR3JvdXBS'
        'ZXF1ZXN0GhoubGFyay5jaGF0LnYxLkNvbnZlcnNhdGlvbiImmv8aAILT5JMCHCIXL3YxL2Nvbn'
        'ZlcnNhdGlvbnM6Z3JvdXA6ASoShAEKD0dldENvbnZlcnNhdGlvbhIkLmxhcmsuY2hhdC52MS5H'
        'ZXRDb252ZXJzYXRpb25SZXF1ZXN0GhoubGFyay5jaGF0LnYxLkNvbnZlcnNhdGlvbiIvmv8aAI'
        'LT5JMCJRIjL3YxL2NvbnZlcnNhdGlvbnMve2NvbnZlcnNhdGlvbl9pZH0SgwEKEUxpc3RDb252'
        'ZXJzYXRpb25zEiYubGFyay5jaGF0LnYxLkxpc3RDb252ZXJzYXRpb25zUmVxdWVzdBonLmxhcm'
        'suY2hhdC52MS5MaXN0Q29udmVyc2F0aW9uc1Jlc3BvbnNlIh2a/xoAgtPkkwITEhEvdjEvY29u'
        'dmVyc2F0aW9ucxKGAQoLVXBkYXRlR3JvdXASIC5sYXJrLmNoYXQudjEuVXBkYXRlR3JvdXBSZX'
        'F1ZXN0GhoubGFyay5jaGF0LnYxLkNvbnZlcnNhdGlvbiI5mv8aAILT5JMCLyIqL3YxL2NvbnZl'
        'cnNhdGlvbnMve2NvbnZlcnNhdGlvbl9pZH06dXBkYXRlOgEqEpEBCgxEaXNiYW5kR3JvdXASIS'
        '5sYXJrLmNoYXQudjEuRGlzYmFuZEdyb3VwUmVxdWVzdBoiLmxhcmsuY2hhdC52MS5EaXNiYW5k'
        'R3JvdXBSZXNwb25zZSI6mv8aAILT5JMCMCIrL3YxL2NvbnZlcnNhdGlvbnMve2NvbnZlcnNhdG'
        'lvbl9pZH06ZGlzYmFuZDoBKhKaAQoQSGlkZUNvbnZlcnNhdGlvbhIlLmxhcmsuY2hhdC52MS5I'
        'aWRlQ29udmVyc2F0aW9uUmVxdWVzdBomLmxhcmsuY2hhdC52MS5IaWRlQ29udmVyc2F0aW9uUm'
        'VzcG9uc2UiN5r/GgCC0+STAi0iKC92MS9jb252ZXJzYXRpb25zL3tjb252ZXJzYXRpb25faWR9'
        'OmhpZGU6ASoSogEKElVuaGlkZUNvbnZlcnNhdGlvbhInLmxhcmsuY2hhdC52MS5VbmhpZGVDb2'
        '52ZXJzYXRpb25SZXF1ZXN0GigubGFyay5jaGF0LnYxLlVuaGlkZUNvbnZlcnNhdGlvblJlc3Bv'
        'bnNlIjma/xoAgtPkkwIvIiovdjEvY29udmVyc2F0aW9ucy97Y29udmVyc2F0aW9uX2lkfTp1bm'
        'hpZGU6ASoShgEKCFNldE11dGVkEh0ubGFyay5jaGF0LnYxLlNldE11dGVkUmVxdWVzdBoeLmxh'
        'cmsuY2hhdC52MS5TZXRNdXRlZFJlc3BvbnNlIjua/xoAgtPkkwIxIiwvdjEvY29udmVyc2F0aW'
        '9ucy97Y29udmVyc2F0aW9uX2lkfTpzZXRNdXRlZDoBKhKKAQoJU2V0UGlubmVkEh4ubGFyay5j'
        'aGF0LnYxLlNldFBpbm5lZFJlcXVlc3QaHy5sYXJrLmNoYXQudjEuU2V0UGlubmVkUmVzcG9uc2'
        'UiPJr/GgCC0+STAjIiLS92MS9jb252ZXJzYXRpb25zL3tjb252ZXJzYXRpb25faWR9OnNldFBp'
        'bm5lZDoBKhKLAQoLTGlzdE1lbWJlcnMSIC5sYXJrLmNoYXQudjEuTGlzdE1lbWJlcnNSZXF1ZX'
        'N0GiEubGFyay5jaGF0LnYxLkxpc3RNZW1iZXJzUmVzcG9uc2UiN5r/GgCC0+STAi0SKy92MS9j'
        'b252ZXJzYXRpb25zL3tjb252ZXJzYXRpb25faWR9L21lbWJlcnMSiwEKCkFkZE1lbWJlcnMSHy'
        '5sYXJrLmNoYXQudjEuQWRkTWVtYmVyc1JlcXVlc3QaIC5sYXJrLmNoYXQudjEuQWRkTWVtYmVy'
        'c1Jlc3BvbnNlIjqa/xoAgtPkkwIwIisvdjEvY29udmVyc2F0aW9ucy97Y29udmVyc2F0aW9uX2'
        'lkfS9tZW1iZXJzOgEqEqIBCgxSZW1vdmVNZW1iZXISIS5sYXJrLmNoYXQudjEuUmVtb3ZlTWVt'
        'YmVyUmVxdWVzdBoiLmxhcmsuY2hhdC52MS5SZW1vdmVNZW1iZXJSZXNwb25zZSJLmv8aAILT5J'
        'MCQSI8L3YxL2NvbnZlcnNhdGlvbnMve2NvbnZlcnNhdGlvbl9pZH0vbWVtYmVycy97dXNlcl9p'
        'ZH06cmVtb3ZlOgEqEp4BChFMZWF2ZUNvbnZlcnNhdGlvbhImLmxhcmsuY2hhdC52MS5MZWF2ZU'
        'NvbnZlcnNhdGlvblJlcXVlc3QaJy5sYXJrLmNoYXQudjEuTGVhdmVDb252ZXJzYXRpb25SZXNw'
        'b25zZSI4mv8aAILT5JMCLiIpL3YxL2NvbnZlcnNhdGlvbnMve2NvbnZlcnNhdGlvbl9pZH06bG'
        'VhdmU6ASoSpgEKDVNldE1lbWJlclJvbGUSIi5sYXJrLmNoYXQudjEuU2V0TWVtYmVyUm9sZVJl'
        'cXVlc3QaIy5sYXJrLmNoYXQudjEuU2V0TWVtYmVyUm9sZVJlc3BvbnNlIkya/xoAgtPkkwJCIj'
        '0vdjEvY29udmVyc2F0aW9ucy97Y29udmVyc2F0aW9uX2lkfS9tZW1iZXJzL3t1c2VyX2lkfTpz'
        'ZXRSb2xlOgEqEqoBChFUcmFuc2Zlck93bmVyc2hpcBImLmxhcmsuY2hhdC52MS5UcmFuc2Zlck'
        '93bmVyc2hpcFJlcXVlc3QaJy5sYXJrLmNoYXQudjEuVHJhbnNmZXJPd25lcnNoaXBSZXNwb25z'
        'ZSJEmv8aAILT5JMCOiI1L3YxL2NvbnZlcnNhdGlvbnMve2NvbnZlcnNhdGlvbl9pZH06dHJhbn'
        'NmZXJPd25lcnNoaXA6ASoSrwEKEFNldE1lbWJlclNpbGVuY2USJS5sYXJrLmNoYXQudjEuU2V0'
        'TWVtYmVyU2lsZW5jZVJlcXVlc3QaJi5sYXJrLmNoYXQudjEuU2V0TWVtYmVyU2lsZW5jZVJlc3'
        'BvbnNlIkya/xoAgtPkkwJCIj0vdjEvY29udmVyc2F0aW9ucy97Y29udmVyc2F0aW9uX2lkfS9t'
        'ZW1iZXJzL3t1c2VyX2lkfTpzaWxlbmNlOgEqEpIBCg9TZXRHcm91cFNpbGVuY2USJC5sYXJrLm'
        'NoYXQudjEuU2V0R3JvdXBTaWxlbmNlUmVxdWVzdBoaLmxhcmsuY2hhdC52MS5Db252ZXJzYXRp'
        'b24iPZr/GgCC0+STAjMiLi92MS9jb252ZXJzYXRpb25zL3tjb252ZXJzYXRpb25faWR9OnNldF'
        'NpbGVuY2U6ASoSkQEKDENyZWF0ZVVwbG9hZBIhLmxhcmsuY2hhdC52MS5DcmVhdGVVcGxvYWRS'
        'ZXF1ZXN0GiIubGFyay5jaGF0LnYxLkNyZWF0ZVVwbG9hZFJlc3BvbnNlIjqa/xoAgtPkkwIwIi'
        'svdjEvY29udmVyc2F0aW9ucy97Y29udmVyc2F0aW9uX2lkfS91cGxvYWRzOgEqEpYBCg5HZXRE'
        'b3dubG9hZFVSTBIjLmxhcmsuY2hhdC52MS5HZXREb3dubG9hZFVSTFJlcXVlc3QaJC5sYXJrLm'
        'NoYXQudjEuR2V0RG93bmxvYWRVUkxSZXNwb25zZSI5mv8aAILT5JMCLxItL3YxL2NvbnZlcnNh'
        'dGlvbnMve2NvbnZlcnNhdGlvbl9pZH0vZG93bmxvYWRzEo4BCgtTdGFydFN0cmVhbRIgLmxhcm'
        'suY2hhdC52MS5TdGFydFN0cmVhbVJlcXVlc3QaIS5sYXJrLmNoYXQudjEuU3RhcnRTdHJlYW1S'
        'ZXNwb25zZSI6mv8aAILT5JMCMCIrL3YxL2NvbnZlcnNhdGlvbnMve2NvbnZlcnNhdGlvbl9pZH'
        '0vc3RyZWFtczoBKhKkAQoMQXBwZW5kU3RyZWFtEiEubGFyay5jaGF0LnYxLkFwcGVuZFN0cmVh'
        'bVJlcXVlc3QaIi5sYXJrLmNoYXQudjEuQXBwZW5kU3RyZWFtUmVzcG9uc2UiTZr/GgCC0+STAk'
        'MiPi92MS9jb252ZXJzYXRpb25zL3tjb252ZXJzYXRpb25faWR9L3N0cmVhbXMve3N0cmVhbV9p'
        'ZH06YXBwZW5kOgEqEqQBCgxGaW5pc2hTdHJlYW0SIS5sYXJrLmNoYXQudjEuRmluaXNoU3RyZW'
        'FtUmVxdWVzdBoiLmxhcmsuY2hhdC52MS5GaW5pc2hTdHJlYW1SZXNwb25zZSJNmv8aAILT5JMC'
        'QyI+L3YxL2NvbnZlcnNhdGlvbnMve2NvbnZlcnNhdGlvbl9pZH0vc3RyZWFtcy97c3RyZWFtX2'
        'lkfTpmaW5pc2g6ASoSkwEKC0Fib3J0U3RyZWFtEiAubGFyay5jaGF0LnYxLkFib3J0U3RyZWFt'
        'UmVxdWVzdBoULmxhcmsuY2hhdC52MS5TdHJlYW0iTJr/GgCC0+STAkIiPS92MS9jb252ZXJzYX'
        'Rpb25zL3tjb252ZXJzYXRpb25faWR9L3N0cmVhbXMve3N0cmVhbV9pZH06YWJvcnQ6ASoSiwEK'
        'C0xpc3RTdHJlYW1zEiAubGFyay5jaGF0LnYxLkxpc3RTdHJlYW1zUmVxdWVzdBohLmxhcmsuY2'
        'hhdC52MS5MaXN0U3RyZWFtc1Jlc3BvbnNlIjea/xoAgtPkkwItEisvdjEvY29udmVyc2F0aW9u'
        'cy97Y29udmVyc2F0aW9uX2lkfS9zdHJlYW1zEoYBCglHZXRTdHJlYW0SHi5sYXJrLmNoYXQudj'
        'EuR2V0U3RyZWFtUmVxdWVzdBoULmxhcmsuY2hhdC52MS5TdHJlYW0iQ5r/GgCC0+STAjkSNy92'
        'MS9jb252ZXJzYXRpb25zL3tjb252ZXJzYXRpb25faWR9L3N0cmVhbXMve3N0cmVhbV9pZH0=');
