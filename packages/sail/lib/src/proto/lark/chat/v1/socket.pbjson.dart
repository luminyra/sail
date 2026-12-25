// This is a generated file - do not edit.
//
// Generated from lark/chat/v1/socket.proto.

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

@$core.Deprecated('Use commandDescriptor instead')
const Command$json = {
  '1': 'Command',
  '2': [
    {'1': 'COMMAND_UNSPECIFIED', '2': 0},
    {'1': 'COMMAND_SEND_MESSAGE', '2': 65537},
    {'1': 'COMMAND_MARK_READ', '2': 65538},
    {'1': 'COMMAND_TYPING', '2': 65539},
    {'1': 'COMMAND_SYNC', '2': 65540},
    {'1': 'COMMAND_PULL_MESSAGES', '2': 65541},
    {'1': 'COMMAND_RECALL_MESSAGE', '2': 65542},
    {'1': 'COMMAND_EDIT_MESSAGE', '2': 65543},
    {'1': 'COMMAND_CREATE_DIRECT_CONVERSATION', '2': 65544},
    {'1': 'COMMAND_CREATE_GROUP', '2': 65545},
    {'1': 'COMMAND_GET_CONVERSATION', '2': 65546},
    {'1': 'COMMAND_LIST_CONVERSATIONS', '2': 65547},
    {'1': 'COMMAND_UPDATE_GROUP', '2': 65548},
    {'1': 'COMMAND_DISBAND_GROUP', '2': 65549},
    {'1': 'COMMAND_HIDE_CONVERSATION', '2': 65550},
    {'1': 'COMMAND_SET_MUTED', '2': 65551},
    {'1': 'COMMAND_LIST_MEMBERS', '2': 65552},
    {'1': 'COMMAND_ADD_MEMBERS', '2': 65553},
    {'1': 'COMMAND_REMOVE_MEMBER', '2': 65554},
    {'1': 'COMMAND_LEAVE_CONVERSATION', '2': 65555},
    {'1': 'COMMAND_SET_MEMBER_ROLE', '2': 65556},
    {'1': 'COMMAND_TRANSFER_OWNERSHIP', '2': 65557},
    {'1': 'COMMAND_CREATE_UPLOAD', '2': 65558},
    {'1': 'COMMAND_GET_DOWNLOAD_URL', '2': 65559},
    {'1': 'COMMAND_SET_MEMBER_SILENCE', '2': 65560},
    {'1': 'COMMAND_SET_GROUP_SILENCE', '2': 65561},
    {'1': 'COMMAND_CLEAR_HISTORY', '2': 65562},
    {'1': 'COMMAND_SET_PINNED', '2': 65563},
    {'1': 'COMMAND_START_STREAM', '2': 65564},
    {'1': 'COMMAND_APPEND_STREAM', '2': 65565},
    {'1': 'COMMAND_FINISH_STREAM', '2': 65566},
    {'1': 'COMMAND_ABORT_STREAM', '2': 65567},
    {'1': 'COMMAND_LIST_STREAMS', '2': 65568},
    {'1': 'COMMAND_GET_STREAM', '2': 65569},
    {'1': 'COMMAND_SEARCH_MESSAGES', '2': 65570},
    {'1': 'COMMAND_ADD_REACTION', '2': 65571},
    {'1': 'COMMAND_REMOVE_REACTION', '2': 65572},
    {'1': 'COMMAND_LIST_REACTIONS', '2': 65573},
    {'1': 'COMMAND_MARK_UNREAD', '2': 65574},
    {'1': 'COMMAND_UNHIDE_CONVERSATION', '2': 65575},
    {'1': 'COMMAND_REPORT_MESSAGES', '2': 65576},
    {'1': 'COMMAND_MESSAGE_PUSH', '2': 98305},
    {'1': 'COMMAND_CONVERSATION_NOTICE', '2': 98306},
    {'1': 'COMMAND_READ_RECEIPT', '2': 98307},
    {'1': 'COMMAND_TYPING_NOTICE', '2': 98308},
    {'1': 'COMMAND_CHANGE_NOTICE', '2': 98309},
    {'1': 'COMMAND_STREAM_DELTA', '2': 98310},
    {'1': 'COMMAND_STREAM_NOTICE', '2': 98311},
  ],
};

