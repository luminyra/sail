// This is a generated file - do not edit.
//
// Generated from bell/v1/bell.proto.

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

@$core.Deprecated('Use sendRequestDescriptor instead')
const SendRequest$json = {
  '1': 'SendRequest',
  '2': [
    {'1': 'recipient', '3': 1, '4': 1, '5': 11, '6': '.bell.v1.Recipient', '10': 'recipient'},
    {'1': 'template', '3': 2, '4': 1, '5': 9, '10': 'template'},
    {'1': 'data', '3': 3, '4': 3, '5': 11, '6': '.bell.v1.SendRequest.DataEntry', '10': 'data'},
    {'1': 'channels', '3': 4, '4': 3, '5': 14, '6': '.bell.v1.Channel', '10': 'channels'},
    {'1': 'idempotency_key', '3': 5, '4': 1, '5': 9, '10': 'idempotencyKey'},
    {'1': 'locale', '3': 6, '4': 1, '5': 9, '10': 'locale'},
    {
      '1': 'expire_time',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'expireTime'
    },
  ],
  '3': [SendRequest_DataEntry$json],
};

@$core.Deprecated('Use sendRequestDescriptor instead')
const SendRequest_DataEntry$json = {
  '1': 'DataEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `SendRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sendRequestDescriptor = $convert
    .base64Decode('CgtTZW5kUmVxdWVzdBIwCglyZWNpcGllbnQYASABKAsyEi5iZWxsLnYxLlJlY2lwaWVudFIJcm'
        'VjaXBpZW50EhoKCHRlbXBsYXRlGAIgASgJUgh0ZW1wbGF0ZRIyCgRkYXRhGAMgAygLMh4uYmVs'
        'bC52MS5TZW5kUmVxdWVzdC5EYXRhRW50cnlSBGRhdGESLAoIY2hhbm5lbHMYBCADKA4yEC5iZW'
        'xsLnYxLkNoYW5uZWxSCGNoYW5uZWxzEicKD2lkZW1wb3RlbmN5X2tleRgFIAEoCVIOaWRlbXBv'
        'dGVuY3lLZXkSFgoGbG9jYWxlGAYgASgJUgZsb2NhbGUSOwoLZXhwaXJlX3RpbWUYByABKAsyGi'
        '5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wUgpleHBpcmVUaW1lGjcKCURhdGFFbnRyeRIQCgNr'
        'ZXkYASABKAlSA2tleRIUCgV2YWx1ZRgCIAEoCVIFdmFsdWU6AjgB');

@$core.Deprecated('Use sendResponseDescriptor instead')
const SendResponse$json = {
  '1': 'SendResponse',
  '2': [
    {
      '1': 'notification',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.bell.v1.Notification',
      '10': 'notification'
    },
    {'1': 'duplicate', '3': 2, '4': 1, '5': 8, '10': 'duplicate'},
  ],
};

/// Descriptor for `SendResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sendResponseDescriptor = $convert
    .base64Decode('CgxTZW5kUmVzcG9uc2USOQoMbm90aWZpY2F0aW9uGAEgASgLMhUuYmVsbC52MS5Ob3RpZmljYX'
        'Rpb25SDG5vdGlmaWNhdGlvbhIcCglkdXBsaWNhdGUYAiABKAhSCWR1cGxpY2F0ZQ==');

@$core.Deprecated('Use getNotificationRequestDescriptor instead')
const GetNotificationRequest$json = {
  '1': 'GetNotificationRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
  ],
};

/// Descriptor for `GetNotificationRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getNotificationRequestDescriptor =
    $convert.base64Decode('ChZHZXROb3RpZmljYXRpb25SZXF1ZXN0Eg4KAmlkGAEgASgJUgJpZA==');

@$core.Deprecated('Use listInboxRequestDescriptor instead')
const ListInboxRequest$json = {
  '1': 'ListInboxRequest',
  '2': [
    {'1': 'page_size', '3': 1, '4': 1, '5': 5, '10': 'pageSize'},
    {'1': 'page_token', '3': 2, '4': 1, '5': 9, '10': 'pageToken'},
    {'1': 'unread_only', '3': 3, '4': 1, '5': 8, '10': 'unreadOnly'},
  ],
};

