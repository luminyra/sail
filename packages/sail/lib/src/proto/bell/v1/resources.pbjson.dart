// This is a generated file - do not edit.
//
// Generated from bell/v1/resources.proto.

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

@$core.Deprecated('Use channelDescriptor instead')
const Channel$json = {
  '1': 'Channel',
  '2': [
    {'1': 'CHANNEL_UNSPECIFIED', '2': 0},
    {'1': 'CHANNEL_EMAIL', '2': 1},
    {'1': 'CHANNEL_SMS', '2': 2},
    {'1': 'CHANNEL_PUSH', '2': 3},
    {'1': 'CHANNEL_INBOX', '2': 4},
    {'1': 'CHANNEL_WEBHOOK', '2': 5},
    {'1': 'CHANNEL_WECOM', '2': 6},
    {'1': 'CHANNEL_DINGTALK', '2': 7},
    {'1': 'CHANNEL_FEISHU', '2': 8},
    {'1': 'CHANNEL_WECHAT', '2': 9},
  ],
};

/// Descriptor for `Channel`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List channelDescriptor = $convert
    .base64Decode('CgdDaGFubmVsEhcKE0NIQU5ORUxfVU5TUEVDSUZJRUQQABIRCg1DSEFOTkVMX0VNQUlMEAESDw'
        'oLQ0hBTk5FTF9TTVMQAhIQCgxDSEFOTkVMX1BVU0gQAxIRCg1DSEFOTkVMX0lOQk9YEAQSEwoP'
        'Q0hBTk5FTF9XRUJIT09LEAUSEQoNQ0hBTk5FTF9XRUNPTRAGEhQKEENIQU5ORUxfRElOR1RBTE'
        'sQBxISCg5DSEFOTkVMX0ZFSVNIVRAIEhIKDkNIQU5ORUxfV0VDSEFUEAk=');

@$core.Deprecated('Use notificationStateDescriptor instead')
const NotificationState$json = {
  '1': 'NotificationState',
  '2': [
    {'1': 'NOTIFICATION_STATE_UNSPECIFIED', '2': 0},
    {'1': 'NOTIFICATION_STATE_ACCEPTED', '2': 1},
    {'1': 'NOTIFICATION_STATE_PLANNED', '2': 2},
    {'1': 'NOTIFICATION_STATE_FAILED', '2': 3},
  ],
};

/// Descriptor for `NotificationState`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List notificationStateDescriptor = $convert
    .base64Decode('ChFOb3RpZmljYXRpb25TdGF0ZRIiCh5OT1RJRklDQVRJT05fU1RBVEVfVU5TUEVDSUZJRUQQAB'
        'IfChtOT1RJRklDQVRJT05fU1RBVEVfQUNDRVBURUQQARIeChpOT1RJRklDQVRJT05fU1RBVEVf'
        'UExBTk5FRBACEh0KGU5PVElGSUNBVElPTl9TVEFURV9GQUlMRUQQAw==');

@$core.Deprecated('Use deliveryStateDescriptor instead')
const DeliveryState$json = {
  '1': 'DeliveryState',
  '2': [
    {'1': 'DELIVERY_STATE_UNSPECIFIED', '2': 0},
    {'1': 'DELIVERY_STATE_PENDING', '2': 1},
    {'1': 'DELIVERY_STATE_SENT', '2': 2},
    {'1': 'DELIVERY_STATE_DELIVERED', '2': 3},
    {'1': 'DELIVERY_STATE_FAILED', '2': 4},
    {'1': 'DELIVERY_STATE_SKIPPED', '2': 5},
    {'1': 'DELIVERY_STATE_THROTTLED', '2': 6},
    {'1': 'DELIVERY_STATE_EXPIRED', '2': 7},
  ],
};

