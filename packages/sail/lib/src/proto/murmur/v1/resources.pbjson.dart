// This is a generated file - do not edit.
//
// Generated from murmur/v1/resources.proto.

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

@$core.Deprecated('Use visibilityDescriptor instead')
const Visibility$json = {
  '1': 'Visibility',
  '2': [
    {'1': 'VISIBILITY_UNSPECIFIED', '2': 0},
    {'1': 'VISIBILITY_EVERYONE', '2': 1},
    {'1': 'VISIBILITY_AUDIENCES', '2': 2},
    {'1': 'VISIBILITY_AUTHOR', '2': 3},
  ],
};

/// Descriptor for `Visibility`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List visibilityDescriptor = $convert
    .base64Decode('CgpWaXNpYmlsaXR5EhoKFlZJU0lCSUxJVFlfVU5TUEVDSUZJRUQQABIXChNWSVNJQklMSVRZX0'
        'VWRVJZT05FEAESGAoUVklTSUJJTElUWV9BVURJRU5DRVMQAhIVChFWSVNJQklMSVRZX0FVVEhP'
        'UhAD');

@$core.Deprecated('Use outcomeDescriptor instead')
const Outcome$json = {
  '1': 'Outcome',
  '2': [
    {'1': 'OUTCOME_UNSPECIFIED', '2': 0},
    {'1': 'OUTCOME_APPLIED', '2': 1},
    {'1': 'OUTCOME_UNCHANGED', '2': 2},
    {'1': 'OUTCOME_STALE', '2': 3},
    {'1': 'OUTCOME_CONFLICT', '2': 4},
    {'1': 'OUTCOME_LIMIT', '2': 5},
    {'1': 'OUTCOME_PENDING', '2': 6},
  ],
};

/// Descriptor for `Outcome`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List outcomeDescriptor = $convert
    .base64Decode('CgdPdXRjb21lEhcKE09VVENPTUVfVU5TUEVDSUZJRUQQABITCg9PVVRDT01FX0FQUExJRUQQAR'
        'IVChFPVVRDT01FX1VOQ0hBTkdFRBACEhEKDU9VVENPTUVfU1RBTEUQAxIUChBPVVRDT01FX0NP'
        'TkZMSUNUEAQSEQoNT1VUQ09NRV9MSU1JVBAFEhMKD09VVENPTUVfUEVORElORxAG');

@$core.Deprecated('Use postingDescriptor instead')
const Posting$json = {
  '1': 'Posting',
  '2': [
    {'1': 'POSTING_UNSPECIFIED', '2': 0},
    {'1': 'POSTING_BACKEND', '2': 1},
    {'1': 'POSTING_OWNER', '2': 2},
    {'1': 'POSTING_MEMBERS', '2': 3},
  ],
};

/// Descriptor for `Posting`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List postingDescriptor = $convert
    .base64Decode('CgdQb3N0aW5nEhcKE1BPU1RJTkdfVU5TUEVDSUZJRUQQABITCg9QT1NUSU5HX0JBQ0tFTkQQAR'
        'IRCg1QT1NUSU5HX09XTkVSEAISEwoPUE9TVElOR19NRU1CRVJTEAM=');

@$core.Deprecated('Use attachmentDescriptor instead')
const Attachment$json = {
  '1': 'Attachment',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'content_type', '3': 2, '4': 1, '5': 9, '10': 'contentType'},
  ],
};

/// Descriptor for `Attachment`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List attachmentDescriptor = $convert
    .base64Decode('CgpBdHRhY2htZW50EhAKA2tleRgBIAEoCVIDa2V5EiEKDGNvbnRlbnRfdHlwZRgCIAEoCVILY2'
        '9udGVudFR5cGU=');