/// Descriptor for `ListInboxRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listInboxRequestDescriptor = $convert
    .base64Decode('ChBMaXN0SW5ib3hSZXF1ZXN0EhsKCXBhZ2Vfc2l6ZRgBIAEoBVIIcGFnZVNpemUSHQoKcGFnZV'
        '90b2tlbhgCIAEoCVIJcGFnZVRva2VuEh8KC3VucmVhZF9vbmx5GAMgASgIUgp1bnJlYWRPbmx5');

@$core.Deprecated('Use listInboxResponseDescriptor instead')
const ListInboxResponse$json = {
  '1': 'ListInboxResponse',
  '2': [
    {'1': 'items', '3': 1, '4': 3, '5': 11, '6': '.bell.v1.InboxItem', '10': 'items'},
    {'1': 'next_page_token', '3': 2, '4': 1, '5': 9, '10': 'nextPageToken'},
    {'1': 'unread_count', '3': 3, '4': 1, '5': 3, '10': 'unreadCount'},
  ],
};

/// Descriptor for `ListInboxResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listInboxResponseDescriptor = $convert
    .base64Decode('ChFMaXN0SW5ib3hSZXNwb25zZRIoCgVpdGVtcxgBIAMoCzISLmJlbGwudjEuSW5ib3hJdGVtUg'
        'VpdGVtcxImCg9uZXh0X3BhZ2VfdG9rZW4YAiABKAlSDW5leHRQYWdlVG9rZW4SIQoMdW5yZWFk'
        'X2NvdW50GAMgASgDUgt1bnJlYWRDb3VudA==');

@$core.Deprecated('Use getUnreadCountRequestDescriptor instead')
const GetUnreadCountRequest$json = {
  '1': 'GetUnreadCountRequest',
};

/// Descriptor for `GetUnreadCountRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getUnreadCountRequestDescriptor =
    $convert.base64Decode('ChVHZXRVbnJlYWRDb3VudFJlcXVlc3Q=');

@$core.Deprecated('Use getUnreadCountResponseDescriptor instead')
const GetUnreadCountResponse$json = {
  '1': 'GetUnreadCountResponse',
  '2': [
    {'1': 'unread_count', '3': 1, '4': 1, '5': 3, '10': 'unreadCount'},
  ],
};

/// Descriptor for `GetUnreadCountResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getUnreadCountResponseDescriptor = $convert
    .base64Decode('ChZHZXRVbnJlYWRDb3VudFJlc3BvbnNlEiEKDHVucmVhZF9jb3VudBgBIAEoA1ILdW5yZWFkQ2'
        '91bnQ=');

@$core.Deprecated('Use markReadRequestDescriptor instead')
const MarkReadRequest$json = {
  '1': 'MarkReadRequest',
  '2': [
    {'1': 'ids', '3': 1, '4': 3, '5': 9, '10': 'ids'},
  ],
};

/// Descriptor for `MarkReadRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List markReadRequestDescriptor =
    $convert.base64Decode('Cg9NYXJrUmVhZFJlcXVlc3QSEAoDaWRzGAEgAygJUgNpZHM=');

@$core.Deprecated('Use markAllReadRequestDescriptor instead')
const MarkAllReadRequest$json = {
  '1': 'MarkAllReadRequest',
  '2': [
    {'1': 'before', '3': 1, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'before'},
  ],
};

/// Descriptor for `MarkAllReadRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List markAllReadRequestDescriptor = $convert
    .base64Decode('ChJNYXJrQWxsUmVhZFJlcXVlc3QSMgoGYmVmb3JlGAEgASgLMhouZ29vZ2xlLnByb3RvYnVmLl'
        'RpbWVzdGFtcFIGYmVmb3Jl');

@$core.Deprecated('Use getPreferencesRequestDescriptor instead')
const GetPreferencesRequest$json = {
  '1': 'GetPreferencesRequest',
};

/// Descriptor for `GetPreferencesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getPreferencesRequestDescriptor =
    $convert.base64Decode('ChVHZXRQcmVmZXJlbmNlc1JlcXVlc3Q=');

@$core.Deprecated('Use updatePreferencesRequestDescriptor instead')
const UpdatePreferencesRequest$json = {
  '1': 'UpdatePreferencesRequest',
  '2': [
    {'1': 'preferences', '3': 1, '4': 1, '5': 11, '6': '.bell.v1.Preferences', '10': 'preferences'},
  ],
};

