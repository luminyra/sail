// This is a generated file - do not edit.
//
// Generated from lark/chat/v1/resources.proto.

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

@$core.Deprecated('Use conversationTypeDescriptor instead')
const ConversationType$json = {
  '1': 'ConversationType',
  '2': [
    {'1': 'CONVERSATION_TYPE_UNSPECIFIED', '2': 0},
    {'1': 'CONVERSATION_TYPE_DIRECT', '2': 1},
    {'1': 'CONVERSATION_TYPE_GROUP', '2': 2},
  ],
};

/// Descriptor for `ConversationType`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List conversationTypeDescriptor = $convert
    .base64Decode('ChBDb252ZXJzYXRpb25UeXBlEiEKHUNPTlZFUlNBVElPTl9UWVBFX1VOU1BFQ0lGSUVEEAASHA'
        'oYQ09OVkVSU0FUSU9OX1RZUEVfRElSRUNUEAESGwoXQ09OVkVSU0FUSU9OX1RZUEVfR1JPVVAQ'
        'Ag==');

@$core.Deprecated('Use roleDescriptor instead')
const Role$json = {
  '1': 'Role',
  '2': [
    {'1': 'ROLE_UNSPECIFIED', '2': 0},
    {'1': 'ROLE_OWNER', '2': 1},
    {'1': 'ROLE_ADMIN', '2': 2},
    {'1': 'ROLE_MEMBER', '2': 3},
  ],
};

/// Descriptor for `Role`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List roleDescriptor = $convert
    .base64Decode('CgRSb2xlEhQKEFJPTEVfVU5TUEVDSUZJRUQQABIOCgpST0xFX09XTkVSEAESDgoKUk9MRV9BRE'
        '1JThACEg8KC1JPTEVfTUVNQkVSEAM=');

@$core.Deprecated('Use messageKindDescriptor instead')
const MessageKind$json = {
  '1': 'MessageKind',
  '2': [
    {'1': 'MESSAGE_KIND_UNSPECIFIED', '2': 0},
    {'1': 'MESSAGE_KIND_TEXT', '2': 1},
    {'1': 'MESSAGE_KIND_IMAGE', '2': 2},
    {'1': 'MESSAGE_KIND_FILE', '2': 3},
    {'1': 'MESSAGE_KIND_AUDIO', '2': 4},
    {'1': 'MESSAGE_KIND_VIDEO', '2': 5},
    {'1': 'MESSAGE_KIND_CUSTOM', '2': 6},
    {'1': 'MESSAGE_KIND_SYSTEM', '2': 7},
    {'1': 'MESSAGE_KIND_RECALL', '2': 8},
    {'1': 'MESSAGE_KIND_EDIT', '2': 9},
  ],
};

/// Descriptor for `MessageKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List messageKindDescriptor = $convert
    .base64Decode('CgtNZXNzYWdlS2luZBIcChhNRVNTQUdFX0tJTkRfVU5TUEVDSUZJRUQQABIVChFNRVNTQUdFX0'
        'tJTkRfVEVYVBABEhYKEk1FU1NBR0VfS0lORF9JTUFHRRACEhUKEU1FU1NBR0VfS0lORF9GSUxF'
        'EAMSFgoSTUVTU0FHRV9LSU5EX0FVRElPEAQSFgoSTUVTU0FHRV9LSU5EX1ZJREVPEAUSFwoTTU'
        'VTU0FHRV9LSU5EX0NVU1RPTRAGEhcKE01FU1NBR0VfS0lORF9TWVNURU0QBxIXChNNRVNTQUdF'
        'X0tJTkRfUkVDQUxMEAgSFQoRTUVTU0FHRV9LSU5EX0VESVQQCQ==');

@$core.Deprecated('Use systemEventTypeDescriptor instead')
const SystemEventType$json = {
  '1': 'SystemEventType',
  '2': [
    {'1': 'SYSTEM_EVENT_TYPE_UNSPECIFIED', '2': 0},
    {'1': 'SYSTEM_EVENT_TYPE_CREATED', '2': 1},
    {'1': 'SYSTEM_EVENT_TYPE_JOINED', '2': 2},
    {'1': 'SYSTEM_EVENT_TYPE_LEFT', '2': 3},
    {'1': 'SYSTEM_EVENT_TYPE_REMOVED', '2': 4},
    {'1': 'SYSTEM_EVENT_TYPE_UPDATED', '2': 5},
    {'1': 'SYSTEM_EVENT_TYPE_OWNER_CHANGED', '2': 6},
    {'1': 'SYSTEM_EVENT_TYPE_ROLE_CHANGED', '2': 7},
  ],
};

