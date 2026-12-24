// This is a generated file - do not edit.
//
// Generated from crate/v1/crate.proto.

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

@$core.Deprecated('Use createUploadRequestDescriptor instead')
const CreateUploadRequest$json = {
  '1': 'CreateUploadRequest',
  '2': [
    {'1': 'purpose', '3': 1, '4': 1, '5': 9, '10': 'purpose'},
    {'1': 'content_type', '3': 2, '4': 1, '5': 9, '10': 'contentType'},
    {'1': 'size', '3': 3, '4': 1, '5': 3, '10': 'size'},
    {'1': 'sha256', '3': 4, '4': 1, '5': 9, '10': 'sha256'},
    {'1': 'name', '3': 5, '4': 1, '5': 9, '10': 'name'},
  ],
};

/// Descriptor for `CreateUploadRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createUploadRequestDescriptor = $convert
    .base64Decode('ChNDcmVhdGVVcGxvYWRSZXF1ZXN0EhgKB3B1cnBvc2UYASABKAlSB3B1cnBvc2USIQoMY29udG'
        'VudF90eXBlGAIgASgJUgtjb250ZW50VHlwZRISCgRzaXplGAMgASgDUgRzaXplEhYKBnNoYTI1'
        'NhgEIAEoCVIGc2hhMjU2EhIKBG5hbWUYBSABKAlSBG5hbWU=');

@$core.Deprecated('Use backendServiceCreateUploadRequestDescriptor instead')
const BackendServiceCreateUploadRequest$json = {
  '1': 'BackendServiceCreateUploadRequest',
  '2': [
    {'1': 'uploader', '3': 1, '4': 1, '5': 9, '10': 'uploader'},
    {'1': 'purpose', '3': 2, '4': 1, '5': 9, '10': 'purpose'},
    {'1': 'content_type', '3': 3, '4': 1, '5': 9, '10': 'contentType'},
    {'1': 'size', '3': 4, '4': 1, '5': 3, '10': 'size'},
    {'1': 'sha256', '3': 5, '4': 1, '5': 9, '10': 'sha256'},
    {'1': 'name', '3': 6, '4': 1, '5': 9, '10': 'name'},
  ],
};

/// Descriptor for `BackendServiceCreateUploadRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List backendServiceCreateUploadRequestDescriptor = $convert
    .base64Decode('CiFCYWNrZW5kU2VydmljZUNyZWF0ZVVwbG9hZFJlcXVlc3QSGgoIdXBsb2FkZXIYASABKAlSCH'
        'VwbG9hZGVyEhgKB3B1cnBvc2UYAiABKAlSB3B1cnBvc2USIQoMY29udGVudF90eXBlGAMgASgJ'
        'Ugtjb250ZW50VHlwZRISCgRzaXplGAQgASgDUgRzaXplEhYKBnNoYTI1NhgFIAEoCVIGc2hhMj'
        'U2EhIKBG5hbWUYBiABKAlSBG5hbWU=');

@$core.Deprecated('Use createUploadResponseDescriptor instead')
const CreateUploadResponse$json = {
  '1': 'CreateUploadResponse',
  '2': [
    {'1': 'file', '3': 1, '4': 1, '5': 11, '6': '.crate.v1.File', '10': 'file'},
    {'1': 'part_count', '3': 2, '4': 1, '5': 5, '10': 'partCount'},
    {'1': 'part_size', '3': 3, '4': 1, '5': 3, '10': 'partSize'},
    {'1': 'parts', '3': 4, '4': 3, '5': 11, '6': '.crate.v1.PartAddress', '10': 'parts'},
  ],
};

/// Descriptor for `CreateUploadResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createUploadResponseDescriptor = $convert
    .base64Decode('ChRDcmVhdGVVcGxvYWRSZXNwb25zZRIiCgRmaWxlGAEgASgLMg4uY3JhdGUudjEuRmlsZVIEZm'
        'lsZRIdCgpwYXJ0X2NvdW50GAIgASgFUglwYXJ0Q291bnQSGwoJcGFydF9zaXplGAMgASgDUghw'
        'YXJ0U2l6ZRIrCgVwYXJ0cxgEIAMoCzIVLmNyYXRlLnYxLlBhcnRBZGRyZXNzUgVwYXJ0cw==');