/// Descriptor for `UpdatePreferencesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updatePreferencesRequestDescriptor = $convert
    .base64Decode('ChhVcGRhdGVQcmVmZXJlbmNlc1JlcXVlc3QSNgoLcHJlZmVyZW5jZXMYASABKAsyFC5iZWxsLn'
        'YxLlByZWZlcmVuY2VzUgtwcmVmZXJlbmNlcw==');

@$core.Deprecated('Use createTemplateRequestDescriptor instead')
const CreateTemplateRequest$json = {
  '1': 'CreateTemplateRequest',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'content', '3': 2, '4': 1, '5': 11, '6': '.bell.v1.TemplateContent', '10': 'content'},
  ],
};

/// Descriptor for `CreateTemplateRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createTemplateRequestDescriptor = $convert
    .base64Decode('ChVDcmVhdGVUZW1wbGF0ZVJlcXVlc3QSEgoEbmFtZRgBIAEoCVIEbmFtZRIyCgdjb250ZW50GA'
        'IgASgLMhguYmVsbC52MS5UZW1wbGF0ZUNvbnRlbnRSB2NvbnRlbnQ=');

@$core.Deprecated('Use updateTemplateRequestDescriptor instead')
const UpdateTemplateRequest$json = {
  '1': 'UpdateTemplateRequest',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'revision', '3': 2, '4': 1, '5': 3, '10': 'revision'},
    {'1': 'content', '3': 3, '4': 1, '5': 11, '6': '.bell.v1.TemplateContent', '10': 'content'},
  ],
};

/// Descriptor for `UpdateTemplateRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateTemplateRequestDescriptor = $convert
    .base64Decode('ChVVcGRhdGVUZW1wbGF0ZVJlcXVlc3QSEgoEbmFtZRgBIAEoCVIEbmFtZRIaCghyZXZpc2lvbh'
        'gCIAEoA1IIcmV2aXNpb24SMgoHY29udGVudBgDIAEoCzIYLmJlbGwudjEuVGVtcGxhdGVDb250'
        'ZW50Ugdjb250ZW50');

@$core.Deprecated('Use getTemplateRequestDescriptor instead')
const GetTemplateRequest$json = {
  '1': 'GetTemplateRequest',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
  ],
};

/// Descriptor for `GetTemplateRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getTemplateRequestDescriptor =
    $convert.base64Decode('ChJHZXRUZW1wbGF0ZVJlcXVlc3QSEgoEbmFtZRgBIAEoCVIEbmFtZQ==');

@$core.Deprecated('Use listTemplatesRequestDescriptor instead')
const ListTemplatesRequest$json = {
  '1': 'ListTemplatesRequest',
  '2': [
    {'1': 'page_size', '3': 1, '4': 1, '5': 5, '10': 'pageSize'},
    {'1': 'page_token', '3': 2, '4': 1, '5': 9, '10': 'pageToken'},
  ],
};

/// Descriptor for `ListTemplatesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listTemplatesRequestDescriptor = $convert
    .base64Decode('ChRMaXN0VGVtcGxhdGVzUmVxdWVzdBIbCglwYWdlX3NpemUYASABKAVSCHBhZ2VTaXplEh0KCn'
        'BhZ2VfdG9rZW4YAiABKAlSCXBhZ2VUb2tlbg==');

@$core.Deprecated('Use listTemplatesResponseDescriptor instead')
const ListTemplatesResponse$json = {
  '1': 'ListTemplatesResponse',
  '2': [
    {'1': 'templates', '3': 1, '4': 3, '5': 11, '6': '.bell.v1.Template', '10': 'templates'},
    {'1': 'next_page_token', '3': 2, '4': 1, '5': 9, '10': 'nextPageToken'},
  ],
};

/// Descriptor for `ListTemplatesResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listTemplatesResponseDescriptor = $convert
    .base64Decode('ChVMaXN0VGVtcGxhdGVzUmVzcG9uc2USLwoJdGVtcGxhdGVzGAEgAygLMhEuYmVsbC52MS5UZW'
        '1wbGF0ZVIJdGVtcGxhdGVzEiYKD25leHRfcGFnZV90b2tlbhgCIAEoCVINbmV4dFBhZ2VUb2tl'
        'bg==');

