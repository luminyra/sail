// This is a generated file - do not edit.
//
// Generated from murmur/v1/feed.proto.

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

@$core.Deprecated('Use createPostRequestDescriptor instead')
const CreatePostRequest$json = {
  '1': 'CreatePostRequest',
  '2': [
    {'1': 'request_id', '3': 1, '4': 1, '5': 9, '10': 'requestId'},
    {'1': 'content', '3': 2, '4': 1, '5': 11, '6': '.murmur.v1.PostContent', '10': 'content'},
  ],
};

/// Descriptor for `CreatePostRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createPostRequestDescriptor = $convert
    .base64Decode('ChFDcmVhdGVQb3N0UmVxdWVzdBIdCgpyZXF1ZXN0X2lkGAEgASgJUglyZXF1ZXN0SWQSMAoHY2'
        '9udGVudBgCIAEoCzIWLm11cm11ci52MS5Qb3N0Q29udGVudFIHY29udGVudA==');

@$core.Deprecated('Use createPostResponseDescriptor instead')
const CreatePostResponse$json = {
  '1': 'CreatePostResponse',
  '2': [
    {'1': 'post', '3': 1, '4': 1, '5': 11, '6': '.murmur.v1.Post', '10': 'post'},
    {'1': 'duplicate', '3': 2, '4': 1, '5': 8, '10': 'duplicate'},
  ],
};

/// Descriptor for `CreatePostResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createPostResponseDescriptor = $convert
    .base64Decode('ChJDcmVhdGVQb3N0UmVzcG9uc2USIwoEcG9zdBgBIAEoCzIPLm11cm11ci52MS5Qb3N0UgRwb3'
        'N0EhwKCWR1cGxpY2F0ZRgCIAEoCFIJZHVwbGljYXRl');

@$core.Deprecated('Use getPostRequestDescriptor instead')
const GetPostRequest$json = {
  '1': 'GetPostRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
  ],
};

/// Descriptor for `GetPostRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getPostRequestDescriptor =
    $convert.base64Decode('Cg5HZXRQb3N0UmVxdWVzdBIOCgJpZBgBIAEoCVICaWQ=');

@$core.Deprecated('Use listPostsRequestDescriptor instead')
const ListPostsRequest$json = {
  '1': 'ListPostsRequest',
  '2': [
    {'1': 'page_size', '3': 1, '4': 1, '5': 5, '10': 'pageSize'},
    {'1': 'page_token', '3': 2, '4': 1, '5': 9, '10': 'pageToken'},
    {'1': 'following', '3': 3, '4': 1, '5': 8, '10': 'following'},
    {'1': 'author', '3': 4, '4': 1, '5': 9, '10': 'author'},
    {'1': 'audience', '3': 5, '4': 1, '5': 9, '10': 'audience'},
    {'1': 'reaction', '3': 6, '4': 1, '5': 9, '10': 'reaction'},
    {'1': 'tags', '3': 7, '4': 3, '5': 9, '10': 'tags'},
  ],
};

/// Descriptor for `ListPostsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listPostsRequestDescriptor = $convert
    .base64Decode('ChBMaXN0UG9zdHNSZXF1ZXN0EhsKCXBhZ2Vfc2l6ZRgBIAEoBVIIcGFnZVNpemUSHQoKcGFnZV'
        '90b2tlbhgCIAEoCVIJcGFnZVRva2VuEhwKCWZvbGxvd2luZxgDIAEoCFIJZm9sbG93aW5nEhYK'
        'BmF1dGhvchgEIAEoCVIGYXV0aG9yEhoKCGF1ZGllbmNlGAUgASgJUghhdWRpZW5jZRIaCghyZW'
        'FjdGlvbhgGIAEoCVIIcmVhY3Rpb24SEgoEdGFncxgHIAMoCVIEdGFncw==');

@$core.Deprecated('Use listPostsResponseDescriptor instead')
const ListPostsResponse$json = {
  '1': 'ListPostsResponse',
  '2': [
    {'1': 'posts', '3': 1, '4': 3, '5': 11, '6': '.murmur.v1.Post', '10': 'posts'},
    {'1': 'next_page_token', '3': 2, '4': 1, '5': 9, '10': 'nextPageToken'},
  ],
};

/// Descriptor for `ListPostsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listPostsResponseDescriptor = $convert
    .base64Decode('ChFMaXN0UG9zdHNSZXNwb25zZRIlCgVwb3N0cxgBIAMoCzIPLm11cm11ci52MS5Qb3N0UgVwb3'
        'N0cxImCg9uZXh0X3BhZ2VfdG9rZW4YAiABKAlSDW5leHRQYWdlVG9rZW4=');

