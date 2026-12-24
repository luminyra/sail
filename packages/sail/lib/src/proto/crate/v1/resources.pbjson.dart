// This is a generated file - do not edit.
//
// Generated from crate/v1/resources.proto.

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

@$core.Deprecated('Use fileStatusDescriptor instead')
const FileStatus$json = {
  '1': 'FileStatus',
  '2': [
    {'1': 'FILE_STATUS_UNSPECIFIED', '2': 0},
    {'1': 'FILE_STATUS_PENDING', '2': 1},
    {'1': 'FILE_STATUS_READY', '2': 2},
  ],
};

/// Descriptor for `FileStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List fileStatusDescriptor = $convert
    .base64Decode('CgpGaWxlU3RhdHVzEhsKF0ZJTEVfU1RBVFVTX1VOU1BFQ0lGSUVEEAASFwoTRklMRV9TVEFUVV'
        'NfUEVORElORxABEhUKEUZJTEVfU1RBVFVTX1JFQURZEAI=');

@$core.Deprecated('Use fileDescriptor instead')
const File$json = {
  '1': 'File',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'uploader', '3': 2, '4': 1, '5': 9, '10': 'uploader'},
    {'1': 'purpose', '3': 3, '4': 1, '5': 9, '10': 'purpose'},
    {'1': 'name', '3': 4, '4': 1, '5': 9, '10': 'name'},
    {'1': 'content_type', '3': 5, '4': 1, '5': 9, '10': 'contentType'},
    {'1': 'size', '3': 6, '4': 1, '5': 3, '10': 'size'},
    {'1': 'sha256', '3': 7, '4': 1, '5': 9, '10': 'sha256'},
    {'1': 'status', '3': 8, '4': 1, '5': 14, '6': '.crate.v1.FileStatus', '10': 'status'},
    {
      '1': 'create_time',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'createTime'
    },
    {
      '1': 'complete_time',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'completeTime'
    },
    {
      '1': 'expire_time',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'expireTime'
    },
  ],
};

/// Descriptor for `File`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List fileDescriptor = $convert
    .base64Decode('CgRGaWxlEhAKA2tleRgBIAEoCVIDa2V5EhoKCHVwbG9hZGVyGAIgASgJUgh1cGxvYWRlchIYCg'
        'dwdXJwb3NlGAMgASgJUgdwdXJwb3NlEhIKBG5hbWUYBCABKAlSBG5hbWUSIQoMY29udGVudF90'
        'eXBlGAUgASgJUgtjb250ZW50VHlwZRISCgRzaXplGAYgASgDUgRzaXplEhYKBnNoYTI1NhgHIA'
        'EoCVIGc2hhMjU2EiwKBnN0YXR1cxgIIAEoDjIULmNyYXRlLnYxLkZpbGVTdGF0dXNSBnN0YXR1'
        'cxI7CgtjcmVhdGVfdGltZRgJIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSCmNyZW'
        'F0ZVRpbWUSPwoNY29tcGxldGVfdGltZRgKIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3Rh'
        'bXBSDGNvbXBsZXRlVGltZRI7CgtleHBpcmVfdGltZRgLIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi'
        '5UaW1lc3RhbXBSCmV4cGlyZVRpbWU=');

@$core.Deprecated('Use partAddressDescriptor instead')
const PartAddress$json = {
  '1': 'PartAddress',
  '2': [
    {'1': 'number', '3': 1, '4': 1, '5': 5, '10': 'number'},
    {'1': 'offset', '3': 2, '4': 1, '5': 3, '10': 'offset'},
    {'1': 'size', '3': 3, '4': 1, '5': 3, '10': 'size'},
    {'1': 'method', '3': 4, '4': 1, '5': 9, '10': 'method'},
    {'1': 'url', '3': 5, '4': 1, '5': 9, '10': 'url'},
    {
      '1': 'headers',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.crate.v1.PartAddress.HeadersEntry',
      '10': 'headers'
    },
    {
      '1': 'expire_time',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'expireTime'
    },
  ],
  '3': [PartAddress_HeadersEntry$json],
};

@$core.Deprecated('Use partAddressDescriptor instead')
const PartAddress_HeadersEntry$json = {
  '1': 'HeadersEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `PartAddress`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List partAddressDescriptor = $convert
    .base64Decode('CgtQYXJ0QWRkcmVzcxIWCgZudW1iZXIYASABKAVSBm51bWJlchIWCgZvZmZzZXQYAiABKANSBm'
        '9mZnNldBISCgRzaXplGAMgASgDUgRzaXplEhYKBm1ldGhvZBgEIAEoCVIGbWV0aG9kEhAKA3Vy'
        'bBgFIAEoCVIDdXJsEjwKB2hlYWRlcnMYBiADKAsyIi5jcmF0ZS52MS5QYXJ0QWRkcmVzcy5IZW'
        'FkZXJzRW50cnlSB2hlYWRlcnMSOwoLZXhwaXJlX3RpbWUYByABKAsyGi5nb29nbGUucHJvdG9i'
        'dWYuVGltZXN0YW1wUgpleHBpcmVUaW1lGjoKDEhlYWRlcnNFbnRyeRIQCgNrZXkYASABKAlSA2'
        'tleRIUCgV2YWx1ZRgCIAEoCVIFdmFsdWU6AjgB');

@$core.Deprecated('Use downloadDescriptor instead')
const Download$json = {
  '1': 'Download',
  '2': [
    {'1': 'file', '3': 1, '4': 1, '5': 11, '6': '.crate.v1.File', '10': 'file'},
    {'1': 'url', '3': 2, '4': 1, '5': 9, '10': 'url'},
    {
      '1': 'expire_time',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'expireTime'
    },
    {
      '1': 'variant_urls',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.crate.v1.Download.VariantUrlsEntry',
      '10': 'variantUrls'
    },
  ],
  '3': [Download_VariantUrlsEntry$json],
};

@$core.Deprecated('Use downloadDescriptor instead')
const Download_VariantUrlsEntry$json = {
  '1': 'VariantUrlsEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `Download`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List downloadDescriptor = $convert
    .base64Decode('CghEb3dubG9hZBIiCgRmaWxlGAEgASgLMg4uY3JhdGUudjEuRmlsZVIEZmlsZRIQCgN1cmwYAi'
        'ABKAlSA3VybBI7CgtleHBpcmVfdGltZRgDIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3Rh'
        'bXBSCmV4cGlyZVRpbWUSRgoMdmFyaWFudF91cmxzGAQgAygLMiMuY3JhdGUudjEuRG93bmxvYW'
        'QuVmFyaWFudFVybHNFbnRyeVILdmFyaWFudFVybHMaPgoQVmFyaWFudFVybHNFbnRyeRIQCgNr'
        'ZXkYASABKAlSA2tleRIUCgV2YWx1ZRgCIAEoCVIFdmFsdWU6AjgB');