@$core.Deprecated('Use previewTemplateRequestDescriptor instead')
const PreviewTemplateRequest$json = {
  '1': 'PreviewTemplateRequest',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'version', '3': 2, '4': 1, '5': 5, '10': 'version'},
    {'1': 'locale', '3': 3, '4': 1, '5': 9, '10': 'locale'},
    {
      '1': 'data',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.bell.v1.PreviewTemplateRequest.DataEntry',
      '10': 'data'
    },
  ],
  '3': [PreviewTemplateRequest_DataEntry$json],
};

@$core.Deprecated('Use previewTemplateRequestDescriptor instead')
const PreviewTemplateRequest_DataEntry$json = {
  '1': 'DataEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `PreviewTemplateRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List previewTemplateRequestDescriptor = $convert
    .base64Decode('ChZQcmV2aWV3VGVtcGxhdGVSZXF1ZXN0EhIKBG5hbWUYASABKAlSBG5hbWUSGAoHdmVyc2lvbh'
        'gCIAEoBVIHdmVyc2lvbhIWCgZsb2NhbGUYAyABKAlSBmxvY2FsZRI9CgRkYXRhGAQgAygLMiku'
        'YmVsbC52MS5QcmV2aWV3VGVtcGxhdGVSZXF1ZXN0LkRhdGFFbnRyeVIEZGF0YRo3CglEYXRhRW'
        '50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4AQ==');

@$core.Deprecated('Use previewTemplateResponseDescriptor instead')
const PreviewTemplateResponse$json = {
  '1': 'PreviewTemplateResponse',
  '2': [
    {'1': 'locale', '3': 1, '4': 1, '5': 9, '10': 'locale'},
    {'1': 'channels', '3': 2, '4': 3, '5': 11, '6': '.bell.v1.ChannelPreview', '10': 'channels'},
    {'1': 'problems', '3': 3, '4': 3, '5': 9, '10': 'problems'},
  ],
};

/// Descriptor for `PreviewTemplateResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List previewTemplateResponseDescriptor = $convert
    .base64Decode('ChdQcmV2aWV3VGVtcGxhdGVSZXNwb25zZRIWCgZsb2NhbGUYASABKAlSBmxvY2FsZRIzCghjaG'
        'FubmVscxgCIAMoCzIXLmJlbGwudjEuQ2hhbm5lbFByZXZpZXdSCGNoYW5uZWxzEhoKCHByb2Js'
        'ZW1zGAMgAygJUghwcm9ibGVtcw==');

@$core.Deprecated('Use publishTemplateRequestDescriptor instead')
const PublishTemplateRequest$json = {
  '1': 'PublishTemplateRequest',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'revision', '3': 2, '4': 1, '5': 3, '10': 'revision'},
  ],
};

/// Descriptor for `PublishTemplateRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List publishTemplateRequestDescriptor = $convert
    .base64Decode('ChZQdWJsaXNoVGVtcGxhdGVSZXF1ZXN0EhIKBG5hbWUYASABKAlSBG5hbWUSGgoIcmV2aXNpb2'
        '4YAiABKANSCHJldmlzaW9u');

@$core.Deprecated('Use rollbackTemplateRequestDescriptor instead')
const RollbackTemplateRequest$json = {
  '1': 'RollbackTemplateRequest',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'version', '3': 2, '4': 1, '5': 5, '10': 'version'},
  ],
};

/// Descriptor for `RollbackTemplateRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List rollbackTemplateRequestDescriptor = $convert
    .base64Decode('ChdSb2xsYmFja1RlbXBsYXRlUmVxdWVzdBISCgRuYW1lGAEgASgJUgRuYW1lEhgKB3ZlcnNpb2'
        '4YAiABKAVSB3ZlcnNpb24=');

@$core.Deprecated('Use listTemplateVersionsRequestDescriptor instead')
const ListTemplateVersionsRequest$json = {
  '1': 'ListTemplateVersionsRequest',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'page_size', '3': 2, '4': 1, '5': 5, '10': 'pageSize'},
    {'1': 'page_token', '3': 3, '4': 1, '5': 9, '10': 'pageToken'},
  ],
};