@$core.Deprecated('Use deletePostRequestDescriptor instead')
const DeletePostRequest$json = {
  '1': 'DeletePostRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
  ],
};

/// Descriptor for `DeletePostRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deletePostRequestDescriptor =
    $convert.base64Decode('ChFEZWxldGVQb3N0UmVxdWVzdBIOCgJpZBgBIAEoCVICaWQ=');

@$core.Deprecated('Use deletePostResponseDescriptor instead')
const DeletePostResponse$json = {
  '1': 'DeletePostResponse',
};

/// Descriptor for `DeletePostResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deletePostResponseDescriptor =
    $convert.base64Decode('ChJEZWxldGVQb3N0UmVzcG9uc2U=');

@$core.Deprecated('Use addReactionRequestDescriptor instead')
const AddReactionRequest$json = {
  '1': 'AddReactionRequest',
  '2': [
    {'1': 'post_id', '3': 1, '4': 1, '5': 9, '10': 'postId'},
    {'1': 'reaction', '3': 2, '4': 1, '5': 9, '10': 'reaction'},
  ],
};

/// Descriptor for `AddReactionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List addReactionRequestDescriptor = $convert
    .base64Decode('ChJBZGRSZWFjdGlvblJlcXVlc3QSFwoHcG9zdF9pZBgBIAEoCVIGcG9zdElkEhoKCHJlYWN0aW'
        '9uGAIgASgJUghyZWFjdGlvbg==');

@$core.Deprecated('Use removeReactionRequestDescriptor instead')
const RemoveReactionRequest$json = {
  '1': 'RemoveReactionRequest',
  '2': [
    {'1': 'post_id', '3': 1, '4': 1, '5': 9, '10': 'postId'},
    {'1': 'reaction', '3': 2, '4': 1, '5': 9, '10': 'reaction'},
  ],
};

/// Descriptor for `RemoveReactionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List removeReactionRequestDescriptor = $convert
    .base64Decode('ChVSZW1vdmVSZWFjdGlvblJlcXVlc3QSFwoHcG9zdF9pZBgBIAEoCVIGcG9zdElkEhoKCHJlYW'
        'N0aW9uGAIgASgJUghyZWFjdGlvbg==');

@$core.Deprecated('Use listReactionsRequestDescriptor instead')
const ListReactionsRequest$json = {
  '1': 'ListReactionsRequest',
  '2': [
    {'1': 'post_id', '3': 1, '4': 1, '5': 9, '10': 'postId'},
    {'1': 'reaction', '3': 2, '4': 1, '5': 9, '10': 'reaction'},
    {'1': 'page_size', '3': 3, '4': 1, '5': 5, '10': 'pageSize'},
    {'1': 'page_token', '3': 4, '4': 1, '5': 9, '10': 'pageToken'},
  ],
};

/// Descriptor for `ListReactionsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listReactionsRequestDescriptor = $convert
    .base64Decode('ChRMaXN0UmVhY3Rpb25zUmVxdWVzdBIXCgdwb3N0X2lkGAEgASgJUgZwb3N0SWQSGgoIcmVhY3'
        'Rpb24YAiABKAlSCHJlYWN0aW9uEhsKCXBhZ2Vfc2l6ZRgDIAEoBVIIcGFnZVNpemUSHQoKcGFn'
        'ZV90b2tlbhgEIAEoCVIJcGFnZVRva2Vu');

@$core.Deprecated('Use listReactionsResponseDescriptor instead')
const ListReactionsResponse$json = {
  '1': 'ListReactionsResponse',
  '2': [
    {'1': 'user_ids', '3': 1, '4': 3, '5': 9, '10': 'userIds'},
    {'1': 'next_page_token', '3': 2, '4': 1, '5': 9, '10': 'nextPageToken'},
  ],
};

/// Descriptor for `ListReactionsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listReactionsResponseDescriptor = $convert
    .base64Decode('ChVMaXN0UmVhY3Rpb25zUmVzcG9uc2USGQoIdXNlcl9pZHMYASADKAlSB3VzZXJJZHMSJgoPbm'
        'V4dF9wYWdlX3Rva2VuGAIgASgJUg1uZXh0UGFnZVRva2Vu');

@$core.Deprecated('Use addCommentRequestDescriptor instead')
const AddCommentRequest$json = {
  '1': 'AddCommentRequest',
  '2': [
    {'1': 'post_id', '3': 1, '4': 1, '5': 9, '10': 'postId'},
    {'1': 'request_id', '3': 2, '4': 1, '5': 9, '10': 'requestId'},
    {'1': 'text', '3': 3, '4': 1, '5': 9, '10': 'text'},
    {'1': 'reply_to', '3': 4, '4': 1, '5': 9, '10': 'replyTo'},
  ],
};