/// Descriptor for `Command`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List commandDescriptor = $convert
    .base64Decode('CgdDb21tYW5kEhcKE0NPTU1BTkRfVU5TUEVDSUZJRUQQABIaChRDT01NQU5EX1NFTkRfTUVTU0'
        'FHRRCBgAQSFwoRQ09NTUFORF9NQVJLX1JFQUQQgoAEEhQKDkNPTU1BTkRfVFlQSU5HEIOABBIS'
        'CgxDT01NQU5EX1NZTkMQhIAEEhsKFUNPTU1BTkRfUFVMTF9NRVNTQUdFUxCFgAQSHAoWQ09NTU'
        'FORF9SRUNBTExfTUVTU0FHRRCGgAQSGgoUQ09NTUFORF9FRElUX01FU1NBR0UQh4AEEigKIkNP'
        'TU1BTkRfQ1JFQVRFX0RJUkVDVF9DT05WRVJTQVRJT04QiIAEEhoKFENPTU1BTkRfQ1JFQVRFX0'
        'dST1VQEImABBIeChhDT01NQU5EX0dFVF9DT05WRVJTQVRJT04QioAEEiAKGkNPTU1BTkRfTElT'
        'VF9DT05WRVJTQVRJT05TEIuABBIaChRDT01NQU5EX1VQREFURV9HUk9VUBCMgAQSGwoVQ09NTU'
        'FORF9ESVNCQU5EX0dST1VQEI2ABBIfChlDT01NQU5EX0hJREVfQ09OVkVSU0FUSU9OEI6ABBIX'
        'ChFDT01NQU5EX1NFVF9NVVRFRBCPgAQSGgoUQ09NTUFORF9MSVNUX01FTUJFUlMQkIAEEhkKE0'
        'NPTU1BTkRfQUREX01FTUJFUlMQkYAEEhsKFUNPTU1BTkRfUkVNT1ZFX01FTUJFUhCSgAQSIAoa'
        'Q09NTUFORF9MRUFWRV9DT05WRVJTQVRJT04Qk4AEEh0KF0NPTU1BTkRfU0VUX01FTUJFUl9ST0'
        'xFEJSABBIgChpDT01NQU5EX1RSQU5TRkVSX09XTkVSU0hJUBCVgAQSGwoVQ09NTUFORF9DUkVB'
        'VEVfVVBMT0FEEJaABBIeChhDT01NQU5EX0dFVF9ET1dOTE9BRF9VUkwQl4AEEiAKGkNPTU1BTk'
        'RfU0VUX01FTUJFUl9TSUxFTkNFEJiABBIfChlDT01NQU5EX1NFVF9HUk9VUF9TSUxFTkNFEJmA'
        'BBIbChVDT01NQU5EX0NMRUFSX0hJU1RPUlkQmoAEEhgKEkNPTU1BTkRfU0VUX1BJTk5FRBCbgA'
        'QSGgoUQ09NTUFORF9TVEFSVF9TVFJFQU0QnIAEEhsKFUNPTU1BTkRfQVBQRU5EX1NUUkVBTRCd'
        'gAQSGwoVQ09NTUFORF9GSU5JU0hfU1RSRUFNEJ6ABBIaChRDT01NQU5EX0FCT1JUX1NUUkVBTR'
        'CfgAQSGgoUQ09NTUFORF9MSVNUX1NUUkVBTVMQoIAEEhgKEkNPTU1BTkRfR0VUX1NUUkVBTRCh'
        'gAQSHQoXQ09NTUFORF9TRUFSQ0hfTUVTU0FHRVMQooAEEhoKFENPTU1BTkRfQUREX1JFQUNUSU'
        '9OEKOABBIdChdDT01NQU5EX1JFTU9WRV9SRUFDVElPThCkgAQSHAoWQ09NTUFORF9MSVNUX1JF'
        'QUNUSU9OUxClgAQSGQoTQ09NTUFORF9NQVJLX1VOUkVBRBCmgAQSIQobQ09NTUFORF9VTkhJRE'
        'VfQ09OVkVSU0FUSU9OEKeABBIdChdDT01NQU5EX1JFUE9SVF9NRVNTQUdFUxCogAQSGgoUQ09N'
        'TUFORF9NRVNTQUdFX1BVU0gQgYAGEiEKG0NPTU1BTkRfQ09OVkVSU0FUSU9OX05PVElDRRCCgA'
        'YSGgoUQ09NTUFORF9SRUFEX1JFQ0VJUFQQg4AGEhsKFUNPTU1BTkRfVFlQSU5HX05PVElDRRCE'
        'gAYSGwoVQ09NTUFORF9DSEFOR0VfTk9USUNFEIWABhIaChRDT01NQU5EX1NUUkVBTV9ERUxUQR'
        'CGgAYSGwoVQ09NTUFORF9TVFJFQU1fTk9USUNFEIeABg==');