/// Descriptor for `SystemEventType`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List systemEventTypeDescriptor = $convert
    .base64Decode('Cg9TeXN0ZW1FdmVudFR5cGUSIQodU1lTVEVNX0VWRU5UX1RZUEVfVU5TUEVDSUZJRUQQABIdCh'
        'lTWVNURU1fRVZFTlRfVFlQRV9DUkVBVEVEEAESHAoYU1lTVEVNX0VWRU5UX1RZUEVfSk9JTkVE'
        'EAISGgoWU1lTVEVNX0VWRU5UX1RZUEVfTEVGVBADEh0KGVNZU1RFTV9FVkVOVF9UWVBFX1JFTU'
        '9WRUQQBBIdChlTWVNURU1fRVZFTlRfVFlQRV9VUERBVEVEEAUSIwofU1lTVEVNX0VWRU5UX1RZ'
        'UEVfT1dORVJfQ0hBTkdFRBAGEiIKHlNZU1RFTV9FVkVOVF9UWVBFX1JPTEVfQ0hBTkdFRBAH');

@$core.Deprecated('Use changeTypeDescriptor instead')
const ChangeType$json = {
  '1': 'ChangeType',
  '2': [
    {'1': 'CHANGE_TYPE_UNSPECIFIED', '2': 0},
    {'1': 'CHANGE_TYPE_JOINED', '2': 1},
    {'1': 'CHANGE_TYPE_LEFT', '2': 2},
    {'1': 'CHANGE_TYPE_REMOVED', '2': 3},
    {'1': 'CHANGE_TYPE_ROLE_CHANGED', '2': 4},
    {'1': 'CHANGE_TYPE_MUTED', '2': 5},
    {'1': 'CHANGE_TYPE_READ', '2': 6},
    {'1': 'CHANGE_TYPE_HIDDEN', '2': 7},
    {'1': 'CHANGE_TYPE_DISBANDED', '2': 8},
  ],
};

/// Descriptor for `ChangeType`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List changeTypeDescriptor = $convert
    .base64Decode('CgpDaGFuZ2VUeXBlEhsKF0NIQU5HRV9UWVBFX1VOU1BFQ0lGSUVEEAASFgoSQ0hBTkdFX1RZUE'
        'VfSk9JTkVEEAESFAoQQ0hBTkdFX1RZUEVfTEVGVBACEhcKE0NIQU5HRV9UWVBFX1JFTU9WRUQQ'
        'AxIcChhDSEFOR0VfVFlQRV9ST0xFX0NIQU5HRUQQBBIVChFDSEFOR0VfVFlQRV9NVVRFRBAFEh'
        'QKEENIQU5HRV9UWVBFX1JFQUQQBhIWChJDSEFOR0VfVFlQRV9ISURERU4QBxIZChVDSEFOR0Vf'
        'VFlQRV9ESVNCQU5ERUQQCA==');

@$core.Deprecated('Use conversationDescriptor instead')
const Conversation$json = {
  '1': 'Conversation',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'type', '3': 2, '4': 1, '5': 14, '6': '.lark.chat.v1.ConversationType', '10': 'type'},
    {'1': 'name', '3': 3, '4': 1, '5': 9, '10': 'name'},
    {'1': 'avatar_key', '3': 4, '4': 1, '5': 9, '10': 'avatarKey'},
    {'1': 'owner_id', '3': 5, '4': 1, '5': 9, '10': 'ownerId'},
    {'1': 'max_seq', '3': 6, '4': 1, '5': 3, '10': 'maxSeq'},
    {'1': 'member_count', '3': 7, '4': 1, '5': 5, '10': 'memberCount'},
    {
      '1': 'create_time',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'createTime'
    },
    {
      '1': 'update_time',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'updateTime'
    },
    {'1': 'peer_id', '3': 10, '4': 1, '5': 9, '10': 'peerId'},
    {
      '1': 'membership',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.lark.chat.v1.Membership',
      '10': 'membership'
    },
  ],
};