@$core.Deprecated('Use getPartAddressesRequestDescriptor instead')
const GetPartAddressesRequest$json = {
  '1': 'GetPartAddressesRequest',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'numbers', '3': 2, '4': 3, '5': 5, '10': 'numbers'},
  ],
};

/// Descriptor for `GetPartAddressesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getPartAddressesRequestDescriptor = $convert
    .base64Decode('ChdHZXRQYXJ0QWRkcmVzc2VzUmVxdWVzdBIQCgNrZXkYASABKAlSA2tleRIYCgdudW1iZXJzGA'
        'IgAygFUgdudW1iZXJz');

@$core.Deprecated('Use getPartAddressesResponseDescriptor instead')
const GetPartAddressesResponse$json = {
  '1': 'GetPartAddressesResponse',
  '2': [
    {'1': 'parts', '3': 1, '4': 3, '5': 11, '6': '.crate.v1.PartAddress', '10': 'parts'},
  ],
};

/// Descriptor for `GetPartAddressesResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getPartAddressesResponseDescriptor = $convert
    .base64Decode('ChhHZXRQYXJ0QWRkcmVzc2VzUmVzcG9uc2USKwoFcGFydHMYASADKAsyFS5jcmF0ZS52MS5QYX'
        'J0QWRkcmVzc1IFcGFydHM=');

@$core.Deprecated('Use completeUploadRequestDescriptor instead')
const CompleteUploadRequest$json = {
  '1': 'CompleteUploadRequest',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
  ],
};

/// Descriptor for `CompleteUploadRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List completeUploadRequestDescriptor =
    $convert.base64Decode('ChVDb21wbGV0ZVVwbG9hZFJlcXVlc3QSEAoDa2V5GAEgASgJUgNrZXk=');

@$core.Deprecated('Use getDownloadURLsRequestDescriptor instead')
const GetDownloadURLsRequest$json = {
  '1': 'GetDownloadURLsRequest',
  '2': [
    {'1': 'keys', '3': 1, '4': 3, '5': 9, '10': 'keys'},
    {'1': 'variants', '3': 2, '4': 3, '5': 9, '10': 'variants'},
  ],
};

/// Descriptor for `GetDownloadURLsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getDownloadURLsRequestDescriptor = $convert
    .base64Decode('ChZHZXREb3dubG9hZFVSTHNSZXF1ZXN0EhIKBGtleXMYASADKAlSBGtleXMSGgoIdmFyaWFudH'
        'MYAiADKAlSCHZhcmlhbnRz');

@$core.Deprecated('Use getDownloadURLsResponseDescriptor instead')
const GetDownloadURLsResponse$json = {
  '1': 'GetDownloadURLsResponse',
  '2': [
    {'1': 'downloads', '3': 1, '4': 3, '5': 11, '6': '.crate.v1.Download', '10': 'downloads'},
  ],
};

/// Descriptor for `GetDownloadURLsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getDownloadURLsResponseDescriptor = $convert
    .base64Decode('ChdHZXREb3dubG9hZFVSTHNSZXNwb25zZRIwCglkb3dubG9hZHMYASADKAsyEi5jcmF0ZS52MS'
        '5Eb3dubG9hZFIJZG93bmxvYWRz');

@$core.Deprecated('Use listFilesRequestDescriptor instead')
const ListFilesRequest$json = {
  '1': 'ListFilesRequest',
  '2': [
    {'1': 'purpose', '3': 1, '4': 1, '5': 9, '10': 'purpose'},
    {'1': 'page_size', '3': 2, '4': 1, '5': 5, '10': 'pageSize'},
    {'1': 'page_token', '3': 3, '4': 1, '5': 9, '10': 'pageToken'},
  ],
};

/// Descriptor for `ListFilesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listFilesRequestDescriptor = $convert
    .base64Decode('ChBMaXN0RmlsZXNSZXF1ZXN0EhgKB3B1cnBvc2UYASABKAlSB3B1cnBvc2USGwoJcGFnZV9zaX'
        'plGAIgASgFUghwYWdlU2l6ZRIdCgpwYWdlX3Rva2VuGAMgASgJUglwYWdlVG9rZW4=');