/// Descriptor for `AddCommentRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List addCommentRequestDescriptor = $convert
    .base64Decode('ChFBZGRDb21tZW50UmVxdWVzdBIXCgdwb3N0X2lkGAEgASgJUgZwb3N0SWQSHQoKcmVxdWVzdF'
        '9pZBgCIAEoCVIJcmVxdWVzdElkEhIKBHRleHQYAyABKAlSBHRleHQSGQoIcmVwbHlfdG8YBCAB'
        'KAlSB3JlcGx5VG8=');

@$core.Deprecated('Use addCommentResponseDescriptor instead')
const AddCommentResponse$json = {
  '1': 'AddCommentResponse',
  '2': [
    {'1': 'comment', '3': 1, '4': 1, '5': 11, '6': '.murmur.v1.Comment', '10': 'comment'},
    {'1': 'duplicate', '3': 2, '4': 1, '5': 8, '10': 'duplicate'},
  ],
};

/// Descriptor for `AddCommentResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List addCommentResponseDescriptor = $convert
    .base64Decode('ChJBZGRDb21tZW50UmVzcG9uc2USLAoHY29tbWVudBgBIAEoCzISLm11cm11ci52MS5Db21tZW'
        '50Ugdjb21tZW50EhwKCWR1cGxpY2F0ZRgCIAEoCFIJZHVwbGljYXRl');

@$core.Deprecated('Use listCommentsRequestDescriptor instead')
const ListCommentsRequest$json = {
  '1': 'ListCommentsRequest',
  '2': [
    {'1': 'post_id', '3': 1, '4': 1, '5': 9, '10': 'postId'},
    {'1': 'page_size', '3': 2, '4': 1, '5': 5, '10': 'pageSize'},
    {'1': 'page_token', '3': 3, '4': 1, '5': 9, '10': 'pageToken'},
    {'1': 'reply_to', '3': 4, '4': 1, '5': 9, '10': 'replyTo'},
    {'1': 'top_level', '3': 5, '4': 1, '5': 8, '10': 'topLevel'},
  ],
};

/// Descriptor for `ListCommentsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listCommentsRequestDescriptor = $convert
    .base64Decode('ChNMaXN0Q29tbWVudHNSZXF1ZXN0EhcKB3Bvc3RfaWQYASABKAlSBnBvc3RJZBIbCglwYWdlX3'
        'NpemUYAiABKAVSCHBhZ2VTaXplEh0KCnBhZ2VfdG9rZW4YAyABKAlSCXBhZ2VUb2tlbhIZCghy'
        'ZXBseV90bxgEIAEoCVIHcmVwbHlUbxIbCgl0b3BfbGV2ZWwYBSABKAhSCHRvcExldmVs');

@$core.Deprecated('Use listCommentsResponseDescriptor instead')
const ListCommentsResponse$json = {
  '1': 'ListCommentsResponse',
  '2': [
    {'1': 'comments', '3': 1, '4': 3, '5': 11, '6': '.murmur.v1.Comment', '10': 'comments'},
    {'1': 'next_page_token', '3': 2, '4': 1, '5': 9, '10': 'nextPageToken'},
  ],
};

/// Descriptor for `ListCommentsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listCommentsResponseDescriptor = $convert
    .base64Decode('ChRMaXN0Q29tbWVudHNSZXNwb25zZRIuCghjb21tZW50cxgBIAMoCzISLm11cm11ci52MS5Db2'
        '1tZW50Ughjb21tZW50cxImCg9uZXh0X3BhZ2VfdG9rZW4YAiABKAlSDW5leHRQYWdlVG9rZW4=');

@$core.Deprecated('Use deleteCommentRequestDescriptor instead')
const DeleteCommentRequest$json = {
  '1': 'DeleteCommentRequest',
  '2': [
    {'1': 'post_id', '3': 1, '4': 1, '5': 9, '10': 'postId'},
    {'1': 'id', '3': 2, '4': 1, '5': 9, '10': 'id'},
  ],
};

/// Descriptor for `DeleteCommentRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteCommentRequestDescriptor = $convert
    .base64Decode('ChREZWxldGVDb21tZW50UmVxdWVzdBIXCgdwb3N0X2lkGAEgASgJUgZwb3N0SWQSDgoCaWQYAi'
        'ABKAlSAmlk');

@$core.Deprecated('Use deleteCommentResponseDescriptor instead')
const DeleteCommentResponse$json = {
  '1': 'DeleteCommentResponse',
};

/// Descriptor for `DeleteCommentResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteCommentResponseDescriptor =
    $convert.base64Decode('ChVEZWxldGVDb21tZW50UmVzcG9uc2U=');