/// Descriptor for `DeliveryState`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List deliveryStateDescriptor = $convert
    .base64Decode('Cg1EZWxpdmVyeVN0YXRlEh4KGkRFTElWRVJZX1NUQVRFX1VOU1BFQ0lGSUVEEAASGgoWREVMSV'
        'ZFUllfU1RBVEVfUEVORElORxABEhcKE0RFTElWRVJZX1NUQVRFX1NFTlQQAhIcChhERUxJVkVS'
        'WV9TVEFURV9ERUxJVkVSRUQQAxIZChVERUxJVkVSWV9TVEFURV9GQUlMRUQQBBIaChZERUxJVk'
        'VSWV9TVEFURV9TS0lQUEVEEAUSHAoYREVMSVZFUllfU1RBVEVfVEhST1RUTEVEEAYSGgoWREVM'
        'SVZFUllfU1RBVEVfRVhQSVJFRBAH');

@$core.Deprecated('Use recipientDescriptor instead')
const Recipient$json = {
  '1': 'Recipient',
  '2': [
    {'1': 'user_id', '3': 1, '4': 1, '5': 9, '10': 'userId'},
    {'1': 'email', '3': 2, '4': 1, '5': 9, '10': 'email'},
    {'1': 'phone', '3': 3, '4': 1, '5': 9, '10': 'phone'},
    {'1': 'wecom_user_id', '3': 4, '4': 1, '5': 9, '10': 'wecomUserId'},
    {'1': 'dingtalk_user_id', '3': 5, '4': 1, '5': 9, '10': 'dingtalkUserId'},
    {'1': 'feishu_open_id', '3': 6, '4': 1, '5': 9, '10': 'feishuOpenId'},
    {'1': 'wechat_openid', '3': 7, '4': 1, '5': 9, '10': 'wechatOpenid'},
    {'1': 'wecom_group', '3': 8, '4': 1, '5': 9, '10': 'wecomGroup'},
    {'1': 'dingtalk_group', '3': 9, '4': 1, '5': 9, '10': 'dingtalkGroup'},
    {'1': 'feishu_group', '3': 10, '4': 1, '5': 9, '10': 'feishuGroup'},
  ],
};

/// Descriptor for `Recipient`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List recipientDescriptor = $convert
    .base64Decode('CglSZWNpcGllbnQSFwoHdXNlcl9pZBgBIAEoCVIGdXNlcklkEhQKBWVtYWlsGAIgASgJUgVlbW'
        'FpbBIUCgVwaG9uZRgDIAEoCVIFcGhvbmUSIgoNd2Vjb21fdXNlcl9pZBgEIAEoCVILd2Vjb21V'
        'c2VySWQSKAoQZGluZ3RhbGtfdXNlcl9pZBgFIAEoCVIOZGluZ3RhbGtVc2VySWQSJAoOZmVpc2'
        'h1X29wZW5faWQYBiABKAlSDGZlaXNodU9wZW5JZBIjCg13ZWNoYXRfb3BlbmlkGAcgASgJUgx3'
        'ZWNoYXRPcGVuaWQSHwoLd2Vjb21fZ3JvdXAYCCABKAlSCndlY29tR3JvdXASJQoOZGluZ3RhbG'
        'tfZ3JvdXAYCSABKAlSDWRpbmd0YWxrR3JvdXASIQoMZmVpc2h1X2dyb3VwGAogASgJUgtmZWlz'
        'aHVHcm91cA==');

@$core.Deprecated('Use notificationDescriptor instead')
const Notification$json = {
  '1': 'Notification',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'recipient', '3': 2, '4': 1, '5': 11, '6': '.bell.v1.Recipient', '10': 'recipient'},
    {'1': 'template', '3': 3, '4': 1, '5': 9, '10': 'template'},
    {'1': 'category', '3': 4, '4': 1, '5': 9, '10': 'category'},
    {'1': 'data', '3': 5, '4': 3, '5': 11, '6': '.bell.v1.Notification.DataEntry', '10': 'data'},
    {'1': 'locale', '3': 6, '4': 1, '5': 9, '10': 'locale'},
    {'1': 'idempotency_key', '3': 7, '4': 1, '5': 9, '10': 'idempotencyKey'},
    {'1': 'state', '3': 8, '4': 1, '5': 14, '6': '.bell.v1.NotificationState', '10': 'state'},
    {
      '1': 'create_time',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'createTime'
    },
    {
      '1': 'expire_time',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'expireTime'
    },
    {'1': 'deliveries', '3': 11, '4': 3, '5': 11, '6': '.bell.v1.Delivery', '10': 'deliveries'},
    {'1': 'template_version', '3': 12, '4': 1, '5': 5, '10': 'templateVersion'},
  ],
  '3': [Notification_DataEntry$json],
};