@$core.Deprecated('Use backendServiceListFilesRequestDescriptor instead')
const BackendServiceListFilesRequest$json = {
  '1': 'BackendServiceListFilesRequest',
  '2': [
    {'1': 'uploader', '3': 1, '4': 1, '5': 9, '10': 'uploader'},
    {'1': 'purpose', '3': 2, '4': 1, '5': 9, '10': 'purpose'},
    {'1': 'page_size', '3': 3, '4': 1, '5': 5, '10': 'pageSize'},
    {'1': 'page_token', '3': 4, '4': 1, '5': 9, '10': 'pageToken'},
  ],
};

/// Descriptor for `BackendServiceListFilesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List backendServiceListFilesRequestDescriptor = $convert
    .base64Decode('Ch5CYWNrZW5kU2VydmljZUxpc3RGaWxlc1JlcXVlc3QSGgoIdXBsb2FkZXIYASABKAlSCHVwbG'
        '9hZGVyEhgKB3B1cnBvc2UYAiABKAlSB3B1cnBvc2USGwoJcGFnZV9zaXplGAMgASgFUghwYWdl'
        'U2l6ZRIdCgpwYWdlX3Rva2VuGAQgASgJUglwYWdlVG9rZW4=');

@$core.Deprecated('Use listFilesResponseDescriptor instead')
const ListFilesResponse$json = {
  '1': 'ListFilesResponse',
  '2': [
    {'1': 'files', '3': 1, '4': 3, '5': 11, '6': '.crate.v1.File', '10': 'files'},
    {'1': 'next_page_token', '3': 2, '4': 1, '5': 9, '10': 'nextPageToken'},
  ],
};

/// Descriptor for `ListFilesResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listFilesResponseDescriptor = $convert
    .base64Decode('ChFMaXN0RmlsZXNSZXNwb25zZRIkCgVmaWxlcxgBIAMoCzIOLmNyYXRlLnYxLkZpbGVSBWZpbG'
        'VzEiYKD25leHRfcGFnZV90b2tlbhgCIAEoCVINbmV4dFBhZ2VUb2tlbg==');

@$core.Deprecated('Use getFileRequestDescriptor instead')
const GetFileRequest$json = {
  '1': 'GetFileRequest',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
  ],
};

/// Descriptor for `GetFileRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getFileRequestDescriptor =
    $convert.base64Decode('Cg5HZXRGaWxlUmVxdWVzdBIQCgNrZXkYASABKAlSA2tleQ==');

@$core.Deprecated('Use deleteFileRequestDescriptor instead')
const DeleteFileRequest$json = {
  '1': 'DeleteFileRequest',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
  ],
};

/// Descriptor for `DeleteFileRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteFileRequestDescriptor =
    $convert.base64Decode('ChFEZWxldGVGaWxlUmVxdWVzdBIQCgNrZXkYASABKAlSA2tleQ==');

@$core.Deprecated('Use deleteFileResponseDescriptor instead')
const DeleteFileResponse$json = {
  '1': 'DeleteFileResponse',
};

/// Descriptor for `DeleteFileResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteFileResponseDescriptor =
    $convert.base64Decode('ChJEZWxldGVGaWxlUmVzcG9uc2U=');

@$core.Deprecated('Use getUsageRequestDescriptor instead')
const GetUsageRequest$json = {
  '1': 'GetUsageRequest',
  '2': [
    {'1': 'uploader', '3': 1, '4': 1, '5': 9, '10': 'uploader'},
  ],
};

/// Descriptor for `GetUsageRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getUsageRequestDescriptor =
    $convert.base64Decode('Cg9HZXRVc2FnZVJlcXVlc3QSGgoIdXBsb2FkZXIYASABKAlSCHVwbG9hZGVy');

@$core.Deprecated('Use usageDescriptor instead')
const Usage$json = {
  '1': 'Usage',
  '2': [
    {'1': 'files', '3': 1, '4': 1, '5': 3, '10': 'files'},
    {'1': 'bytes', '3': 2, '4': 1, '5': 3, '10': 'bytes'},
  ],
};