@$core.Deprecated('Use reportPostRequestDescriptor instead')
const ReportPostRequest$json = {
  '1': 'ReportPostRequest',
  '2': [
    {'1': 'post_id', '3': 1, '4': 1, '5': 9, '10': 'postId'},
    {'1': 'kind', '3': 2, '4': 1, '5': 9, '10': 'kind'},
    {'1': 'note', '3': 3, '4': 1, '5': 9, '10': 'note'},
  ],
};

/// Descriptor for `ReportPostRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List reportPostRequestDescriptor = $convert
    .base64Decode('ChFSZXBvcnRQb3N0UmVxdWVzdBIXCgdwb3N0X2lkGAEgASgJUgZwb3N0SWQSEgoEa2luZBgCIA'
        'EoCVIEa2luZBISCgRub3RlGAMgASgJUgRub3Rl');

@$core.Deprecated('Use reportPostResponseDescriptor instead')
const ReportPostResponse$json = {
  '1': 'ReportPostResponse',
  '2': [
    {'1': 'report', '3': 1, '4': 1, '5': 11, '6': '.murmur.v1.Report', '10': 'report'},
    {'1': 'duplicate', '3': 2, '4': 1, '5': 8, '10': 'duplicate'},
  ],
};

/// Descriptor for `ReportPostResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List reportPostResponseDescriptor = $convert
    .base64Decode('ChJSZXBvcnRQb3N0UmVzcG9uc2USKQoGcmVwb3J0GAEgASgLMhEubXVybXVyLnYxLlJlcG9ydF'
        'IGcmVwb3J0EhwKCWR1cGxpY2F0ZRgCIAEoCFIJZHVwbGljYXRl');

@$core.Deprecated('Use reportCommentRequestDescriptor instead')
const ReportCommentRequest$json = {
  '1': 'ReportCommentRequest',
  '2': [
    {'1': 'post_id', '3': 1, '4': 1, '5': 9, '10': 'postId'},
    {'1': 'id', '3': 2, '4': 1, '5': 9, '10': 'id'},
    {'1': 'kind', '3': 3, '4': 1, '5': 9, '10': 'kind'},
    {'1': 'note', '3': 4, '4': 1, '5': 9, '10': 'note'},
  ],
};

/// Descriptor for `ReportCommentRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List reportCommentRequestDescriptor = $convert
    .base64Decode('ChRSZXBvcnRDb21tZW50UmVxdWVzdBIXCgdwb3N0X2lkGAEgASgJUgZwb3N0SWQSDgoCaWQYAi'
        'ABKAlSAmlkEhIKBGtpbmQYAyABKAlSBGtpbmQSEgoEbm90ZRgEIAEoCVIEbm90ZQ==');

@$core.Deprecated('Use reportCommentResponseDescriptor instead')
const ReportCommentResponse$json = {
  '1': 'ReportCommentResponse',
  '2': [
    {'1': 'report', '3': 1, '4': 1, '5': 11, '6': '.murmur.v1.Report', '10': 'report'},
    {'1': 'duplicate', '3': 2, '4': 1, '5': 8, '10': 'duplicate'},
  ],
};

/// Descriptor for `ReportCommentResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List reportCommentResponseDescriptor = $convert
    .base64Decode('ChVSZXBvcnRDb21tZW50UmVzcG9uc2USKQoGcmVwb3J0GAEgASgLMhEubXVybXVyLnYxLlJlcG'
        '9ydFIGcmVwb3J0EhwKCWR1cGxpY2F0ZRgCIAEoCFIJZHVwbGljYXRl');

@$core.Deprecated('Use subscribeRequestDescriptor instead')
const SubscribeRequest$json = {
  '1': 'SubscribeRequest',
  '2': [
    {'1': 'user_id', '3': 1, '4': 1, '5': 9, '10': 'userId'},
  ],
};

/// Descriptor for `SubscribeRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List subscribeRequestDescriptor =
    $convert.base64Decode('ChBTdWJzY3JpYmVSZXF1ZXN0EhcKB3VzZXJfaWQYASABKAlSBnVzZXJJZA==');

@$core.Deprecated('Use unsubscribeRequestDescriptor instead')
const UnsubscribeRequest$json = {
  '1': 'UnsubscribeRequest',
  '2': [
    {'1': 'user_id', '3': 1, '4': 1, '5': 9, '10': 'userId'},
  ],
};

/// Descriptor for `UnsubscribeRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List unsubscribeRequestDescriptor =
    $convert.base64Decode('ChJVbnN1YnNjcmliZVJlcXVlc3QSFwoHdXNlcl9pZBgBIAEoCVIGdXNlcklk');