/// Descriptor for `Conversation`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List conversationDescriptor = $convert
    .base64Decode('CgxDb252ZXJzYXRpb24SJwoPY29udmVyc2F0aW9uX2lkGAEgASgDUg5jb252ZXJzYXRpb25JZB'
        'IyCgR0eXBlGAIgASgOMh4ubGFyay5jaGF0LnYxLkNvbnZlcnNhdGlvblR5cGVSBHR5cGUSEgoE'
        'bmFtZRgDIAEoCVIEbmFtZRIdCgphdmF0YXJfa2V5GAQgASgJUglhdmF0YXJLZXkSGQoIb3duZX'
        'JfaWQYBSABKAlSB293bmVySWQSFwoHbWF4X3NlcRgGIAEoA1IGbWF4U2VxEiEKDG1lbWJlcl9j'
        'b3VudBgHIAEoBVILbWVtYmVyQ291bnQSOwoLY3JlYXRlX3RpbWUYCCABKAsyGi5nb29nbGUucH'
        'JvdG9idWYuVGltZXN0YW1wUgpjcmVhdGVUaW1lEjsKC3VwZGF0ZV90aW1lGAkgASgLMhouZ29v'
        'Z2xlLnByb3RvYnVmLlRpbWVzdGFtcFIKdXBkYXRlVGltZRIXCgdwZWVyX2lkGAogASgJUgZwZW'
        'VySWQSOAoKbWVtYmVyc2hpcBgLIAEoCzIYLmxhcmsuY2hhdC52MS5NZW1iZXJzaGlwUgptZW1i'
        'ZXJzaGlw');

@$core.Deprecated('Use membershipDescriptor instead')
const Membership$json = {
  '1': 'Membership',
  '2': [
    {'1': 'role', '3': 1, '4': 1, '5': 14, '6': '.lark.chat.v1.Role', '10': 'role'},
    {'1': 'read_seq', '3': 2, '4': 1, '5': 3, '10': 'readSeq'},
    {'1': 'unread_count', '3': 3, '4': 1, '5': 3, '10': 'unreadCount'},
    {'1': 'muted', '3': 4, '4': 1, '5': 8, '10': 'muted'},
    {'1': 'join_seq', '3': 5, '4': 1, '5': 3, '10': 'joinSeq'},
    {'1': 'hidden', '3': 6, '4': 1, '5': 8, '10': 'hidden'},
    {
      '1': 'join_time',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'joinTime'
    },
  ],
};

/// Descriptor for `Membership`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List membershipDescriptor = $convert
    .base64Decode('CgpNZW1iZXJzaGlwEiYKBHJvbGUYASABKA4yEi5sYXJrLmNoYXQudjEuUm9sZVIEcm9sZRIZCg'
        'hyZWFkX3NlcRgCIAEoA1IHcmVhZFNlcRIhCgx1bnJlYWRfY291bnQYAyABKANSC3VucmVhZENv'
        'dW50EhQKBW11dGVkGAQgASgIUgVtdXRlZBIZCghqb2luX3NlcRgFIAEoA1IHam9pblNlcRIWCg'
        'ZoaWRkZW4YBiABKAhSBmhpZGRlbhI3Cglqb2luX3RpbWUYByABKAsyGi5nb29nbGUucHJvdG9i'
        'dWYuVGltZXN0YW1wUghqb2luVGltZQ==');

@$core.Deprecated('Use memberDescriptor instead')
const Member$json = {
  '1': 'Member',
  '2': [
    {'1': 'user_id', '3': 1, '4': 1, '5': 9, '10': 'userId'},
    {'1': 'role', '3': 2, '4': 1, '5': 14, '6': '.lark.chat.v1.Role', '10': 'role'},
    {
      '1': 'join_time',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'joinTime'
    },
  ],
};

/// Descriptor for `Member`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List memberDescriptor = $convert
    .base64Decode('CgZNZW1iZXISFwoHdXNlcl9pZBgBIAEoCVIGdXNlcklkEiYKBHJvbGUYAiABKA4yEi5sYXJrLm'
        'NoYXQudjEuUm9sZVIEcm9sZRI3Cglqb2luX3RpbWUYAyABKAsyGi5nb29nbGUucHJvdG9idWYu'
        'VGltZXN0YW1wUghqb2luVGltZQ==');