@$core.Deprecated('Use notificationDescriptor instead')
const Notification_DataEntry$json = {
  '1': 'DataEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `Notification`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List notificationDescriptor = $convert
    .base64Decode('CgxOb3RpZmljYXRpb24SDgoCaWQYASABKAlSAmlkEjAKCXJlY2lwaWVudBgCIAEoCzISLmJlbG'
        'wudjEuUmVjaXBpZW50UglyZWNpcGllbnQSGgoIdGVtcGxhdGUYAyABKAlSCHRlbXBsYXRlEhoK'
        'CGNhdGVnb3J5GAQgASgJUghjYXRlZ29yeRIzCgRkYXRhGAUgAygLMh8uYmVsbC52MS5Ob3RpZm'
        'ljYXRpb24uRGF0YUVudHJ5UgRkYXRhEhYKBmxvY2FsZRgGIAEoCVIGbG9jYWxlEicKD2lkZW1w'
        'b3RlbmN5X2tleRgHIAEoCVIOaWRlbXBvdGVuY3lLZXkSMAoFc3RhdGUYCCABKA4yGi5iZWxsLn'
        'YxLk5vdGlmaWNhdGlvblN0YXRlUgVzdGF0ZRI7CgtjcmVhdGVfdGltZRgJIAEoCzIaLmdvb2ds'
        'ZS5wcm90b2J1Zi5UaW1lc3RhbXBSCmNyZWF0ZVRpbWUSOwoLZXhwaXJlX3RpbWUYCiABKAsyGi'
        '5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wUgpleHBpcmVUaW1lEjEKCmRlbGl2ZXJpZXMYCyAD'
        'KAsyES5iZWxsLnYxLkRlbGl2ZXJ5UgpkZWxpdmVyaWVzEikKEHRlbXBsYXRlX3ZlcnNpb24YDC'
        'ABKAVSD3RlbXBsYXRlVmVyc2lvbho3CglEYXRhRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoF'
        'dmFsdWUYAiABKAlSBXZhbHVlOgI4AQ==');

@$core.Deprecated('Use deliveryDescriptor instead')
const Delivery$json = {
  '1': 'Delivery',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'channel', '3': 2, '4': 1, '5': 14, '6': '.bell.v1.Channel', '10': 'channel'},
    {'1': 'state', '3': 3, '4': 1, '5': 14, '6': '.bell.v1.DeliveryState', '10': 'state'},
    {'1': 'address', '3': 4, '4': 1, '5': 9, '10': 'address'},
    {'1': 'reason', '3': 5, '4': 1, '5': 9, '10': 'reason'},
    {'1': 'error', '3': 6, '4': 1, '5': 9, '10': 'error'},
    {'1': 'attempts', '3': 7, '4': 1, '5': 5, '10': 'attempts'},
    {'1': 'provider_id', '3': 8, '4': 1, '5': 9, '10': 'providerId'},
    {'1': 'fallback_of', '3': 9, '4': 1, '5': 9, '10': 'fallbackOf'},
    {
      '1': 'create_time',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'createTime'
    },
    {
      '1': 'update_time',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'updateTime'
    },
    {
      '1': 'deliver_time',
      '3': 12,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'deliverTime'
    },
    {'1': 'resend_of', '3': 13, '4': 1, '5': 9, '10': 'resendOf'},
  ],
};