@$core.Deprecated('Use unsubscribeResponseDescriptor instead')
const UnsubscribeResponse$json = {
  '1': 'UnsubscribeResponse',
};

/// Descriptor for `UnsubscribeResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List unsubscribeResponseDescriptor =
    $convert.base64Decode('ChNVbnN1YnNjcmliZVJlc3BvbnNl');

@$core.Deprecated('Use listSubscriptionsRequestDescriptor instead')
const ListSubscriptionsRequest$json = {
  '1': 'ListSubscriptionsRequest',
  '2': [
    {'1': 'page_size', '3': 1, '4': 1, '5': 5, '10': 'pageSize'},
    {'1': 'page_token', '3': 2, '4': 1, '5': 9, '10': 'pageToken'},
  ],
};

/// Descriptor for `ListSubscriptionsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listSubscriptionsRequestDescriptor = $convert
    .base64Decode('ChhMaXN0U3Vic2NyaXB0aW9uc1JlcXVlc3QSGwoJcGFnZV9zaXplGAEgASgFUghwYWdlU2l6ZR'
        'IdCgpwYWdlX3Rva2VuGAIgASgJUglwYWdlVG9rZW4=');

@$core.Deprecated('Use listSubscriptionsResponseDescriptor instead')
const ListSubscriptionsResponse$json = {
  '1': 'ListSubscriptionsResponse',
  '2': [
    {
      '1': 'subscriptions',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.murmur.v1.Subscription',
      '10': 'subscriptions'
    },
    {'1': 'next_page_token', '3': 2, '4': 1, '5': 9, '10': 'nextPageToken'},
  ],
};

/// Descriptor for `ListSubscriptionsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listSubscriptionsResponseDescriptor = $convert
    .base64Decode('ChlMaXN0U3Vic2NyaXB0aW9uc1Jlc3BvbnNlEj0KDXN1YnNjcmlwdGlvbnMYASADKAsyFy5tdX'
        'JtdXIudjEuU3Vic2NyaXB0aW9uUg1zdWJzY3JpcHRpb25zEiYKD25leHRfcGFnZV90b2tlbhgC'
        'IAEoCVINbmV4dFBhZ2VUb2tlbg==');

@$core.Deprecated('Use listSubscribersRequestDescriptor instead')
const ListSubscribersRequest$json = {
  '1': 'ListSubscribersRequest',
  '2': [
    {'1': 'page_size', '3': 1, '4': 1, '5': 5, '10': 'pageSize'},
    {'1': 'page_token', '3': 2, '4': 1, '5': 9, '10': 'pageToken'},
  ],
};

/// Descriptor for `ListSubscribersRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listSubscribersRequestDescriptor = $convert
    .base64Decode('ChZMaXN0U3Vic2NyaWJlcnNSZXF1ZXN0EhsKCXBhZ2Vfc2l6ZRgBIAEoBVIIcGFnZVNpemUSHQ'
        'oKcGFnZV90b2tlbhgCIAEoCVIJcGFnZVRva2Vu');

@$core.Deprecated('Use listSubscribersResponseDescriptor instead')
const ListSubscribersResponse$json = {
  '1': 'ListSubscribersResponse',
  '2': [
    {
      '1': 'subscribers',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.murmur.v1.Subscription',
      '10': 'subscribers'
    },
    {'1': 'next_page_token', '3': 2, '4': 1, '5': 9, '10': 'nextPageToken'},
  ],
};

/// Descriptor for `ListSubscribersResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listSubscribersResponseDescriptor = $convert
    .base64Decode('ChdMaXN0U3Vic2NyaWJlcnNSZXNwb25zZRI5CgtzdWJzY3JpYmVycxgBIAMoCzIXLm11cm11ci'
        '52MS5TdWJzY3JpcHRpb25SC3N1YnNjcmliZXJzEiYKD25leHRfcGFnZV90b2tlbhgCIAEoCVIN'
        'bmV4dFBhZ2VUb2tlbg==');

@$core.Deprecated('Use getPersonRequestDescriptor instead')
const GetPersonRequest$json = {
  '1': 'GetPersonRequest',
  '2': [
    {'1': 'user_id', '3': 1, '4': 1, '5': 9, '10': 'userId'},
  ],
};

/// Descriptor for `GetPersonRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getPersonRequestDescriptor =
    $convert.base64Decode('ChBHZXRQZXJzb25SZXF1ZXN0EhcKB3VzZXJfaWQYASABKAlSBnVzZXJJZA==');