/// Descriptor for `ListTemplateVersionsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listTemplateVersionsRequestDescriptor = $convert
    .base64Decode('ChtMaXN0VGVtcGxhdGVWZXJzaW9uc1JlcXVlc3QSEgoEbmFtZRgBIAEoCVIEbmFtZRIbCglwYW'
        'dlX3NpemUYAiABKAVSCHBhZ2VTaXplEh0KCnBhZ2VfdG9rZW4YAyABKAlSCXBhZ2VUb2tlbg==');

@$core.Deprecated('Use listTemplateVersionsResponseDescriptor instead')
const ListTemplateVersionsResponse$json = {
  '1': 'ListTemplateVersionsResponse',
  '2': [
    {'1': 'versions', '3': 1, '4': 3, '5': 11, '6': '.bell.v1.TemplateVersion', '10': 'versions'},
    {'1': 'next_page_token', '3': 2, '4': 1, '5': 9, '10': 'nextPageToken'},
  ],
};

/// Descriptor for `ListTemplateVersionsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listTemplateVersionsResponseDescriptor = $convert
    .base64Decode('ChxMaXN0VGVtcGxhdGVWZXJzaW9uc1Jlc3BvbnNlEjQKCHZlcnNpb25zGAEgAygLMhguYmVsbC'
        '52MS5UZW1wbGF0ZVZlcnNpb25SCHZlcnNpb25zEiYKD25leHRfcGFnZV90b2tlbhgCIAEoCVIN'
        'bmV4dFBhZ2VUb2tlbg==');

@$core.Deprecated('Use getTemplateVersionRequestDescriptor instead')
const GetTemplateVersionRequest$json = {
  '1': 'GetTemplateVersionRequest',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'version', '3': 2, '4': 1, '5': 5, '10': 'version'},
  ],
};

/// Descriptor for `GetTemplateVersionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getTemplateVersionRequestDescriptor = $convert
    .base64Decode('ChlHZXRUZW1wbGF0ZVZlcnNpb25SZXF1ZXN0EhIKBG5hbWUYASABKAlSBG5hbWUSGAoHdmVyc2'
        'lvbhgCIAEoBVIHdmVyc2lvbg==');

const $core.Map<$core.String, $core.dynamic> NotificationServiceBase$json = {
  '1': 'NotificationService',
  '2': [
    {'1': 'Send', '2': '.bell.v1.SendRequest', '3': '.bell.v1.SendResponse', '4': {}},
    {
      '1': 'GetNotification',
      '2': '.bell.v1.GetNotificationRequest',
      '3': '.bell.v1.Notification',
      '4': {}
    },
  ],
};

@$core.Deprecated('Use notificationServiceDescriptor instead')
const $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
    NotificationServiceBase$messageJson = {
  '.bell.v1.SendRequest': SendRequest$json,
  '.bell.v1.Recipient': $0.Recipient$json,
  '.bell.v1.SendRequest.DataEntry': SendRequest_DataEntry$json,
  '.google.protobuf.Timestamp': $1.Timestamp$json,
  '.bell.v1.SendResponse': SendResponse$json,
  '.bell.v1.Notification': $0.Notification$json,
  '.bell.v1.Notification.DataEntry': $0.Notification_DataEntry$json,
  '.bell.v1.Delivery': $0.Delivery$json,
  '.bell.v1.GetNotificationRequest': GetNotificationRequest$json,
};

/// Descriptor for `NotificationService`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List notificationServiceDescriptor = $convert
    .base64Decode('ChNOb3RpZmljYXRpb25TZXJ2aWNlElUKBFNlbmQSFC5iZWxsLnYxLlNlbmRSZXF1ZXN0GhUuYm'
        'VsbC52MS5TZW5kUmVzcG9uc2UiIJr/GgCC0+STAhYiES92MS9ub3RpZmljYXRpb25zOgEqEm0K'
        'D0dldE5vdGlmaWNhdGlvbhIfLmJlbGwudjEuR2V0Tm90aWZpY2F0aW9uUmVxdWVzdBoVLmJlbG'
        'wudjEuTm90aWZpY2F0aW9uIiKa/xoAgtPkkwIYEhYvdjEvbm90aWZpY2F0aW9ucy97aWR9');