/// Descriptor for `Delivery`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deliveryDescriptor = $convert
    .base64Decode('CghEZWxpdmVyeRIOCgJpZBgBIAEoCVICaWQSKgoHY2hhbm5lbBgCIAEoDjIQLmJlbGwudjEuQ2'
        'hhbm5lbFIHY2hhbm5lbBIsCgVzdGF0ZRgDIAEoDjIWLmJlbGwudjEuRGVsaXZlcnlTdGF0ZVIF'
        'c3RhdGUSGAoHYWRkcmVzcxgEIAEoCVIHYWRkcmVzcxIWCgZyZWFzb24YBSABKAlSBnJlYXNvbh'
        'IUCgVlcnJvchgGIAEoCVIFZXJyb3ISGgoIYXR0ZW1wdHMYByABKAVSCGF0dGVtcHRzEh8KC3By'
        'b3ZpZGVyX2lkGAggASgJUgpwcm92aWRlcklkEh8KC2ZhbGxiYWNrX29mGAkgASgJUgpmYWxsYm'
        'Fja09mEjsKC2NyZWF0ZV90aW1lGAogASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcFIK'
        'Y3JlYXRlVGltZRI7Cgt1cGRhdGVfdGltZRgLIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3'
        'RhbXBSCnVwZGF0ZVRpbWUSPQoMZGVsaXZlcl90aW1lGAwgASgLMhouZ29vZ2xlLnByb3RvYnVm'
        'LlRpbWVzdGFtcFILZGVsaXZlclRpbWUSGwoJcmVzZW5kX29mGA0gASgJUghyZXNlbmRPZg==');

@$core.Deprecated('Use inboxItemDescriptor instead')
const InboxItem$json = {
  '1': 'InboxItem',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'notification_id', '3': 2, '4': 1, '5': 9, '10': 'notificationId'},
    {'1': 'template', '3': 3, '4': 1, '5': 9, '10': 'template'},
    {'1': 'category', '3': 4, '4': 1, '5': 9, '10': 'category'},
    {'1': 'title', '3': 5, '4': 1, '5': 9, '10': 'title'},
    {'1': 'body', '3': 6, '4': 1, '5': 9, '10': 'body'},
    {'1': 'data', '3': 7, '4': 3, '5': 11, '6': '.bell.v1.InboxItem.DataEntry', '10': 'data'},
    {
      '1': 'create_time',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'createTime'
    },
    {
      '1': 'read_time',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'readTime'
    },
    {
      '1': 'expire_time',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'expireTime'
    },
    {
      '1': 'close_time',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'closeTime'
    },
    {'1': 'outcome', '3': 12, '4': 1, '5': 9, '10': 'outcome'},
  ],
  '3': [InboxItem_DataEntry$json],
};