const $core.Map<$core.String, $core.dynamic> FeedServiceBase$json = {
  '1': 'FeedService',
  '2': [
    {
      '1': 'CreatePost',
      '2': '.murmur.v1.CreatePostRequest',
      '3': '.murmur.v1.CreatePostResponse',
      '4': {'34': 2},
    },
    {
      '1': 'GetPost',
      '2': '.murmur.v1.GetPostRequest',
      '3': '.murmur.v1.Post',
      '4': {'34': 1},
    },
    {
      '1': 'ListPosts',
      '2': '.murmur.v1.ListPostsRequest',
      '3': '.murmur.v1.ListPostsResponse',
      '4': {'34': 1},
    },
    {
      '1': 'DeletePost',
      '2': '.murmur.v1.DeletePostRequest',
      '3': '.murmur.v1.DeletePostResponse',
      '4': {'34': 2},
    },
    {
      '1': 'AddReaction',
      '2': '.murmur.v1.AddReactionRequest',
      '3': '.murmur.v1.ReactionSummary',
      '4': {'34': 2},
    },
    {
      '1': 'RemoveReaction',
      '2': '.murmur.v1.RemoveReactionRequest',
      '3': '.murmur.v1.ReactionSummary',
      '4': {'34': 2},
    },
    {
      '1': 'ListReactions',
      '2': '.murmur.v1.ListReactionsRequest',
      '3': '.murmur.v1.ListReactionsResponse',
      '4': {'34': 1},
    },
    {
      '1': 'AddComment',
      '2': '.murmur.v1.AddCommentRequest',
      '3': '.murmur.v1.AddCommentResponse',
      '4': {'34': 2},
    },
    {
      '1': 'ListComments',
      '2': '.murmur.v1.ListCommentsRequest',
      '3': '.murmur.v1.ListCommentsResponse',
      '4': {'34': 1},
    },
    {
      '1': 'DeleteComment',
      '2': '.murmur.v1.DeleteCommentRequest',
      '3': '.murmur.v1.DeleteCommentResponse',
      '4': {'34': 2},
    },
    {
      '1': 'ReportPost',
      '2': '.murmur.v1.ReportPostRequest',
      '3': '.murmur.v1.ReportPostResponse',
      '4': {'34': 2},
    },
    {
      '1': 'ReportComment',
      '2': '.murmur.v1.ReportCommentRequest',
      '3': '.murmur.v1.ReportCommentResponse',
      '4': {'34': 2},
    },
    {
      '1': 'Subscribe',
      '2': '.murmur.v1.SubscribeRequest',
      '3': '.murmur.v1.Subscription',
      '4': {'34': 2},
    },
    {
      '1': 'Unsubscribe',
      '2': '.murmur.v1.UnsubscribeRequest',
      '3': '.murmur.v1.UnsubscribeResponse',
      '4': {'34': 2},
    },
    {
      '1': 'ListSubscriptions',
      '2': '.murmur.v1.ListSubscriptionsRequest',
      '3': '.murmur.v1.ListSubscriptionsResponse',
      '4': {'34': 1},
    },
    {
      '1': 'ListSubscribers',
      '2': '.murmur.v1.ListSubscribersRequest',
      '3': '.murmur.v1.ListSubscribersResponse',
      '4': {'34': 1},
    },
    {
      '1': 'GetPerson',
      '2': '.murmur.v1.GetPersonRequest',
      '3': '.murmur.v1.Person',
      '4': {'34': 1},
    },
  ],
};