@$core.Deprecated('Use refDescriptor instead')
const Ref$json = {
  '1': 'Ref',
  '2': [
    {'1': 'kind', '3': 1, '4': 1, '5': 9, '10': 'kind'},
    {'1': 'id', '3': 2, '4': 1, '5': 9, '10': 'id'},
    {'1': 'title', '3': 3, '4': 1, '5': 9, '10': 'title'},
  ],
};

/// Descriptor for `Ref`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List refDescriptor = $convert
    .base64Decode('CgNSZWYSEgoEa2luZBgBIAEoCVIEa2luZBIOCgJpZBgCIAEoCVICaWQSFAoFdGl0bGUYAyABKA'
        'lSBXRpdGxl');

@$core.Deprecated('Use postContentDescriptor instead')
const PostContent$json = {
  '1': 'PostContent',
  '2': [
    {'1': 'text', '3': 1, '4': 1, '5': 9, '10': 'text'},
    {
      '1': 'attachments',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.murmur.v1.Attachment',
      '10': 'attachments'
    },
    {'1': 'tags', '3': 3, '4': 3, '5': 9, '10': 'tags'},
    {'1': 'place', '3': 4, '4': 1, '5': 9, '10': 'place'},
    {'1': 'refs', '3': 5, '4': 3, '5': 11, '6': '.murmur.v1.Ref', '10': 'refs'},
    {
      '1': 'attributes',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.murmur.v1.PostContent.AttributesEntry',
      '10': 'attributes'
    },
    {'1': 'visibility', '3': 7, '4': 1, '5': 14, '6': '.murmur.v1.Visibility', '10': 'visibility'},
    {'1': 'audiences', '3': 8, '4': 3, '5': 9, '10': 'audiences'},
  ],
  '3': [PostContent_AttributesEntry$json],
};

@$core.Deprecated('Use postContentDescriptor instead')
const PostContent_AttributesEntry$json = {
  '1': 'AttributesEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `PostContent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List postContentDescriptor = $convert
    .base64Decode('CgtQb3N0Q29udGVudBISCgR0ZXh0GAEgASgJUgR0ZXh0EjcKC2F0dGFjaG1lbnRzGAIgAygLMh'
        'UubXVybXVyLnYxLkF0dGFjaG1lbnRSC2F0dGFjaG1lbnRzEhIKBHRhZ3MYAyADKAlSBHRhZ3MS'
        'FAoFcGxhY2UYBCABKAlSBXBsYWNlEiIKBHJlZnMYBSADKAsyDi5tdXJtdXIudjEuUmVmUgRyZW'
        'ZzEkYKCmF0dHJpYnV0ZXMYBiADKAsyJi5tdXJtdXIudjEuUG9zdENvbnRlbnQuQXR0cmlidXRl'
        'c0VudHJ5UgphdHRyaWJ1dGVzEjUKCnZpc2liaWxpdHkYByABKA4yFS5tdXJtdXIudjEuVmlzaW'
        'JpbGl0eVIKdmlzaWJpbGl0eRIcCglhdWRpZW5jZXMYCCADKAlSCWF1ZGllbmNlcxo9Cg9BdHRy'
        'aWJ1dGVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4AQ'
        '==');

@$core.Deprecated('Use postDescriptor instead')
const Post$json = {
  '1': 'Post',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'author', '3': 2, '4': 1, '5': 9, '10': 'author'},
    {'1': 'content', '3': 3, '4': 1, '5': 11, '6': '.murmur.v1.PostContent', '10': 'content'},
    {
      '1': 'reactions',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.murmur.v1.ReactionSummary',
      '10': 'reactions'
    },
    {'1': 'comment_count', '3': 5, '4': 1, '5': 3, '10': 'commentCount'},
    {
      '1': 'create_time',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'createTime'
    },
  ],
};