@$core.Deprecated('Use inboxItemDescriptor instead')
const InboxItem_DataEntry$json = {
  '1': 'DataEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `InboxItem`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List inboxItemDescriptor = $convert
    .base64Decode('CglJbmJveEl0ZW0SDgoCaWQYASABKAlSAmlkEicKD25vdGlmaWNhdGlvbl9pZBgCIAEoCVIObm'
        '90aWZpY2F0aW9uSWQSGgoIdGVtcGxhdGUYAyABKAlSCHRlbXBsYXRlEhoKCGNhdGVnb3J5GAQg'
        'ASgJUghjYXRlZ29yeRIUCgV0aXRsZRgFIAEoCVIFdGl0bGUSEgoEYm9keRgGIAEoCVIEYm9keR'
        'IwCgRkYXRhGAcgAygLMhwuYmVsbC52MS5JbmJveEl0ZW0uRGF0YUVudHJ5UgRkYXRhEjsKC2Ny'
        'ZWF0ZV90aW1lGAggASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcFIKY3JlYXRlVGltZR'
        'I3CglyZWFkX3RpbWUYCSABKAsyGi5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wUghyZWFkVGlt'
        'ZRI7CgtleHBpcmVfdGltZRgKIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSCmV4cG'
        'lyZVRpbWUSOQoKY2xvc2VfdGltZRgLIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBS'
        'CWNsb3NlVGltZRIYCgdvdXRjb21lGAwgASgJUgdvdXRjb21lGjcKCURhdGFFbnRyeRIQCgNrZX'
        'kYASABKAlSA2tleRIUCgV2YWx1ZRgCIAEoCVIFdmFsdWU6AjgB');

@$core.Deprecated('Use preferencesDescriptor instead')
const Preferences$json = {
  '1': 'Preferences',
  '2': [
    {'1': 'locale', '3': 1, '4': 1, '5': 9, '10': 'locale'},
    {'1': 'time_zone', '3': 2, '4': 1, '5': 9, '10': 'timeZone'},
    {'1': 'quiet_hours', '3': 3, '4': 1, '5': 11, '6': '.bell.v1.QuietHours', '10': 'quietHours'},
    {'1': 'opt_outs', '3': 4, '4': 3, '5': 11, '6': '.bell.v1.OptOut', '10': 'optOuts'},
  ],
};

/// Descriptor for `Preferences`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List preferencesDescriptor = $convert
    .base64Decode('CgtQcmVmZXJlbmNlcxIWCgZsb2NhbGUYASABKAlSBmxvY2FsZRIbCgl0aW1lX3pvbmUYAiABKA'
        'lSCHRpbWVab25lEjQKC3F1aWV0X2hvdXJzGAMgASgLMhMuYmVsbC52MS5RdWlldEhvdXJzUgpx'
        'dWlldEhvdXJzEioKCG9wdF9vdXRzGAQgAygLMg8uYmVsbC52MS5PcHRPdXRSB29wdE91dHM=');

@$core.Deprecated('Use quietHoursDescriptor instead')
const QuietHours$json = {
  '1': 'QuietHours',
  '2': [
    {'1': 'start', '3': 1, '4': 1, '5': 9, '10': 'start'},
    {'1': 'end', '3': 2, '4': 1, '5': 9, '10': 'end'},
  ],
};

/// Descriptor for `QuietHours`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List quietHoursDescriptor = $convert
    .base64Decode('CgpRdWlldEhvdXJzEhQKBXN0YXJ0GAEgASgJUgVzdGFydBIQCgNlbmQYAiABKAlSA2VuZA==');

@$core.Deprecated('Use optOutDescriptor instead')
const OptOut$json = {
  '1': 'OptOut',
  '2': [
    {'1': 'category', '3': 1, '4': 1, '5': 9, '10': 'category'},
    {'1': 'channel', '3': 2, '4': 1, '5': 14, '6': '.bell.v1.Channel', '10': 'channel'},
  ],
};

/// Descriptor for `OptOut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List optOutDescriptor = $convert
    .base64Decode('CgZPcHRPdXQSGgoIY2F0ZWdvcnkYASABKAlSCGNhdGVnb3J5EioKB2NoYW5uZWwYAiABKA4yEC'
        '5iZWxsLnYxLkNoYW5uZWxSB2NoYW5uZWw=');

@$core.Deprecated('Use templateDescriptor instead')
const Template$json = {
  '1': 'Template',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'content', '3': 2, '4': 1, '5': 11, '6': '.bell.v1.TemplateContent', '10': 'content'},
    {'1': 'revision', '3': 3, '4': 1, '5': 3, '10': 'revision'},
    {'1': 'live_version', '3': 4, '4': 1, '5': 5, '10': 'liveVersion'},
    {'1': 'latest_version', '3': 5, '4': 1, '5': 5, '10': 'latestVersion'},
    {
      '1': 'create_time',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'createTime'
    },
    {
      '1': 'update_time',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'updateTime'
    },
    {'1': 'problems', '3': 8, '4': 3, '5': 9, '10': 'problems'},
  ],
};