/// Descriptor for `Usage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List usageDescriptor =
    $convert.base64Decode('CgVVc2FnZRIUCgVmaWxlcxgBIAEoA1IFZmlsZXMSFAoFYnl0ZXMYAiABKANSBWJ5dGVz');

const $core.Map<$core.String, $core.dynamic> FileServiceBase$json = {
  '1': 'FileService',
  '2': [
    {
      '1': 'CreateUpload',
      '2': '.crate.v1.CreateUploadRequest',
      '3': '.crate.v1.CreateUploadResponse',
      '4': {}
    },
    {
      '1': 'GetPartAddresses',
      '2': '.crate.v1.GetPartAddressesRequest',
      '3': '.crate.v1.GetPartAddressesResponse',
      '4': {}
    },
    {'1': 'CompleteUpload', '2': '.crate.v1.CompleteUploadRequest', '3': '.crate.v1.File', '4': {}},
    {
      '1': 'GetDownloadURLs',
      '2': '.crate.v1.GetDownloadURLsRequest',
      '3': '.crate.v1.GetDownloadURLsResponse',
      '4': {}
    },
    {
      '1': 'ListFiles',
      '2': '.crate.v1.ListFilesRequest',
      '3': '.crate.v1.ListFilesResponse',
      '4': {}
    },
    {
      '1': 'DeleteFile',
      '2': '.crate.v1.DeleteFileRequest',
      '3': '.crate.v1.DeleteFileResponse',
      '4': {}
    },
  ],
};

@$core.Deprecated('Use fileServiceDescriptor instead')
const $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>> FileServiceBase$messageJson =
    {
  '.crate.v1.CreateUploadRequest': CreateUploadRequest$json,
  '.crate.v1.CreateUploadResponse': CreateUploadResponse$json,
  '.crate.v1.File': $0.File$json,
  '.google.protobuf.Timestamp': $1.Timestamp$json,
  '.crate.v1.PartAddress': $0.PartAddress$json,
  '.crate.v1.PartAddress.HeadersEntry': $0.PartAddress_HeadersEntry$json,
  '.crate.v1.GetPartAddressesRequest': GetPartAddressesRequest$json,
  '.crate.v1.GetPartAddressesResponse': GetPartAddressesResponse$json,
  '.crate.v1.CompleteUploadRequest': CompleteUploadRequest$json,
  '.crate.v1.GetDownloadURLsRequest': GetDownloadURLsRequest$json,
  '.crate.v1.GetDownloadURLsResponse': GetDownloadURLsResponse$json,
  '.crate.v1.Download': $0.Download$json,
  '.crate.v1.Download.VariantUrlsEntry': $0.Download_VariantUrlsEntry$json,
  '.crate.v1.ListFilesRequest': ListFilesRequest$json,
  '.crate.v1.ListFilesResponse': ListFilesResponse$json,
  '.crate.v1.DeleteFileRequest': DeleteFileRequest$json,
  '.crate.v1.DeleteFileResponse': DeleteFileResponse$json,
};