@$core.Deprecated('Use feedServiceDescriptor instead')
const $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>> FeedServiceBase$messageJson =
    {
  '.murmur.v1.CreatePostRequest': CreatePostRequest$json,
  '.murmur.v1.PostContent': $0.PostContent$json,
  '.murmur.v1.Attachment': $0.Attachment$json,
  '.murmur.v1.Ref': $0.Ref$json,
  '.murmur.v1.PostContent.AttributesEntry': $0.PostContent_AttributesEntry$json,
  '.murmur.v1.CreatePostResponse': CreatePostResponse$json,
  '.murmur.v1.Post': $0.Post$json,
  '.murmur.v1.ReactionSummary': $0.ReactionSummary$json,
  '.google.protobuf.Timestamp': $1.Timestamp$json,
  '.murmur.v1.GetPostRequest': GetPostRequest$json,
  '.murmur.v1.ListPostsRequest': ListPostsRequest$json,
  '.murmur.v1.ListPostsResponse': ListPostsResponse$json,
  '.murmur.v1.DeletePostRequest': DeletePostRequest$json,
  '.murmur.v1.DeletePostResponse': DeletePostResponse$json,
  '.murmur.v1.AddReactionRequest': AddReactionRequest$json,
  '.murmur.v1.RemoveReactionRequest': RemoveReactionRequest$json,
  '.murmur.v1.ListReactionsRequest': ListReactionsRequest$json,
  '.murmur.v1.ListReactionsResponse': ListReactionsResponse$json,
  '.murmur.v1.AddCommentRequest': AddCommentRequest$json,
  '.murmur.v1.AddCommentResponse': AddCommentResponse$json,
  '.murmur.v1.Comment': $0.Comment$json,
  '.murmur.v1.ListCommentsRequest': ListCommentsRequest$json,
  '.murmur.v1.ListCommentsResponse': ListCommentsResponse$json,
  '.murmur.v1.DeleteCommentRequest': DeleteCommentRequest$json,
  '.murmur.v1.DeleteCommentResponse': DeleteCommentResponse$json,
  '.murmur.v1.ReportPostRequest': ReportPostRequest$json,
  '.murmur.v1.ReportPostResponse': ReportPostResponse$json,
  '.murmur.v1.Report': $0.Report$json,
  '.murmur.v1.ReportCommentRequest': ReportCommentRequest$json,
  '.murmur.v1.ReportCommentResponse': ReportCommentResponse$json,
  '.murmur.v1.SubscribeRequest': SubscribeRequest$json,
  '.murmur.v1.Subscription': $0.Subscription$json,
  '.murmur.v1.UnsubscribeRequest': UnsubscribeRequest$json,
  '.murmur.v1.UnsubscribeResponse': UnsubscribeResponse$json,
  '.murmur.v1.ListSubscriptionsRequest': ListSubscriptionsRequest$json,
  '.murmur.v1.ListSubscriptionsResponse': ListSubscriptionsResponse$json,
  '.murmur.v1.ListSubscribersRequest': ListSubscribersRequest$json,
  '.murmur.v1.ListSubscribersResponse': ListSubscribersResponse$json,
  '.murmur.v1.GetPersonRequest': GetPersonRequest$json,
  '.murmur.v1.Person': $0.Person$json,
};