/// Descriptor for `Template`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List templateDescriptor = $convert
    .base64Decode('CghUZW1wbGF0ZRISCgRuYW1lGAEgASgJUgRuYW1lEjIKB2NvbnRlbnQYAiABKAsyGC5iZWxsLn'
        'YxLlRlbXBsYXRlQ29udGVudFIHY29udGVudBIaCghyZXZpc2lvbhgDIAEoA1IIcmV2aXNpb24S'
        'IQoMbGl2ZV92ZXJzaW9uGAQgASgFUgtsaXZlVmVyc2lvbhIlCg5sYXRlc3RfdmVyc2lvbhgFIA'
        'EoBVINbGF0ZXN0VmVyc2lvbhI7CgtjcmVhdGVfdGltZRgGIAEoCzIaLmdvb2dsZS5wcm90b2J1'
        'Zi5UaW1lc3RhbXBSCmNyZWF0ZVRpbWUSOwoLdXBkYXRlX3RpbWUYByABKAsyGi5nb29nbGUucH'
        'JvdG9idWYuVGltZXN0YW1wUgp1cGRhdGVUaW1lEhoKCHByb2JsZW1zGAggAygJUghwcm9ibGVt'
        'cw==');

@$core.Deprecated('Use templateVersionDescriptor instead')
const TemplateVersion$json = {
  '1': 'TemplateVersion',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'version', '3': 2, '4': 1, '5': 5, '10': 'version'},
    {'1': 'content', '3': 3, '4': 1, '5': 11, '6': '.bell.v1.TemplateContent', '10': 'content'},
    {'1': 'revision', '3': 4, '4': 1, '5': 3, '10': 'revision'},
    {'1': 'live', '3': 5, '4': 1, '5': 8, '10': 'live'},
    {
      '1': 'create_time',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'createTime'
    },
    {'1': 'problems', '3': 7, '4': 3, '5': 9, '10': 'problems'},
  ],
};

/// Descriptor for `TemplateVersion`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List templateVersionDescriptor = $convert
    .base64Decode('Cg9UZW1wbGF0ZVZlcnNpb24SEgoEbmFtZRgBIAEoCVIEbmFtZRIYCgd2ZXJzaW9uGAIgASgFUg'
        'd2ZXJzaW9uEjIKB2NvbnRlbnQYAyABKAsyGC5iZWxsLnYxLlRlbXBsYXRlQ29udGVudFIHY29u'
        'dGVudBIaCghyZXZpc2lvbhgEIAEoA1IIcmV2aXNpb24SEgoEbGl2ZRgFIAEoCFIEbGl2ZRI7Cg'
        'tjcmVhdGVfdGltZRgGIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSCmNyZWF0ZVRp'
        'bWUSGgoIcHJvYmxlbXMYByADKAlSCHByb2JsZW1z');

@$core.Deprecated('Use templateContentDescriptor instead')
const TemplateContent$json = {
  '1': 'TemplateContent',
  '2': [
    {'1': 'category', '3': 1, '4': 1, '5': 9, '10': 'category'},
    {'1': 'channels', '3': 2, '4': 3, '5': 14, '6': '.bell.v1.Channel', '10': 'channels'},
    {
      '1': 'fallbacks',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.bell.v1.TemplateFallback',
      '10': 'fallbacks'
    },
    {'1': 'sms', '3': 4, '4': 1, '5': 11, '6': '.bell.v1.SmsTemplate', '10': 'sms'},
    {'1': 'wechat', '3': 5, '4': 1, '5': 11, '6': '.bell.v1.WechatTemplate', '10': 'wechat'},
    {'1': 'texts', '3': 6, '4': 3, '5': 11, '6': '.bell.v1.TemplateText', '10': 'texts'},
  ],
};