@$core.Deprecated('Use attachmentDescriptor instead')
const Attachment$json = {
  '1': 'Attachment',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'content_type', '3': 2, '4': 1, '5': 9, '10': 'contentType'},
    {'1': 'size', '3': 3, '4': 1, '5': 3, '10': 'size'},
    {'1': 'name', '3': 4, '4': 1, '5': 9, '10': 'name'},
    {'1': 'width', '3': 5, '4': 1, '5': 5, '10': 'width'},
    {'1': 'height', '3': 6, '4': 1, '5': 5, '10': 'height'},
    {'1': 'duration_ms', '3': 7, '4': 1, '5': 5, '10': 'durationMs'},
    {'1': 'thumbnail_key', '3': 8, '4': 1, '5': 9, '10': 'thumbnailKey'},
    {'1': 'caption', '3': 9, '4': 1, '5': 9, '10': 'caption'},
  ],
};

/// Descriptor for `Attachment`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List attachmentDescriptor = $convert
    .base64Decode('CgpBdHRhY2htZW50EhAKA2tleRgBIAEoCVIDa2V5EiEKDGNvbnRlbnRfdHlwZRgCIAEoCVILY2'
        '9udGVudFR5cGUSEgoEc2l6ZRgDIAEoA1IEc2l6ZRISCgRuYW1lGAQgASgJUgRuYW1lEhQKBXdp'
        'ZHRoGAUgASgFUgV3aWR0aBIWCgZoZWlnaHQYBiABKAVSBmhlaWdodBIfCgtkdXJhdGlvbl9tcx'
        'gHIAEoBVIKZHVyYXRpb25NcxIjCg10aHVtYm5haWxfa2V5GAggASgJUgx0aHVtYm5haWxLZXkS'
        'GAoHY2FwdGlvbhgJIAEoCVIHY2FwdGlvbg==');

@$core.Deprecated('Use customDescriptor instead')
const Custom$json = {
  '1': 'Custom',
  '2': [
    {'1': 'type', '3': 1, '4': 1, '5': 9, '10': 'type'},
    {'1': 'data', '3': 2, '4': 1, '5': 12, '10': 'data'},
    {'1': 'fallback_text', '3': 3, '4': 1, '5': 9, '10': 'fallbackText'},
  ],
};

/// Descriptor for `Custom`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List customDescriptor = $convert
    .base64Decode('CgZDdXN0b20SEgoEdHlwZRgBIAEoCVIEdHlwZRISCgRkYXRhGAIgASgMUgRkYXRhEiMKDWZhbG'
        'xiYWNrX3RleHQYAyABKAlSDGZhbGxiYWNrVGV4dA==');

@$core.Deprecated('Use systemEventDescriptor instead')
const SystemEvent$json = {
  '1': 'SystemEvent',
  '2': [
    {'1': 'type', '3': 1, '4': 1, '5': 14, '6': '.lark.chat.v1.SystemEventType', '10': 'type'},
    {'1': 'actor_id', '3': 2, '4': 1, '5': 9, '10': 'actorId'},
    {'1': 'user_ids', '3': 3, '4': 3, '5': 9, '10': 'userIds'},
    {'1': 'name', '3': 4, '4': 1, '5': 9, '10': 'name'},
    {'1': 'avatar_key', '3': 5, '4': 1, '5': 9, '10': 'avatarKey'},
    {'1': 'role', '3': 6, '4': 1, '5': 14, '6': '.lark.chat.v1.Role', '10': 'role'},
  ],
};

/// Descriptor for `SystemEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List systemEventDescriptor = $convert
    .base64Decode('CgtTeXN0ZW1FdmVudBIxCgR0eXBlGAEgASgOMh0ubGFyay5jaGF0LnYxLlN5c3RlbUV2ZW50VH'
        'lwZVIEdHlwZRIZCghhY3Rvcl9pZBgCIAEoCVIHYWN0b3JJZBIZCgh1c2VyX2lkcxgDIAMoCVIH'
        'dXNlcklkcxISCgRuYW1lGAQgASgJUgRuYW1lEh0KCmF2YXRhcl9rZXkYBSABKAlSCWF2YXRhck'
        'tleRImCgRyb2xlGAYgASgOMhIubGFyay5jaGF0LnYxLlJvbGVSBHJvbGU=');