/// Descriptor for `FileService`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List fileServiceDescriptor = $convert
    .base64Decode('CgtGaWxlU2VydmljZRJvCgxDcmVhdGVVcGxvYWQSHS5jcmF0ZS52MS5DcmVhdGVVcGxvYWRSZX'
        'F1ZXN0Gh4uY3JhdGUudjEuQ3JlYXRlVXBsb2FkUmVzcG9uc2UiIJr/GgCC0+STAhYiES92MS9m'
        'aWxlcy91cGxvYWRzOgEqEosBChBHZXRQYXJ0QWRkcmVzc2VzEiEuY3JhdGUudjEuR2V0UGFydE'
        'FkZHJlc3Nlc1JlcXVlc3QaIi5jcmF0ZS52MS5HZXRQYXJ0QWRkcmVzc2VzUmVzcG9uc2UiMJr/'
        'GgCC0+STAiYiIS92MS9maWxlcy97a2V5PSovKn06cGFydEFkZHJlc3NlczoBKhJuCg5Db21wbG'
        'V0ZVVwbG9hZBIfLmNyYXRlLnYxLkNvbXBsZXRlVXBsb2FkUmVxdWVzdBoOLmNyYXRlLnYxLkZp'
        'bGUiK5r/GgCC0+STAiEiHC92MS9maWxlcy97a2V5PSovKn06Y29tcGxldGU6ASoSegoPR2V0RG'
        '93bmxvYWRVUkxzEiAuY3JhdGUudjEuR2V0RG93bmxvYWRVUkxzUmVxdWVzdBohLmNyYXRlLnYx'
        'LkdldERvd25sb2FkVVJMc1Jlc3BvbnNlIiKa/xoAgtPkkwIYIhMvdjEvZmlsZXMvZG93bmxvYW'
        'RzOgEqElsKCUxpc3RGaWxlcxIaLmNyYXRlLnYxLkxpc3RGaWxlc1JlcXVlc3QaGy5jcmF0ZS52'
        'MS5MaXN0RmlsZXNSZXNwb25zZSIVmv8aAILT5JMCCxIJL3YxL2ZpbGVzEmgKCkRlbGV0ZUZpbG'
        'USGy5jcmF0ZS52MS5EZWxldGVGaWxlUmVxdWVzdBocLmNyYXRlLnYxLkRlbGV0ZUZpbGVSZXNw'
        'b25zZSIfmv8aAILT5JMCFSoTL3YxL2ZpbGVzL3trZXk9Ki8qfQ==');

const $core.Map<$core.String, $core.dynamic> BackendServiceBase$json = {
  '1': 'BackendService',
  '2': [
    {
      '1': 'CreateUpload',
      '2': '.crate.v1.BackendServiceCreateUploadRequest',
      '3': '.crate.v1.CreateUploadResponse',
      '4': {}
    },
    {
      '1': 'GetPartAddresses',
      '2': '.crate.v1.GetPartAddressesRequest',
      '3': '.crate.v1.GetPartAddressesResponse',
      '4': {}
    },
    {'1': 'CompleteUpload', '2': '.crate.v1.CompleteUploadRequest', '3': '.crate.v1.File', '4': {}},
    {'1': 'GetFile', '2': '.crate.v1.GetFileRequest', '3': '.crate.v1.File', '4': {}},
    {
      '1': 'ListFiles',
      '2': '.crate.v1.BackendServiceListFilesRequest',
      '3': '.crate.v1.ListFilesResponse',
      '4': {}
    },
    {
      '1': 'GetDownloadURLs',
      '2': '.crate.v1.GetDownloadURLsRequest',
      '3': '.crate.v1.GetDownloadURLsResponse',
      '4': {}
    },
    {
      '1': 'DeleteFile',
      '2': '.crate.v1.DeleteFileRequest',
      '3': '.crate.v1.DeleteFileResponse',
      '4': {}
    },
    {'1': 'GetUsage', '2': '.crate.v1.GetUsageRequest', '3': '.crate.v1.Usage', '4': {}},
  ],
};

@$core.Deprecated('Use backendServiceDescriptor instead')
const $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
    BackendServiceBase$messageJson = {
  '.crate.v1.BackendServiceCreateUploadRequest': BackendServiceCreateUploadRequest$json,
  '.crate.v1.CreateUploadResponse': CreateUploadResponse$json,
  '.crate.v1.File': $0.File$json,
  '.google.protobuf.Timestamp': $1.Timestamp$json,
  '.crate.v1.PartAddress': $0.PartAddress$json,
  '.crate.v1.PartAddress.HeadersEntry': $0.PartAddress_HeadersEntry$json,
  '.crate.v1.GetPartAddressesRequest': GetPartAddressesRequest$json,
  '.crate.v1.GetPartAddressesResponse': GetPartAddressesResponse$json,
  '.crate.v1.CompleteUploadRequest': CompleteUploadRequest$json,
  '.crate.v1.GetFileRequest': GetFileRequest$json,
  '.crate.v1.BackendServiceListFilesRequest': BackendServiceListFilesRequest$json,
  '.crate.v1.ListFilesResponse': ListFilesResponse$json,
  '.crate.v1.GetDownloadURLsRequest': GetDownloadURLsRequest$json,
  '.crate.v1.GetDownloadURLsResponse': GetDownloadURLsResponse$json,
  '.crate.v1.Download': $0.Download$json,
  '.crate.v1.Download.VariantUrlsEntry': $0.Download_VariantUrlsEntry$json,
  '.crate.v1.DeleteFileRequest': DeleteFileRequest$json,
  '.crate.v1.DeleteFileResponse': DeleteFileResponse$json,
  '.crate.v1.GetUsageRequest': GetUsageRequest$json,
  '.crate.v1.Usage': Usage$json,
};