/// Descriptor for `Post`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List postDescriptor = $convert
    .base64Decode('CgRQb3N0Eg4KAmlkGAEgASgJUgJpZBIWCgZhdXRob3IYAiABKAlSBmF1dGhvchIwCgdjb250ZW'
        '50GAMgASgLMhYubXVybXVyLnYxLlBvc3RDb250ZW50Ugdjb250ZW50EjgKCXJlYWN0aW9ucxgE'
        'IAMoCzIaLm11cm11ci52MS5SZWFjdGlvblN1bW1hcnlSCXJlYWN0aW9ucxIjCg1jb21tZW50X2'
        'NvdW50GAUgASgDUgxjb21tZW50Q291bnQSOwoLY3JlYXRlX3RpbWUYBiABKAsyGi5nb29nbGUu'
        'cHJvdG9idWYuVGltZXN0YW1wUgpjcmVhdGVUaW1l');

@$core.Deprecated('Use reactionSummaryDescriptor instead')
const ReactionSummary$json = {
  '1': 'ReactionSummary',
  '2': [
    {'1': 'reaction', '3': 1, '4': 1, '5': 9, '10': 'reaction'},
    {'1': 'count', '3': 2, '4': 1, '5': 3, '10': 'count'},
    {'1': 'mine', '3': 3, '4': 1, '5': 8, '10': 'mine'},
  ],
};

/// Descriptor for `ReactionSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List reactionSummaryDescriptor = $convert
    .base64Decode('Cg9SZWFjdGlvblN1bW1hcnkSGgoIcmVhY3Rpb24YASABKAlSCHJlYWN0aW9uEhQKBWNvdW50GA'
        'IgASgDUgVjb3VudBISCgRtaW5lGAMgASgIUgRtaW5l');

@$core.Deprecated('Use commentDescriptor instead')
const Comment$json = {
  '1': 'Comment',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'post_id', '3': 2, '4': 1, '5': 9, '10': 'postId'},
    {'1': 'author', '3': 3, '4': 1, '5': 9, '10': 'author'},
    {'1': 'text', '3': 4, '4': 1, '5': 9, '10': 'text'},
    {'1': 'reply_to', '3': 5, '4': 1, '5': 9, '10': 'replyTo'},
    {'1': 'reply_to_author', '3': 6, '4': 1, '5': 9, '10': 'replyToAuthor'},
    {'1': 'reply_count', '3': 7, '4': 1, '5': 3, '10': 'replyCount'},
    {
      '1': 'create_time',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'createTime'
    },
  ],
};

/// Descriptor for `Comment`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List commentDescriptor = $convert
    .base64Decode('CgdDb21tZW50Eg4KAmlkGAEgASgJUgJpZBIXCgdwb3N0X2lkGAIgASgJUgZwb3N0SWQSFgoGYX'
        'V0aG9yGAMgASgJUgZhdXRob3ISEgoEdGV4dBgEIAEoCVIEdGV4dBIZCghyZXBseV90bxgFIAEo'
        'CVIHcmVwbHlUbxImCg9yZXBseV90b19hdXRob3IYBiABKAlSDXJlcGx5VG9BdXRob3ISHwoLcm'
        'VwbHlfY291bnQYByABKANSCnJlcGx5Q291bnQSOwoLY3JlYXRlX3RpbWUYCCABKAsyGi5nb29n'
        'bGUucHJvdG9idWYuVGltZXN0YW1wUgpjcmVhdGVUaW1l');

@$core.Deprecated('Use personDescriptor instead')
const Person$json = {
  '1': 'Person',
  '2': [
    {'1': 'user_id', '3': 1, '4': 1, '5': 9, '10': 'userId'},
    {'1': 'post_count', '3': 2, '4': 1, '5': 3, '10': 'postCount'},
    {'1': 'subscriber_count', '3': 3, '4': 1, '5': 3, '10': 'subscriberCount'},
    {'1': 'subscription_count', '3': 4, '4': 1, '5': 3, '10': 'subscriptionCount'},
    {'1': 'subscribed', '3': 5, '4': 1, '5': 8, '10': 'subscribed'},
  ],
};