@$core.Deprecated('Use messageDescriptor instead')
const Message$json = {
  '1': 'Message',
  '2': [
    {'1': 'message_id', '3': 1, '4': 1, '5': 3, '10': 'messageId'},
    {'1': 'conversation_id', '3': 2, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'seq', '3': 3, '4': 1, '5': 3, '10': 'seq'},
    {'1': 'sender_id', '3': 4, '4': 1, '5': 9, '10': 'senderId'},
    {'1': 'kind', '3': 5, '4': 1, '5': 14, '6': '.lark.chat.v1.MessageKind', '10': 'kind'},
    {'1': 'client_msg_id', '3': 6, '4': 1, '5': 9, '10': 'clientMsgId'},
    {'1': 'text', '3': 7, '4': 1, '5': 9, '10': 'text'},
    {
      '1': 'attachment',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.lark.chat.v1.Attachment',
      '10': 'attachment'
    },
    {'1': 'custom', '3': 9, '4': 1, '5': 11, '6': '.lark.chat.v1.Custom', '10': 'custom'},
    {'1': 'system', '3': 10, '4': 1, '5': 11, '6': '.lark.chat.v1.SystemEvent', '10': 'system'},
    {'1': 'target_seq', '3': 11, '4': 1, '5': 3, '10': 'targetSeq'},
    {
      '1': 'create_time',
      '3': 12,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'createTime'
    },
    {
      '1': 'edit_time',
      '3': 13,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'editTime'
    },
    {'1': 'recalled', '3': 14, '4': 1, '5': 8, '10': 'recalled'},
    {'1': 'mentions', '3': 15, '4': 3, '5': 9, '10': 'mentions'},
    {'1': 'mention_all', '3': 16, '4': 1, '5': 8, '10': 'mentionAll'},
    {'1': 'reply_to_seq', '3': 17, '4': 1, '5': 3, '10': 'replyToSeq'},
  ],
};

/// Descriptor for `Message`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List messageDescriptor = $convert
    .base64Decode('CgdNZXNzYWdlEh0KCm1lc3NhZ2VfaWQYASABKANSCW1lc3NhZ2VJZBInCg9jb252ZXJzYXRpb2'
        '5faWQYAiABKANSDmNvbnZlcnNhdGlvbklkEhAKA3NlcRgDIAEoA1IDc2VxEhsKCXNlbmRlcl9p'
        'ZBgEIAEoCVIIc2VuZGVySWQSLQoEa2luZBgFIAEoDjIZLmxhcmsuY2hhdC52MS5NZXNzYWdlS2'
        'luZFIEa2luZBIiCg1jbGllbnRfbXNnX2lkGAYgASgJUgtjbGllbnRNc2dJZBISCgR0ZXh0GAcg'
        'ASgJUgR0ZXh0EjgKCmF0dGFjaG1lbnQYCCABKAsyGC5sYXJrLmNoYXQudjEuQXR0YWNobWVudF'
        'IKYXR0YWNobWVudBIsCgZjdXN0b20YCSABKAsyFC5sYXJrLmNoYXQudjEuQ3VzdG9tUgZjdXN0'
        'b20SMQoGc3lzdGVtGAogASgLMhkubGFyay5jaGF0LnYxLlN5c3RlbUV2ZW50UgZzeXN0ZW0SHQ'
        'oKdGFyZ2V0X3NlcRgLIAEoA1IJdGFyZ2V0U2VxEjsKC2NyZWF0ZV90aW1lGAwgASgLMhouZ29v'
        'Z2xlLnByb3RvYnVmLlRpbWVzdGFtcFIKY3JlYXRlVGltZRI3CgllZGl0X3RpbWUYDSABKAsyGi'
        '5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wUghlZGl0VGltZRIaCghyZWNhbGxlZBgOIAEoCFII'
        'cmVjYWxsZWQSGgoIbWVudGlvbnMYDyADKAlSCG1lbnRpb25zEh8KC21lbnRpb25fYWxsGBAgAS'
        'gIUgptZW50aW9uQWxsEiAKDHJlcGx5X3RvX3NlcRgRIAEoA1IKcmVwbHlUb1NlcQ==');