@$core.Deprecated('Use messagePushDescriptor instead')
const MessagePush$json = {
  '1': 'MessagePush',
  '2': [
    {'1': 'message', '3': 1, '4': 1, '5': 11, '6': '.lark.chat.v1.Message', '10': 'message'},
    {
      '1': 'conversation_type',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.lark.chat.v1.ConversationType',
      '10': 'conversationType'
    },
  ],
};

/// Descriptor for `MessagePush`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List messagePushDescriptor = $convert
    .base64Decode('CgtNZXNzYWdlUHVzaBIvCgdtZXNzYWdlGAEgASgLMhUubGFyay5jaGF0LnYxLk1lc3NhZ2VSB2'
        '1lc3NhZ2USSwoRY29udmVyc2F0aW9uX3R5cGUYAiABKA4yHi5sYXJrLmNoYXQudjEuQ29udmVy'
        'c2F0aW9uVHlwZVIQY29udmVyc2F0aW9uVHlwZQ==');

@$core.Deprecated('Use conversationNoticeDescriptor instead')
const ConversationNotice$json = {
  '1': 'ConversationNotice',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'max_seq', '3': 2, '4': 1, '5': 3, '10': 'maxSeq'},
    {'1': 'sender_id', '3': 3, '4': 1, '5': 9, '10': 'senderId'},
  ],
};

/// Descriptor for `ConversationNotice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List conversationNoticeDescriptor = $convert
    .base64Decode('ChJDb252ZXJzYXRpb25Ob3RpY2USJwoPY29udmVyc2F0aW9uX2lkGAEgASgDUg5jb252ZXJzYX'
        'Rpb25JZBIXCgdtYXhfc2VxGAIgASgDUgZtYXhTZXESGwoJc2VuZGVyX2lkGAMgASgJUghzZW5k'
        'ZXJJZA==');

@$core.Deprecated('Use readReceiptDescriptor instead')
const ReadReceipt$json = {
  '1': 'ReadReceipt',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'user_id', '3': 2, '4': 1, '5': 9, '10': 'userId'},
    {'1': 'read_seq', '3': 3, '4': 1, '5': 3, '10': 'readSeq'},
    {
      '1': 'read_time',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'readTime'
    },
  ],
};

/// Descriptor for `ReadReceipt`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List readReceiptDescriptor = $convert
    .base64Decode('CgtSZWFkUmVjZWlwdBInCg9jb252ZXJzYXRpb25faWQYASABKANSDmNvbnZlcnNhdGlvbklkEh'
        'cKB3VzZXJfaWQYAiABKAlSBnVzZXJJZBIZCghyZWFkX3NlcRgDIAEoA1IHcmVhZFNlcRI3Cgly'
        'ZWFkX3RpbWUYBCABKAsyGi5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wUghyZWFkVGltZQ==');