/// Descriptor for `Person`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List personDescriptor = $convert
    .base64Decode('CgZQZXJzb24SFwoHdXNlcl9pZBgBIAEoCVIGdXNlcklkEh0KCnBvc3RfY291bnQYAiABKANSCX'
        'Bvc3RDb3VudBIpChBzdWJzY3JpYmVyX2NvdW50GAMgASgDUg9zdWJzY3JpYmVyQ291bnQSLQoS'
        'c3Vic2NyaXB0aW9uX2NvdW50GAQgASgDUhFzdWJzY3JpcHRpb25Db3VudBIeCgpzdWJzY3JpYm'
        'VkGAUgASgIUgpzdWJzY3JpYmVk');

@$core.Deprecated('Use subscriptionDescriptor instead')
const Subscription$json = {
  '1': 'Subscription',
  '2': [
    {'1': 'user_id', '3': 1, '4': 1, '5': 9, '10': 'userId'},
    {
      '1': 'create_time',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'createTime'
    },
    {'1': 'subscribed', '3': 3, '4': 1, '5': 8, '10': 'subscribed'},
  ],
};

/// Descriptor for `Subscription`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List subscriptionDescriptor = $convert
    .base64Decode('CgxTdWJzY3JpcHRpb24SFwoHdXNlcl9pZBgBIAEoCVIGdXNlcklkEjsKC2NyZWF0ZV90aW1lGA'
        'IgASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcFIKY3JlYXRlVGltZRIeCgpzdWJzY3Jp'
        'YmVkGAMgASgIUgpzdWJzY3JpYmVk');

@$core.Deprecated('Use reportDescriptor instead')
const Report$json = {
  '1': 'Report',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'kind', '3': 2, '4': 1, '5': 9, '10': 'kind'},
    {
      '1': 'create_time',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'createTime'
    },
  ],
};

/// Descriptor for `Report`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List reportDescriptor = $convert
    .base64Decode('CgZSZXBvcnQSDgoCaWQYASABKAlSAmlkEhIKBGtpbmQYAiABKAlSBGtpbmQSOwoLY3JlYXRlX3'
        'RpbWUYAyABKAsyGi5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wUgpjcmVhdGVUaW1l');

@$core.Deprecated('Use audienceDescriptor instead')
const Audience$json = {
  '1': 'Audience',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'owner', '3': 2, '4': 1, '5': 9, '10': 'owner'},
    {'1': 'posting', '3': 3, '4': 1, '5': 14, '6': '.murmur.v1.Posting', '10': 'posting'},
    {'1': 'member_count', '3': 4, '4': 1, '5': 3, '10': 'memberCount'},
    {'1': 'revision', '3': 5, '4': 1, '5': 3, '10': 'revision'},
    {'1': 'settings_revision', '3': 6, '4': 1, '5': 3, '10': 'settingsRevision'},
    {'1': 'members_revision', '3': 7, '4': 1, '5': 3, '10': 'membersRevision'},
  ],
};

/// Descriptor for `Audience`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List audienceDescriptor = $convert
    .base64Decode('CghBdWRpZW5jZRISCgRuYW1lGAEgASgJUgRuYW1lEhQKBW93bmVyGAIgASgJUgVvd25lchIsCg'
        'dwb3N0aW5nGAMgASgOMhIubXVybXVyLnYxLlBvc3RpbmdSB3Bvc3RpbmcSIQoMbWVtYmVyX2Nv'
        'dW50GAQgASgDUgttZW1iZXJDb3VudBIaCghyZXZpc2lvbhgFIAEoA1IIcmV2aXNpb24SKwoRc2'
        'V0dGluZ3NfcmV2aXNpb24YBiABKANSEHNldHRpbmdzUmV2aXNpb24SKQoQbWVtYmVyc19yZXZp'
        'c2lvbhgHIAEoA1IPbWVtYmVyc1JldmlzaW9u');