/// Descriptor for `TemplateContent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List templateContentDescriptor = $convert
    .base64Decode('Cg9UZW1wbGF0ZUNvbnRlbnQSGgoIY2F0ZWdvcnkYASABKAlSCGNhdGVnb3J5EiwKCGNoYW5uZW'
        'xzGAIgAygOMhAuYmVsbC52MS5DaGFubmVsUghjaGFubmVscxI3CglmYWxsYmFja3MYAyADKAsy'
        'GS5iZWxsLnYxLlRlbXBsYXRlRmFsbGJhY2tSCWZhbGxiYWNrcxImCgNzbXMYBCABKAsyFC5iZW'
        'xsLnYxLlNtc1RlbXBsYXRlUgNzbXMSLwoGd2VjaGF0GAUgASgLMhcuYmVsbC52MS5XZWNoYXRU'
        'ZW1wbGF0ZVIGd2VjaGF0EisKBXRleHRzGAYgAygLMhUuYmVsbC52MS5UZW1wbGF0ZVRleHRSBX'
        'RleHRz');

@$core.Deprecated('Use templateFallbackDescriptor instead')
const TemplateFallback$json = {
  '1': 'TemplateFallback',
  '2': [
    {'1': 'channel', '3': 1, '4': 1, '5': 14, '6': '.bell.v1.Channel', '10': 'channel'},
    {'1': 'fallback', '3': 2, '4': 1, '5': 14, '6': '.bell.v1.Channel', '10': 'fallback'},
  ],
};

/// Descriptor for `TemplateFallback`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List templateFallbackDescriptor = $convert
    .base64Decode('ChBUZW1wbGF0ZUZhbGxiYWNrEioKB2NoYW5uZWwYASABKA4yEC5iZWxsLnYxLkNoYW5uZWxSB2'
        'NoYW5uZWwSLAoIZmFsbGJhY2sYAiABKA4yEC5iZWxsLnYxLkNoYW5uZWxSCGZhbGxiYWNr');

@$core.Deprecated('Use smsTemplateDescriptor instead')
const SmsTemplate$json = {
  '1': 'SmsTemplate',
  '2': [
    {'1': 'template', '3': 1, '4': 1, '5': 9, '10': 'template'},
    {'1': 'params', '3': 2, '4': 3, '5': 9, '10': 'params'},
  ],
};

/// Descriptor for `SmsTemplate`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List smsTemplateDescriptor = $convert
    .base64Decode('CgtTbXNUZW1wbGF0ZRIaCgh0ZW1wbGF0ZRgBIAEoCVIIdGVtcGxhdGUSFgoGcGFyYW1zGAIgAy'
        'gJUgZwYXJhbXM=');

@$core.Deprecated('Use wechatTemplateDescriptor instead')
const WechatTemplate$json = {
  '1': 'WechatTemplate',
  '2': [
    {'1': 'template', '3': 1, '4': 1, '5': 9, '10': 'template'},
    {
      '1': 'params',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.bell.v1.WechatTemplate.ParamsEntry',
      '10': 'params'
    },
    {'1': 'url', '3': 3, '4': 1, '5': 9, '10': 'url'},
  ],
  '3': [WechatTemplate_ParamsEntry$json],
};