@$core.Deprecated('Use typingNoticeDescriptor instead')
const TypingNotice$json = {
  '1': 'TypingNotice',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'user_id', '3': 2, '4': 1, '5': 9, '10': 'userId'},
    {'1': 'typing', '3': 3, '4': 1, '5': 8, '10': 'typing'},
    {
      '1': 'expire_time',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'expireTime'
    },
  ],
};

/// Descriptor for `TypingNotice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List typingNoticeDescriptor = $convert
    .base64Decode('CgxUeXBpbmdOb3RpY2USJwoPY29udmVyc2F0aW9uX2lkGAEgASgDUg5jb252ZXJzYXRpb25JZB'
        'IXCgd1c2VyX2lkGAIgASgJUgZ1c2VySWQSFgoGdHlwaW5nGAMgASgIUgZ0eXBpbmcSOwoLZXhw'
        'aXJlX3RpbWUYBCABKAsyGi5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wUgpleHBpcmVUaW1l');

@$core.Deprecated('Use changeNoticeDescriptor instead')
const ChangeNotice$json = {
  '1': 'ChangeNotice',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'type', '3': 2, '4': 1, '5': 14, '6': '.lark.chat.v1.ChangeType', '10': 'type'},
  ],
};

/// Descriptor for `ChangeNotice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List changeNoticeDescriptor = $convert
    .base64Decode('CgxDaGFuZ2VOb3RpY2USJwoPY29udmVyc2F0aW9uX2lkGAEgASgDUg5jb252ZXJzYXRpb25JZB'
        'IsCgR0eXBlGAIgASgOMhgubGFyay5jaGF0LnYxLkNoYW5nZVR5cGVSBHR5cGU=');

@$core.Deprecated('Use streamDeltaDescriptor instead')
const StreamDelta$json = {
  '1': 'StreamDelta',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'stream_id', '3': 2, '4': 1, '5': 3, '10': 'streamId'},
    {'1': 'sender_id', '3': 3, '4': 1, '5': 9, '10': 'senderId'},
    {'1': 'index', '3': 4, '4': 1, '5': 5, '10': 'index'},
    {'1': 'text', '3': 5, '4': 1, '5': 9, '10': 'text'},
    {'1': 'replace', '3': 6, '4': 1, '5': 8, '10': 'replace'},
    {
      '1': 'expire_time',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'expireTime'
    },
  ],
};

/// Descriptor for `StreamDelta`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List streamDeltaDescriptor = $convert
    .base64Decode('CgtTdHJlYW1EZWx0YRInCg9jb252ZXJzYXRpb25faWQYASABKANSDmNvbnZlcnNhdGlvbklkEh'
        'sKCXN0cmVhbV9pZBgCIAEoA1IIc3RyZWFtSWQSGwoJc2VuZGVyX2lkGAMgASgJUghzZW5kZXJJ'
        'ZBIUCgVpbmRleBgEIAEoBVIFaW5kZXgSEgoEdGV4dBgFIAEoCVIEdGV4dBIYCgdyZXBsYWNlGA'
        'YgASgIUgdyZXBsYWNlEjsKC2V4cGlyZV90aW1lGAcgASgLMhouZ29vZ2xlLnByb3RvYnVmLlRp'
        'bWVzdGFtcFIKZXhwaXJlVGltZQ==');

@$core.Deprecated('Use streamNoticeDescriptor instead')
const StreamNotice$json = {
  '1': 'StreamNotice',
  '2': [
    {'1': 'stream', '3': 1, '4': 1, '5': 11, '6': '.lark.chat.v1.Stream', '10': 'stream'},
  ],
};

/// Descriptor for `StreamNotice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List streamNoticeDescriptor = $convert
    .base64Decode('CgxTdHJlYW1Ob3RpY2USLAoGc3RyZWFtGAEgASgLMhQubGFyay5jaGF0LnYxLlN0cmVhbVIGc3'
        'RyZWFt');