const $core.Map<$core.String, $core.dynamic> InboxServiceBase$json = {
  '1': 'InboxService',
  '2': [
    {
      '1': 'ListInbox',
      '2': '.bell.v1.ListInboxRequest',
      '3': '.bell.v1.ListInboxResponse',
      '4': {}
    },
    {
      '1': 'GetUnreadCount',
      '2': '.bell.v1.GetUnreadCountRequest',
      '3': '.bell.v1.GetUnreadCountResponse',
      '4': {}
    },
    {
      '1': 'MarkRead',
      '2': '.bell.v1.MarkReadRequest',
      '3': '.bell.v1.GetUnreadCountResponse',
      '4': {}
    },
    {
      '1': 'MarkAllRead',
      '2': '.bell.v1.MarkAllReadRequest',
      '3': '.bell.v1.GetUnreadCountResponse',
      '4': {}
    },
    {
      '1': 'GetPreferences',
      '2': '.bell.v1.GetPreferencesRequest',
      '3': '.bell.v1.Preferences',
      '4': {}
    },
    {
      '1': 'UpdatePreferences',
      '2': '.bell.v1.UpdatePreferencesRequest',
      '3': '.bell.v1.Preferences',
      '4': {}
    },
  ],
};

@$core.Deprecated('Use inboxServiceDescriptor instead')
const $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>> InboxServiceBase$messageJson =
    {
  '.bell.v1.ListInboxRequest': ListInboxRequest$json,
  '.bell.v1.ListInboxResponse': ListInboxResponse$json,
  '.bell.v1.InboxItem': $0.InboxItem$json,
  '.bell.v1.InboxItem.DataEntry': $0.InboxItem_DataEntry$json,
  '.google.protobuf.Timestamp': $1.Timestamp$json,
  '.bell.v1.GetUnreadCountRequest': GetUnreadCountRequest$json,
  '.bell.v1.GetUnreadCountResponse': GetUnreadCountResponse$json,
  '.bell.v1.MarkReadRequest': MarkReadRequest$json,
  '.bell.v1.MarkAllReadRequest': MarkAllReadRequest$json,
  '.bell.v1.GetPreferencesRequest': GetPreferencesRequest$json,
  '.bell.v1.Preferences': $0.Preferences$json,
  '.bell.v1.QuietHours': $0.QuietHours$json,
  '.bell.v1.OptOut': $0.OptOut$json,
  '.bell.v1.UpdatePreferencesRequest': UpdatePreferencesRequest$json,
};

/// Descriptor for `InboxService`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List inboxServiceDescriptor = $convert
    .base64Decode('CgxJbmJveFNlcnZpY2USWQoJTGlzdEluYm94EhkuYmVsbC52MS5MaXN0SW5ib3hSZXF1ZXN0Gh'
        'ouYmVsbC52MS5MaXN0SW5ib3hSZXNwb25zZSIVmv8aAILT5JMCCxIJL3YxL2luYm94EnQKDkdl'
        'dFVucmVhZENvdW50Eh4uYmVsbC52MS5HZXRVbnJlYWRDb3VudFJlcXVlc3QaHy5iZWxsLnYxLk'
        'dldFVucmVhZENvdW50UmVzcG9uc2UiIZr/GgCC0+STAhcSFS92MS9pbmJveDp1bnJlYWRDb3Vu'
        'dBJoCghNYXJrUmVhZBIYLmJlbGwudjEuTWFya1JlYWRSZXF1ZXN0Gh8uYmVsbC52MS5HZXRVbn'
        'JlYWRDb3VudFJlc3BvbnNlIiGa/xoAgtPkkwIXIhIvdjEvaW5ib3g6bWFya1JlYWQ6ASoScQoL'
        'TWFya0FsbFJlYWQSGy5iZWxsLnYxLk1hcmtBbGxSZWFkUmVxdWVzdBofLmJlbGwudjEuR2V0VW'
        '5yZWFkQ291bnRSZXNwb25zZSIkmv8aAILT5JMCGiIVL3YxL2luYm94Om1hcmtBbGxSZWFkOgEq'
        'EmMKDkdldFByZWZlcmVuY2VzEh4uYmVsbC52MS5HZXRQcmVmZXJlbmNlc1JlcXVlc3QaFC5iZW'
        'xsLnYxLlByZWZlcmVuY2VzIhua/xoAgtPkkwIREg8vdjEvcHJlZmVyZW5jZXMSdgoRVXBkYXRl'
        'UHJlZmVyZW5jZXMSIS5iZWxsLnYxLlVwZGF0ZVByZWZlcmVuY2VzUmVxdWVzdBoULmJlbGwudj'
        'EuUHJlZmVyZW5jZXMiKJr/GgCC0+STAh4aDy92MS9wcmVmZXJlbmNlczoLcHJlZmVyZW5jZXM=');