@$core.Deprecated('Use wechatTemplateDescriptor instead')
const WechatTemplate_ParamsEntry$json = {
  '1': 'ParamsEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `WechatTemplate`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List wechatTemplateDescriptor = $convert
    .base64Decode('Cg5XZWNoYXRUZW1wbGF0ZRIaCgh0ZW1wbGF0ZRgBIAEoCVIIdGVtcGxhdGUSOwoGcGFyYW1zGA'
        'IgAygLMiMuYmVsbC52MS5XZWNoYXRUZW1wbGF0ZS5QYXJhbXNFbnRyeVIGcGFyYW1zEhAKA3Vy'
        'bBgDIAEoCVIDdXJsGjkKC1BhcmFtc0VudHJ5EhAKA2tleRgBIAEoCVIDa2V5EhQKBXZhbHVlGA'
        'IgASgJUgV2YWx1ZToCOAE=');

@$core.Deprecated('Use templateTextDescriptor instead')
const TemplateText$json = {
  '1': 'TemplateText',
  '2': [
    {'1': 'locale', '3': 1, '4': 1, '5': 9, '10': 'locale'},
    {'1': 'channel', '3': 2, '4': 1, '5': 14, '6': '.bell.v1.Channel', '10': 'channel'},
    {'1': 'subject', '3': 3, '4': 1, '5': 9, '10': 'subject'},
    {'1': 'text', '3': 4, '4': 1, '5': 9, '10': 'text'},
    {'1': 'html', '3': 5, '4': 1, '5': 9, '10': 'html'},
    {'1': 'title', '3': 6, '4': 1, '5': 9, '10': 'title'},
    {'1': 'body', '3': 7, '4': 1, '5': 9, '10': 'body'},
  ],
};

/// Descriptor for `TemplateText`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List templateTextDescriptor = $convert
    .base64Decode('CgxUZW1wbGF0ZVRleHQSFgoGbG9jYWxlGAEgASgJUgZsb2NhbGUSKgoHY2hhbm5lbBgCIAEoDj'
        'IQLmJlbGwudjEuQ2hhbm5lbFIHY2hhbm5lbBIYCgdzdWJqZWN0GAMgASgJUgdzdWJqZWN0EhIK'
        'BHRleHQYBCABKAlSBHRleHQSEgoEaHRtbBgFIAEoCVIEaHRtbBIUCgV0aXRsZRgGIAEoCVIFdG'
        'l0bGUSEgoEYm9keRgHIAEoCVIEYm9keQ==');

@$core.Deprecated('Use channelPreviewDescriptor instead')
const ChannelPreview$json = {
  '1': 'ChannelPreview',
  '2': [
    {'1': 'channel', '3': 1, '4': 1, '5': 14, '6': '.bell.v1.Channel', '10': 'channel'},
    {'1': 'subject', '3': 2, '4': 1, '5': 9, '10': 'subject'},
    {'1': 'text', '3': 3, '4': 1, '5': 9, '10': 'text'},
    {'1': 'html', '3': 4, '4': 1, '5': 9, '10': 'html'},
    {'1': 'title', '3': 5, '4': 1, '5': 9, '10': 'title'},
    {'1': 'body', '3': 6, '4': 1, '5': 9, '10': 'body'},
    {'1': 'provider_template', '3': 7, '4': 1, '5': 9, '10': 'providerTemplate'},
    {
      '1': 'provider_params',
      '3': 8,
      '4': 3,
      '5': 11,
      '6': '.bell.v1.ChannelPreview.ProviderParamsEntry',
      '10': 'providerParams'
    },
    {'1': 'error', '3': 9, '4': 1, '5': 9, '10': 'error'},
  ],
  '3': [ChannelPreview_ProviderParamsEntry$json],
};

@$core.Deprecated('Use channelPreviewDescriptor instead')
const ChannelPreview_ProviderParamsEntry$json = {
  '1': 'ProviderParamsEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `ChannelPreview`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List channelPreviewDescriptor = $convert
    .base64Decode('Cg5DaGFubmVsUHJldmlldxIqCgdjaGFubmVsGAEgASgOMhAuYmVsbC52MS5DaGFubmVsUgdjaG'
        'FubmVsEhgKB3N1YmplY3QYAiABKAlSB3N1YmplY3QSEgoEdGV4dBgDIAEoCVIEdGV4dBISCgRo'
        'dG1sGAQgASgJUgRodG1sEhQKBXRpdGxlGAUgASgJUgV0aXRsZRISCgRib2R5GAYgASgJUgRib2'
        'R5EisKEXByb3ZpZGVyX3RlbXBsYXRlGAcgASgJUhBwcm92aWRlclRlbXBsYXRlElQKD3Byb3Zp'
        'ZGVyX3BhcmFtcxgIIAMoCzIrLmJlbGwudjEuQ2hhbm5lbFByZXZpZXcuUHJvdmlkZXJQYXJhbX'
        'NFbnRyeVIOcHJvdmlkZXJQYXJhbXMSFAoFZXJyb3IYCSABKAlSBWVycm9yGkEKE1Byb3ZpZGVy'
        'UGFyYW1zRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4AQ'
        '==');