/// Descriptor for `BackendService`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List backendServiceDescriptor = $convert
    .base64Decode('Cg5CYWNrZW5kU2VydmljZRKFAQoMQ3JlYXRlVXBsb2FkEisuY3JhdGUudjEuQmFja2VuZFNlcn'
        'ZpY2VDcmVhdGVVcGxvYWRSZXF1ZXN0Gh4uY3JhdGUudjEuQ3JlYXRlVXBsb2FkUmVzcG9uc2Ui'
        'KJr/GgCC0+STAh4iGS92MS9iYWNrZW5kL2ZpbGVzL3VwbG9hZHM6ASoSkwEKEEdldFBhcnRBZG'
        'RyZXNzZXMSIS5jcmF0ZS52MS5HZXRQYXJ0QWRkcmVzc2VzUmVxdWVzdBoiLmNyYXRlLnYxLkdl'
        'dFBhcnRBZGRyZXNzZXNSZXNwb25zZSI4mv8aAILT5JMCLiIpL3YxL2JhY2tlbmQvZmlsZXMve2'
        'tleT0qLyp9OnBhcnRBZGRyZXNzZXM6ASoSdgoOQ29tcGxldGVVcGxvYWQSHy5jcmF0ZS52MS5D'
        'b21wbGV0ZVVwbG9hZFJlcXVlc3QaDi5jcmF0ZS52MS5GaWxlIjOa/xoAgtPkkwIpIiQvdjEvYm'
        'Fja2VuZC9maWxlcy97a2V5PSovKn06Y29tcGxldGU6ASoSXAoHR2V0RmlsZRIYLmNyYXRlLnYx'
        'LkdldEZpbGVSZXF1ZXN0Gg4uY3JhdGUudjEuRmlsZSInmv8aAILT5JMCHRIbL3YxL2JhY2tlbm'
        'QvZmlsZXMve2tleT0qLyp9EnEKCUxpc3RGaWxlcxIoLmNyYXRlLnYxLkJhY2tlbmRTZXJ2aWNl'
        'TGlzdEZpbGVzUmVxdWVzdBobLmNyYXRlLnYxLkxpc3RGaWxlc1Jlc3BvbnNlIh2a/xoAgtPkkw'
        'ITEhEvdjEvYmFja2VuZC9maWxlcxKCAQoPR2V0RG93bmxvYWRVUkxzEiAuY3JhdGUudjEuR2V0'
        'RG93bmxvYWRVUkxzUmVxdWVzdBohLmNyYXRlLnYxLkdldERvd25sb2FkVVJMc1Jlc3BvbnNlIi'
        'qa/xoAgtPkkwIgIhsvdjEvYmFja2VuZC9maWxlcy9kb3dubG9hZHM6ASoScAoKRGVsZXRlRmls'
        'ZRIbLmNyYXRlLnYxLkRlbGV0ZUZpbGVSZXF1ZXN0GhwuY3JhdGUudjEuRGVsZXRlRmlsZVJlc3'
        'BvbnNlIiea/xoAgtPkkwIdKhsvdjEvYmFja2VuZC9maWxlcy97a2V5PSovKn0SVQoIR2V0VXNh'
        'Z2USGS5jcmF0ZS52MS5HZXRVc2FnZVJlcXVlc3QaDy5jcmF0ZS52MS5Vc2FnZSIdmv8aAILT5J'
        'MCExIRL3YxL2JhY2tlbmQvdXNhZ2U=');