const $core.Map<$core.String, $core.dynamic> TemplateServiceBase$json = {
  '1': 'TemplateService',
  '2': [
    {
      '1': 'CreateTemplate',
      '2': '.bell.v1.CreateTemplateRequest',
      '3': '.bell.v1.Template',
      '4': {}
    },
    {
      '1': 'UpdateTemplate',
      '2': '.bell.v1.UpdateTemplateRequest',
      '3': '.bell.v1.Template',
      '4': {}
    },
    {'1': 'GetTemplate', '2': '.bell.v1.GetTemplateRequest', '3': '.bell.v1.Template', '4': {}},
    {
      '1': 'ListTemplates',
      '2': '.bell.v1.ListTemplatesRequest',
      '3': '.bell.v1.ListTemplatesResponse',
      '4': {}
    },
    {
      '1': 'PreviewTemplate',
      '2': '.bell.v1.PreviewTemplateRequest',
      '3': '.bell.v1.PreviewTemplateResponse',
      '4': {}
    },
    {
      '1': 'PublishTemplate',
      '2': '.bell.v1.PublishTemplateRequest',
      '3': '.bell.v1.Template',
      '4': {}
    },
    {
      '1': 'RollbackTemplate',
      '2': '.bell.v1.RollbackTemplateRequest',
      '3': '.bell.v1.Template',
      '4': {}
    },
    {
      '1': 'ListTemplateVersions',
      '2': '.bell.v1.ListTemplateVersionsRequest',
      '3': '.bell.v1.ListTemplateVersionsResponse',
      '4': {}
    },
    {
      '1': 'GetTemplateVersion',
      '2': '.bell.v1.GetTemplateVersionRequest',
      '3': '.bell.v1.TemplateVersion',
      '4': {}
    },
  ],
};

@$core.Deprecated('Use templateServiceDescriptor instead')
const $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
    TemplateServiceBase$messageJson = {
  '.bell.v1.CreateTemplateRequest': CreateTemplateRequest$json,
  '.bell.v1.TemplateContent': $0.TemplateContent$json,
  '.bell.v1.TemplateFallback': $0.TemplateFallback$json,
  '.bell.v1.SmsTemplate': $0.SmsTemplate$json,
  '.bell.v1.WechatTemplate': $0.WechatTemplate$json,
  '.bell.v1.WechatTemplate.ParamsEntry': $0.WechatTemplate_ParamsEntry$json,
  '.bell.v1.TemplateText': $0.TemplateText$json,
  '.bell.v1.Template': $0.Template$json,
  '.google.protobuf.Timestamp': $1.Timestamp$json,
  '.bell.v1.UpdateTemplateRequest': UpdateTemplateRequest$json,
  '.bell.v1.GetTemplateRequest': GetTemplateRequest$json,
  '.bell.v1.ListTemplatesRequest': ListTemplatesRequest$json,
  '.bell.v1.ListTemplatesResponse': ListTemplatesResponse$json,
  '.bell.v1.PreviewTemplateRequest': PreviewTemplateRequest$json,
  '.bell.v1.PreviewTemplateRequest.DataEntry': PreviewTemplateRequest_DataEntry$json,
  '.bell.v1.PreviewTemplateResponse': PreviewTemplateResponse$json,
  '.bell.v1.ChannelPreview': $0.ChannelPreview$json,
  '.bell.v1.ChannelPreview.ProviderParamsEntry': $0.ChannelPreview_ProviderParamsEntry$json,
  '.bell.v1.PublishTemplateRequest': PublishTemplateRequest$json,
  '.bell.v1.RollbackTemplateRequest': RollbackTemplateRequest$json,
  '.bell.v1.ListTemplateVersionsRequest': ListTemplateVersionsRequest$json,
  '.bell.v1.ListTemplateVersionsResponse': ListTemplateVersionsResponse$json,
  '.bell.v1.TemplateVersion': $0.TemplateVersion$json,
  '.bell.v1.GetTemplateVersionRequest': GetTemplateVersionRequest$json,
};