/// Descriptor for `FeedService`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List feedServiceDescriptor = $convert
    .base64Decode('CgtGZWVkU2VydmljZRJrCgpDcmVhdGVQb3N0EhwubXVybXVyLnYxLkNyZWF0ZVBvc3RSZXF1ZX'
        'N0Gh0ubXVybXVyLnYxLkNyZWF0ZVBvc3RSZXNwb25zZSIgkAICmv8aAILT5JMCEyIOL3YxL2Zl'
        'ZWQvcG9zdHM6ASoSWQoHR2V0UG9zdBIZLm11cm11ci52MS5HZXRQb3N0UmVxdWVzdBoPLm11cm'
        '11ci52MS5Qb3N0IiKQAgGa/xoAgtPkkwIVEhMvdjEvZmVlZC9wb3N0cy97aWR9EmUKCUxpc3RQ'
        'b3N0cxIbLm11cm11ci52MS5MaXN0UG9zdHNSZXF1ZXN0GhwubXVybXVyLnYxLkxpc3RQb3N0c1'
        'Jlc3BvbnNlIh2QAgGa/xoAgtPkkwIQEg4vdjEvZmVlZC9wb3N0cxJtCgpEZWxldGVQb3N0Ehwu'
        'bXVybXVyLnYxLkRlbGV0ZVBvc3RSZXF1ZXN0Gh0ubXVybXVyLnYxLkRlbGV0ZVBvc3RSZXNwb2'
        '5zZSIikAICmv8aAILT5JMCFSoTL3YxL2ZlZWQvcG9zdHMve2lkfRKJAQoLQWRkUmVhY3Rpb24S'
        'HS5tdXJtdXIudjEuQWRkUmVhY3Rpb25SZXF1ZXN0GhoubXVybXVyLnYxLlJlYWN0aW9uU3VtbW'
        'FyeSI/kAICmv8aAILT5JMCMhotL3YxL2ZlZWQvcG9zdHMve3Bvc3RfaWR9L3JlYWN0aW9ucy97'
        'cmVhY3Rpb259OgEqEowBCg5SZW1vdmVSZWFjdGlvbhIgLm11cm11ci52MS5SZW1vdmVSZWFjdG'
        'lvblJlcXVlc3QaGi5tdXJtdXIudjEuUmVhY3Rpb25TdW1tYXJ5IjyQAgKa/xoAgtPkkwIvKi0v'
        'djEvZmVlZC9wb3N0cy97cG9zdF9pZH0vcmVhY3Rpb25zL3tyZWFjdGlvbn0SkAEKDUxpc3RSZW'
        'FjdGlvbnMSHy5tdXJtdXIudjEuTGlzdFJlYWN0aW9uc1JlcXVlc3QaIC5tdXJtdXIudjEuTGlz'
        'dFJlYWN0aW9uc1Jlc3BvbnNlIjyQAgGa/xoAgtPkkwIvEi0vdjEvZmVlZC9wb3N0cy97cG9zdF'
        '9pZH0vcmVhY3Rpb25zL3tyZWFjdGlvbn0SfgoKQWRkQ29tbWVudBIcLm11cm11ci52MS5BZGRD'
        'b21tZW50UmVxdWVzdBodLm11cm11ci52MS5BZGRDb21tZW50UmVzcG9uc2UiM5ACApr/GgCC0+'
        'STAiYiIS92MS9mZWVkL3Bvc3RzL3twb3N0X2lkfS9jb21tZW50czoBKhKBAQoMTGlzdENvbW1l'
        'bnRzEh4ubXVybXVyLnYxLkxpc3RDb21tZW50c1JlcXVlc3QaHy5tdXJtdXIudjEuTGlzdENvbW'
        '1lbnRzUmVzcG9uc2UiMJACAZr/GgCC0+STAiMSIS92MS9mZWVkL3Bvc3RzL3twb3N0X2lkfS9j'
        'b21tZW50cxKJAQoNRGVsZXRlQ29tbWVudBIfLm11cm11ci52MS5EZWxldGVDb21tZW50UmVxdW'
        'VzdBogLm11cm11ci52MS5EZWxldGVDb21tZW50UmVzcG9uc2UiNZACApr/GgCC0+STAigqJi92'
        'MS9mZWVkL3Bvc3RzL3twb3N0X2lkfS9jb21tZW50cy97aWR9En0KClJlcG9ydFBvc3QSHC5tdX'
        'JtdXIudjEuUmVwb3J0UG9zdFJlcXVlc3QaHS5tdXJtdXIudjEuUmVwb3J0UG9zdFJlc3BvbnNl'
        'IjKQAgKa/xoAgtPkkwIlIiAvdjEvZmVlZC9wb3N0cy97cG9zdF9pZH0vcmVwb3J0czoBKhKUAQ'
        'oNUmVwb3J0Q29tbWVudBIfLm11cm11ci52MS5SZXBvcnRDb21tZW50UmVxdWVzdBogLm11cm11'
        'ci52MS5SZXBvcnRDb21tZW50UmVzcG9uc2UiQJACApr/GgCC0+STAjMiLi92MS9mZWVkL3Bvc3'
        'RzL3twb3N0X2lkfS9jb21tZW50cy97aWR9L3JlcG9ydHM6ASoSdQoJU3Vic2NyaWJlEhsubXVy'
        'bXVyLnYxLlN1YnNjcmliZVJlcXVlc3QaFy5tdXJtdXIudjEuU3Vic2NyaXB0aW9uIjKQAgKa/x'
        'oAgtPkkwIlGiAvdjEvZmVlZC9zdWJzY3JpcHRpb25zL3t1c2VyX2lkfToBKhJ9CgtVbnN1YnNj'
        'cmliZRIdLm11cm11ci52MS5VbnN1YnNjcmliZVJlcXVlc3QaHi5tdXJtdXIudjEuVW5zdWJzY3'
        'JpYmVSZXNwb25zZSIvkAICmv8aAILT5JMCIiogL3YxL2ZlZWQvc3Vic2NyaXB0aW9ucy97dXNl'
        'cl9pZH0ShQEKEUxpc3RTdWJzY3JpcHRpb25zEiMubXVybXVyLnYxLkxpc3RTdWJzY3JpcHRpb2'
        '5zUmVxdWVzdBokLm11cm11ci52MS5MaXN0U3Vic2NyaXB0aW9uc1Jlc3BvbnNlIiWQAgGa/xoA'
        'gtPkkwIYEhYvdjEvZmVlZC9zdWJzY3JpcHRpb25zEn0KD0xpc3RTdWJzY3JpYmVycxIhLm11cm'
        '11ci52MS5MaXN0U3Vic2NyaWJlcnNSZXF1ZXN0GiIubXVybXVyLnYxLkxpc3RTdWJzY3JpYmVy'
        'c1Jlc3BvbnNlIiOQAgGa/xoAgtPkkwIWEhQvdjEvZmVlZC9zdWJzY3JpYmVycxJlCglHZXRQZX'
        'Jzb24SGy5tdXJtdXIudjEuR2V0UGVyc29uUmVxdWVzdBoRLm11cm11ci52MS5QZXJzb24iKJAC'
        'AZr/GgCC0+STAhsSGS92MS9mZWVkL3Blb3BsZS97dXNlcl9pZH0=');