@$core.Deprecated('Use changeDescriptor instead')
const Change$json = {
  '1': 'Change',
  '2': [
    {'1': 'seq', '3': 1, '4': 1, '5': 3, '10': 'seq'},
    {'1': 'type', '3': 2, '4': 1, '5': 14, '6': '.lark.chat.v1.ChangeType', '10': 'type'},
    {'1': 'conversation_id', '3': 3, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'time', '3': 4, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'time'},
    {
      '1': 'conversation',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.lark.chat.v1.Conversation',
      '10': 'conversation'
    },
    {'1': 'read_seq', '3': 6, '4': 1, '5': 3, '10': 'readSeq'},
    {'1': 'unread_count', '3': 7, '4': 1, '5': 3, '10': 'unreadCount'},
    {'1': 'muted', '3': 8, '4': 1, '5': 8, '10': 'muted'},
    {'1': 'role', '3': 9, '4': 1, '5': 14, '6': '.lark.chat.v1.Role', '10': 'role'},
  ],
};

/// Descriptor for `Change`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List changeDescriptor = $convert
    .base64Decode('CgZDaGFuZ2USEAoDc2VxGAEgASgDUgNzZXESLAoEdHlwZRgCIAEoDjIYLmxhcmsuY2hhdC52MS'
        '5DaGFuZ2VUeXBlUgR0eXBlEicKD2NvbnZlcnNhdGlvbl9pZBgDIAEoA1IOY29udmVyc2F0aW9u'
        'SWQSLgoEdGltZRgEIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSBHRpbWUSPgoMY2'
        '9udmVyc2F0aW9uGAUgASgLMhoubGFyay5jaGF0LnYxLkNvbnZlcnNhdGlvblIMY29udmVyc2F0'
        'aW9uEhkKCHJlYWRfc2VxGAYgASgDUgdyZWFkU2VxEiEKDHVucmVhZF9jb3VudBgHIAEoA1ILdW'
        '5yZWFkQ291bnQSFAoFbXV0ZWQYCCABKAhSBW11dGVkEiYKBHJvbGUYCSABKA4yEi5sYXJrLmNo'
        'YXQudjEuUm9sZVIEcm9sZQ==');

@$core.Deprecated('Use conversationActivityDescriptor instead')
const ConversationActivity$json = {
  '1': 'ConversationActivity',
  '2': [
    {'1': 'conversation_id', '3': 1, '4': 1, '5': 3, '10': 'conversationId'},
    {'1': 'max_seq', '3': 2, '4': 1, '5': 3, '10': 'maxSeq'},
    {'1': 'type', '3': 3, '4': 1, '5': 14, '6': '.lark.chat.v1.ConversationType', '10': 'type'},
    {'1': 'name', '3': 4, '4': 1, '5': 9, '10': 'name'},
    {'1': 'avatar_key', '3': 5, '4': 1, '5': 9, '10': 'avatarKey'},
    {'1': 'owner_id', '3': 6, '4': 1, '5': 9, '10': 'ownerId'},
    {'1': 'member_count', '3': 7, '4': 1, '5': 5, '10': 'memberCount'},
    {
      '1': 'update_time',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'updateTime'
    },
  ],
};

/// Descriptor for `ConversationActivity`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List conversationActivityDescriptor = $convert
    .base64Decode('ChRDb252ZXJzYXRpb25BY3Rpdml0eRInCg9jb252ZXJzYXRpb25faWQYASABKANSDmNvbnZlcn'
        'NhdGlvbklkEhcKB21heF9zZXEYAiABKANSBm1heFNlcRIyCgR0eXBlGAMgASgOMh4ubGFyay5j'
        'aGF0LnYxLkNvbnZlcnNhdGlvblR5cGVSBHR5cGUSEgoEbmFtZRgEIAEoCVIEbmFtZRIdCgphdm'
        'F0YXJfa2V5GAUgASgJUglhdmF0YXJLZXkSGQoIb3duZXJfaWQYBiABKAlSB293bmVySWQSIQoM'
        'bWVtYmVyX2NvdW50GAcgASgFUgttZW1iZXJDb3VudBI7Cgt1cGRhdGVfdGltZRgIIAEoCzIaLm'
        'dvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSCnVwZGF0ZVRpbWU=');