/// Descriptor for `TemplateService`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List templateServiceDescriptor = $convert
    .base64Decode('Cg9UZW1wbGF0ZVNlcnZpY2USYQoOQ3JlYXRlVGVtcGxhdGUSHi5iZWxsLnYxLkNyZWF0ZVRlbX'
        'BsYXRlUmVxdWVzdBoRLmJlbGwudjEuVGVtcGxhdGUiHJr/GgCC0+STAhIiDS92MS90ZW1wbGF0'
        'ZXM6ASoSaAoOVXBkYXRlVGVtcGxhdGUSHi5iZWxsLnYxLlVwZGF0ZVRlbXBsYXRlUmVxdWVzdB'
        'oRLmJlbGwudjEuVGVtcGxhdGUiI5r/GgCC0+STAhkaFC92MS90ZW1wbGF0ZXMve25hbWV9OgEq'
        'El8KC0dldFRlbXBsYXRlEhsuYmVsbC52MS5HZXRUZW1wbGF0ZVJlcXVlc3QaES5iZWxsLnYxLl'
        'RlbXBsYXRlIiCa/xoAgtPkkwIWEhQvdjEvdGVtcGxhdGVzL3tuYW1lfRJpCg1MaXN0VGVtcGxh'
        'dGVzEh0uYmVsbC52MS5MaXN0VGVtcGxhdGVzUmVxdWVzdBoeLmJlbGwudjEuTGlzdFRlbXBsYX'
        'Rlc1Jlc3BvbnNlIhma/xoAgtPkkwIPEg0vdjEvdGVtcGxhdGVzEoEBCg9QcmV2aWV3VGVtcGxh'
        'dGUSHy5iZWxsLnYxLlByZXZpZXdUZW1wbGF0ZVJlcXVlc3QaIC5iZWxsLnYxLlByZXZpZXdUZW'
        '1wbGF0ZVJlc3BvbnNlIiua/xoAgtPkkwIhIhwvdjEvdGVtcGxhdGVzL3tuYW1lfTpwcmV2aWV3'
        'OgEqEnIKD1B1Ymxpc2hUZW1wbGF0ZRIfLmJlbGwudjEuUHVibGlzaFRlbXBsYXRlUmVxdWVzdB'
        'oRLmJlbGwudjEuVGVtcGxhdGUiK5r/GgCC0+STAiEiHC92MS90ZW1wbGF0ZXMve25hbWV9OnB1'
        'Ymxpc2g6ASoSdQoQUm9sbGJhY2tUZW1wbGF0ZRIgLmJlbGwudjEuUm9sbGJhY2tUZW1wbGF0ZV'
        'JlcXVlc3QaES5iZWxsLnYxLlRlbXBsYXRlIiya/xoAgtPkkwIiIh0vdjEvdGVtcGxhdGVzL3tu'
        'YW1lfTpyb2xsYmFjazoBKhKOAQoUTGlzdFRlbXBsYXRlVmVyc2lvbnMSJC5iZWxsLnYxLkxpc3'
        'RUZW1wbGF0ZVZlcnNpb25zUmVxdWVzdBolLmJlbGwudjEuTGlzdFRlbXBsYXRlVmVyc2lvbnNS'
        'ZXNwb25zZSIpmv8aAILT5JMCHxIdL3YxL3RlbXBsYXRlcy97bmFtZX0vdmVyc2lvbnMShwEKEk'
        'dldFRlbXBsYXRlVmVyc2lvbhIiLmJlbGwudjEuR2V0VGVtcGxhdGVWZXJzaW9uUmVxdWVzdBoY'
        'LmJlbGwudjEuVGVtcGxhdGVWZXJzaW9uIjOa/xoAgtPkkwIpEicvdjEvdGVtcGxhdGVzL3tuYW'
        '1lfS92ZXJzaW9ucy97dmVyc2lvbn0=');
