// This is a generated file - do not edit.
//
// Generated from murmur/v1/feed.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'resources.pb.dart' as $0;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class CreatePostRequest extends $pb.GeneratedMessage {
  factory CreatePostRequest({
    $core.String? requestId,
    $0.PostContent? content,
  }) {
    final result = CreatePostRequest._();
    if (requestId != null) result.requestId = requestId;
    if (content != null) result.content = content;
    return result;
  }

  CreatePostRequest._();

  factory CreatePostRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreatePostRequest()..mergeFromBuffer(data, registry);
  factory CreatePostRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreatePostRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'CreatePostRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: CreatePostRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'requestId')
    ..aOM<$0.PostContent>(2, _omitFieldNames ? '' : 'content',
        subBuilder: $0.PostContent.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreatePostRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreatePostRequest copyWith(void Function(CreatePostRequest) updates) =>
      super.copyWith((message) => updates(message as CreatePostRequest)) as CreatePostRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CreatePostRequest() / CreatePostRequest.new instead')
  static CreatePostRequest create() => CreatePostRequest._();
  static $pb.GeneratedMessage $_createMessage() => CreatePostRequest._();
  @$core.override
  CreatePostRequest createEmptyInstance() => CreatePostRequest._();
  @$core.pragma('dart2js:noInline')
  static CreatePostRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreatePostRequest>(CreatePostRequest.$_createMessage);
  static CreatePostRequest? _defaultInstance;

  /// The caller's own ID of the request, such as a UUID, which makes the post
  /// once: 1 to 128 bytes of printable ASCII without spaces. It holds for as
  /// long as the post, and retention.deleted after it is deleted: a retry
  /// then fails with MURMUR_NOT_FOUND and posts nothing.
  @$pb.TagNumber(1)
  $core.String get requestId => $_getSZ(0);
  @$pb.TagNumber(1)
  set requestId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRequestId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRequestId() => $_clearField(1);

  @$pb.TagNumber(2)
  $0.PostContent get content => $_getN(1);
  @$pb.TagNumber(2)
  set content($0.PostContent value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasContent() => $_has(1);
  @$pb.TagNumber(2)
  void clearContent() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.PostContent ensureContent() => $_ensure(1);
}

class CreatePostResponse extends $pb.GeneratedMessage {
  factory CreatePostResponse({
    $0.Post? post,
    $core.bool? duplicate,
  }) {
    final result = CreatePostResponse._();
    if (post != null) result.post = post;
    if (duplicate != null) result.duplicate = duplicate;
    return result;
  }

  CreatePostResponse._();

  factory CreatePostResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreatePostResponse()..mergeFromBuffer(data, registry);
  factory CreatePostResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreatePostResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'CreatePostResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: CreatePostResponse.$_createMessage)
    ..aOM<$0.Post>(1, _omitFieldNames ? '' : 'post', subBuilder: $0.Post.$_createMessage)
    ..aOB(2, _omitFieldNames ? '' : 'duplicate')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreatePostResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreatePostResponse copyWith(void Function(CreatePostResponse) updates) =>
      super.copyWith((message) => updates(message as CreatePostResponse)) as CreatePostResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CreatePostResponse() / CreatePostResponse.new instead')
  static CreatePostResponse create() => CreatePostResponse._();
  static $pb.GeneratedMessage $_createMessage() => CreatePostResponse._();
  @$core.override
  CreatePostResponse createEmptyInstance() => CreatePostResponse._();
  @$core.pragma('dart2js:noInline')
  static CreatePostResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreatePostResponse>(CreatePostResponse.$_createMessage);
  static CreatePostResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $0.Post get post => $_getN(0);
  @$pb.TagNumber(1)
  set post($0.Post value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPost() => $_has(0);
  @$pb.TagNumber(1)
  void clearPost() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Post ensurePost() => $_ensure(0);

  /// The request_id named an earlier post, which is returned.
  @$pb.TagNumber(2)
  $core.bool get duplicate => $_getBF(1);
  @$pb.TagNumber(2)
  set duplicate($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDuplicate() => $_has(1);
  @$pb.TagNumber(2)
  void clearDuplicate() => $_clearField(2);
}

class GetPostRequest extends $pb.GeneratedMessage {
  factory GetPostRequest({
    $core.String? id,
  }) {
    final result = GetPostRequest._();
    if (id != null) result.id = id;
    return result;
  }

  GetPostRequest._();

  factory GetPostRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetPostRequest()..mergeFromBuffer(data, registry);
  factory GetPostRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetPostRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'GetPostRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: GetPostRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPostRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPostRequest copyWith(void Function(GetPostRequest) updates) =>
      super.copyWith((message) => updates(message as GetPostRequest)) as GetPostRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetPostRequest() / GetPostRequest.new instead')
  static GetPostRequest create() => GetPostRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetPostRequest._();
  @$core.override
  GetPostRequest createEmptyInstance() => GetPostRequest._();
  @$core.pragma('dart2js:noInline')
  static GetPostRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetPostRequest>(GetPostRequest.$_createMessage);
  static GetPostRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);
}

/// ListPostsRequest names at most one of following, author, audience and
/// reaction. tags go with any of them.
class ListPostsRequest extends $pb.GeneratedMessage {
  factory ListPostsRequest({
    $core.int? pageSize,
    $core.String? pageToken,
    $core.bool? following,
    $core.String? author,
    $core.String? audience,
    $core.String? reaction,
    $core.Iterable<$core.String>? tags,
  }) {
    final result = ListPostsRequest._();
    if (pageSize != null) result.pageSize = pageSize;
    if (pageToken != null) result.pageToken = pageToken;
    if (following != null) result.following = following;
    if (author != null) result.author = author;
    if (audience != null) result.audience = audience;
    if (reaction != null) result.reaction = reaction;
    if (tags != null) result.tags.addAll(tags);
    return result;
  }

  ListPostsRequest._();

  factory ListPostsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPostsRequest()..mergeFromBuffer(data, registry);
  factory ListPostsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPostsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListPostsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: ListPostsRequest.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'pageSize')
    ..aOS(2, _omitFieldNames ? '' : 'pageToken')
    ..aOB(3, _omitFieldNames ? '' : 'following')
    ..aOS(4, _omitFieldNames ? '' : 'author')
    ..aOS(5, _omitFieldNames ? '' : 'audience')
    ..aOS(6, _omitFieldNames ? '' : 'reaction')
    ..pPS(7, _omitFieldNames ? '' : 'tags')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPostsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPostsRequest copyWith(void Function(ListPostsRequest) updates) =>
      super.copyWith((message) => updates(message as ListPostsRequest)) as ListPostsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListPostsRequest() / ListPostsRequest.new instead')
  static ListPostsRequest create() => ListPostsRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListPostsRequest._();
  @$core.override
  ListPostsRequest createEmptyInstance() => ListPostsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListPostsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListPostsRequest>(ListPostsRequest.$_createMessage);
  static ListPostsRequest? _defaultInstance;

  /// At most 100; zero is 20.
  @$pb.TagNumber(1)
  $core.int get pageSize => $_getIZ(0);
  @$pb.TagNumber(1)
  set pageSize($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPageSize() => $_has(0);
  @$pb.TagNumber(1)
  void clearPageSize() => $_clearField(1);

  /// The next_page_token of the page before.
  @$pb.TagNumber(2)
  $core.String get pageToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set pageToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPageToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearPageToken() => $_clearField(2);

  /// The posts of whom the caller subscribes to, and their own.
  @$pb.TagNumber(3)
  $core.bool get following => $_getBF(2);
  @$pb.TagNumber(3)
  set following($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFollowing() => $_has(2);
  @$pb.TagNumber(3)
  void clearFollowing() => $_clearField(3);

  /// The posts of this user.
  @$pb.TagNumber(4)
  $core.String get author => $_getSZ(3);
  @$pb.TagNumber(4)
  set author($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAuthor() => $_has(3);
  @$pb.TagNumber(4)
  void clearAuthor() => $_clearField(4);

  /// The posts for this audience, for its members; others find their own.
  @$pb.TagNumber(5)
  $core.String get audience => $_getSZ(4);
  @$pb.TagNumber(5)
  set audience($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAudience() => $_has(4);
  @$pb.TagNumber(5)
  void clearAudience() => $_clearField(5);

  /// The posts on which the caller has this private reaction.
  @$pb.TagNumber(6)
  $core.String get reaction => $_getSZ(5);
  @$pb.TagNumber(6)
  set reaction($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasReaction() => $_has(5);
  @$pb.TagNumber(6)
  void clearReaction() => $_clearField(6);

  /// The posts with one of these tags: at most 10.
  @$pb.TagNumber(7)
  $pb.PbList<$core.String> get tags => $_getList(6);
}

class ListPostsResponse extends $pb.GeneratedMessage {
  factory ListPostsResponse({
    $core.Iterable<$0.Post>? posts,
    $core.String? nextPageToken,
  }) {
    final result = ListPostsResponse._();
    if (posts != null) result.posts.addAll(posts);
    if (nextPageToken != null) result.nextPageToken = nextPageToken;
    return result;
  }

  ListPostsResponse._();

  factory ListPostsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPostsResponse()..mergeFromBuffer(data, registry);
  factory ListPostsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPostsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListPostsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: ListPostsResponse.$_createMessage)
    ..pPM<$0.Post>(1, _omitFieldNames ? '' : 'posts', subBuilder: $0.Post.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'nextPageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPostsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPostsResponse copyWith(void Function(ListPostsResponse) updates) =>
      super.copyWith((message) => updates(message as ListPostsResponse)) as ListPostsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListPostsResponse() / ListPostsResponse.new instead')
  static ListPostsResponse create() => ListPostsResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListPostsResponse._();
  @$core.override
  ListPostsResponse createEmptyInstance() => ListPostsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListPostsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListPostsResponse>(ListPostsResponse.$_createMessage);
  static ListPostsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$0.Post> get posts => $_getList(0);

  /// Empty on the last page.
  @$pb.TagNumber(2)
  $core.String get nextPageToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set nextPageToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNextPageToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearNextPageToken() => $_clearField(2);
}

class DeletePostRequest extends $pb.GeneratedMessage {
  factory DeletePostRequest({
    $core.String? id,
  }) {
    final result = DeletePostRequest._();
    if (id != null) result.id = id;
    return result;
  }

  DeletePostRequest._();

  factory DeletePostRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeletePostRequest()..mergeFromBuffer(data, registry);
  factory DeletePostRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeletePostRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'DeletePostRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: DeletePostRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeletePostRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeletePostRequest copyWith(void Function(DeletePostRequest) updates) =>
      super.copyWith((message) => updates(message as DeletePostRequest)) as DeletePostRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DeletePostRequest() / DeletePostRequest.new instead')
  static DeletePostRequest create() => DeletePostRequest._();
  static $pb.GeneratedMessage $_createMessage() => DeletePostRequest._();
  @$core.override
  DeletePostRequest createEmptyInstance() => DeletePostRequest._();
  @$core.pragma('dart2js:noInline')
  static DeletePostRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeletePostRequest>(DeletePostRequest.$_createMessage);
  static DeletePostRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);
}

class DeletePostResponse extends $pb.GeneratedMessage {
  factory DeletePostResponse() => DeletePostResponse._();

  DeletePostResponse._();

  factory DeletePostResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeletePostResponse()..mergeFromBuffer(data, registry);
  factory DeletePostResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeletePostResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'DeletePostResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: DeletePostResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeletePostResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeletePostResponse copyWith(void Function(DeletePostResponse) updates) =>
      super.copyWith((message) => updates(message as DeletePostResponse)) as DeletePostResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DeletePostResponse() / DeletePostResponse.new instead')
  static DeletePostResponse create() => DeletePostResponse._();
  static $pb.GeneratedMessage $_createMessage() => DeletePostResponse._();
  @$core.override
  DeletePostResponse createEmptyInstance() => DeletePostResponse._();
  @$core.pragma('dart2js:noInline')
  static DeletePostResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeletePostResponse>(DeletePostResponse.$_createMessage);
  static DeletePostResponse? _defaultInstance;
}

class AddReactionRequest extends $pb.GeneratedMessage {
  factory AddReactionRequest({
    $core.String? postId,
    $core.String? reaction,
  }) {
    final result = AddReactionRequest._();
    if (postId != null) result.postId = postId;
    if (reaction != null) result.reaction = reaction;
    return result;
  }

  AddReactionRequest._();

  factory AddReactionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AddReactionRequest()..mergeFromBuffer(data, registry);
  factory AddReactionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AddReactionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'AddReactionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: AddReactionRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'postId')
    ..aOS(2, _omitFieldNames ? '' : 'reaction')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddReactionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddReactionRequest copyWith(void Function(AddReactionRequest) updates) =>
      super.copyWith((message) => updates(message as AddReactionRequest)) as AddReactionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AddReactionRequest() / AddReactionRequest.new instead')
  static AddReactionRequest create() => AddReactionRequest._();
  static $pb.GeneratedMessage $_createMessage() => AddReactionRequest._();
  @$core.override
  AddReactionRequest createEmptyInstance() => AddReactionRequest._();
  @$core.pragma('dart2js:noInline')
  static AddReactionRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AddReactionRequest>(AddReactionRequest.$_createMessage);
  static AddReactionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get postId => $_getSZ(0);
  @$pb.TagNumber(1)
  set postId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPostId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPostId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get reaction => $_getSZ(1);
  @$pb.TagNumber(2)
  set reaction($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasReaction() => $_has(1);
  @$pb.TagNumber(2)
  void clearReaction() => $_clearField(2);
}

class RemoveReactionRequest extends $pb.GeneratedMessage {
  factory RemoveReactionRequest({
    $core.String? postId,
    $core.String? reaction,
  }) {
    final result = RemoveReactionRequest._();
    if (postId != null) result.postId = postId;
    if (reaction != null) result.reaction = reaction;
    return result;
  }

  RemoveReactionRequest._();

  factory RemoveReactionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveReactionRequest()..mergeFromBuffer(data, registry);
  factory RemoveReactionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveReactionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RemoveReactionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: RemoveReactionRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'postId')
    ..aOS(2, _omitFieldNames ? '' : 'reaction')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveReactionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveReactionRequest copyWith(void Function(RemoveReactionRequest) updates) =>
      super.copyWith((message) => updates(message as RemoveReactionRequest))
          as RemoveReactionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RemoveReactionRequest() / RemoveReactionRequest.new instead')
  static RemoveReactionRequest create() => RemoveReactionRequest._();
  static $pb.GeneratedMessage $_createMessage() => RemoveReactionRequest._();
  @$core.override
  RemoveReactionRequest createEmptyInstance() => RemoveReactionRequest._();
  @$core.pragma('dart2js:noInline')
  static RemoveReactionRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RemoveReactionRequest>(
          RemoveReactionRequest.$_createMessage);
  static RemoveReactionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get postId => $_getSZ(0);
  @$pb.TagNumber(1)
  set postId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPostId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPostId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get reaction => $_getSZ(1);
  @$pb.TagNumber(2)
  set reaction($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasReaction() => $_has(1);
  @$pb.TagNumber(2)
  void clearReaction() => $_clearField(2);
}

class ListReactionsRequest extends $pb.GeneratedMessage {
  factory ListReactionsRequest({
    $core.String? postId,
    $core.String? reaction,
    $core.int? pageSize,
    $core.String? pageToken,
  }) {
    final result = ListReactionsRequest._();
    if (postId != null) result.postId = postId;
    if (reaction != null) result.reaction = reaction;
    if (pageSize != null) result.pageSize = pageSize;
    if (pageToken != null) result.pageToken = pageToken;
    return result;
  }

  ListReactionsRequest._();

  factory ListReactionsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListReactionsRequest()..mergeFromBuffer(data, registry);
  factory ListReactionsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListReactionsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListReactionsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: ListReactionsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'postId')
    ..aOS(2, _omitFieldNames ? '' : 'reaction')
    ..aI(3, _omitFieldNames ? '' : 'pageSize')
    ..aOS(4, _omitFieldNames ? '' : 'pageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListReactionsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListReactionsRequest copyWith(void Function(ListReactionsRequest) updates) =>
      super.copyWith((message) => updates(message as ListReactionsRequest)) as ListReactionsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListReactionsRequest() / ListReactionsRequest.new instead')
  static ListReactionsRequest create() => ListReactionsRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListReactionsRequest._();
  @$core.override
  ListReactionsRequest createEmptyInstance() => ListReactionsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListReactionsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListReactionsRequest>(ListReactionsRequest.$_createMessage);
  static ListReactionsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get postId => $_getSZ(0);
  @$pb.TagNumber(1)
  set postId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPostId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPostId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get reaction => $_getSZ(1);
  @$pb.TagNumber(2)
  set reaction($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasReaction() => $_has(1);
  @$pb.TagNumber(2)
  void clearReaction() => $_clearField(2);

  /// At most 100; zero is 20.
  @$pb.TagNumber(3)
  $core.int get pageSize => $_getIZ(2);
  @$pb.TagNumber(3)
  set pageSize($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPageSize() => $_has(2);
  @$pb.TagNumber(3)
  void clearPageSize() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get pageToken => $_getSZ(3);
  @$pb.TagNumber(4)
  set pageToken($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPageToken() => $_has(3);
  @$pb.TagNumber(4)
  void clearPageToken() => $_clearField(4);
}

class ListReactionsResponse extends $pb.GeneratedMessage {
  factory ListReactionsResponse({
    $core.Iterable<$core.String>? userIds,
    $core.String? nextPageToken,
  }) {
    final result = ListReactionsResponse._();
    if (userIds != null) result.userIds.addAll(userIds);
    if (nextPageToken != null) result.nextPageToken = nextPageToken;
    return result;
  }

  ListReactionsResponse._();

  factory ListReactionsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListReactionsResponse()..mergeFromBuffer(data, registry);
  factory ListReactionsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListReactionsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListReactionsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: ListReactionsResponse.$_createMessage)
    ..pPS(1, _omitFieldNames ? '' : 'userIds')
    ..aOS(2, _omitFieldNames ? '' : 'nextPageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListReactionsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListReactionsResponse copyWith(void Function(ListReactionsResponse) updates) =>
      super.copyWith((message) => updates(message as ListReactionsResponse))
          as ListReactionsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListReactionsResponse() / ListReactionsResponse.new instead')
  static ListReactionsResponse create() => ListReactionsResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListReactionsResponse._();
  @$core.override
  ListReactionsResponse createEmptyInstance() => ListReactionsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListReactionsResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListReactionsResponse>(
          ListReactionsResponse.$_createMessage);
  static ListReactionsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get userIds => $_getList(0);

  @$pb.TagNumber(2)
  $core.String get nextPageToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set nextPageToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNextPageToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearNextPageToken() => $_clearField(2);
}

class AddCommentRequest extends $pb.GeneratedMessage {
  factory AddCommentRequest({
    $core.String? postId,
    $core.String? requestId,
    $core.String? text,
    $core.String? replyTo,
  }) {
    final result = AddCommentRequest._();
    if (postId != null) result.postId = postId;
    if (requestId != null) result.requestId = requestId;
    if (text != null) result.text = text;
    if (replyTo != null) result.replyTo = replyTo;
    return result;
  }

  AddCommentRequest._();

  factory AddCommentRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AddCommentRequest()..mergeFromBuffer(data, registry);
  factory AddCommentRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AddCommentRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'AddCommentRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: AddCommentRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'postId')
    ..aOS(2, _omitFieldNames ? '' : 'requestId')
    ..aOS(3, _omitFieldNames ? '' : 'text')
    ..aOS(4, _omitFieldNames ? '' : 'replyTo')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddCommentRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddCommentRequest copyWith(void Function(AddCommentRequest) updates) =>
      super.copyWith((message) => updates(message as AddCommentRequest)) as AddCommentRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AddCommentRequest() / AddCommentRequest.new instead')
  static AddCommentRequest create() => AddCommentRequest._();
  static $pb.GeneratedMessage $_createMessage() => AddCommentRequest._();
  @$core.override
  AddCommentRequest createEmptyInstance() => AddCommentRequest._();
  @$core.pragma('dart2js:noInline')
  static AddCommentRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AddCommentRequest>(AddCommentRequest.$_createMessage);
  static AddCommentRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get postId => $_getSZ(0);
  @$pb.TagNumber(1)
  set postId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPostId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPostId() => $_clearField(1);

  /// As that of CreatePostRequest; comments and posts have their own.
  @$pb.TagNumber(2)
  $core.String get requestId => $_getSZ(1);
  @$pb.TagNumber(2)
  set requestId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRequestId() => $_has(1);
  @$pb.TagNumber(2)
  void clearRequestId() => $_clearField(2);

  /// 1 to 2,000 characters.
  @$pb.TagNumber(3)
  $core.String get text => $_getSZ(2);
  @$pb.TagNumber(3)
  set text($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasText() => $_has(2);
  @$pb.TagNumber(3)
  void clearText() => $_clearField(3);

  /// The comment of the post that it answers, or empty.
  @$pb.TagNumber(4)
  $core.String get replyTo => $_getSZ(3);
  @$pb.TagNumber(4)
  set replyTo($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasReplyTo() => $_has(3);
  @$pb.TagNumber(4)
  void clearReplyTo() => $_clearField(4);
}

class AddCommentResponse extends $pb.GeneratedMessage {
  factory AddCommentResponse({
    $0.Comment? comment,
    $core.bool? duplicate,
  }) {
    final result = AddCommentResponse._();
    if (comment != null) result.comment = comment;
    if (duplicate != null) result.duplicate = duplicate;
    return result;
  }

  AddCommentResponse._();

  factory AddCommentResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AddCommentResponse()..mergeFromBuffer(data, registry);
  factory AddCommentResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AddCommentResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'AddCommentResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: AddCommentResponse.$_createMessage)
    ..aOM<$0.Comment>(1, _omitFieldNames ? '' : 'comment', subBuilder: $0.Comment.$_createMessage)
    ..aOB(2, _omitFieldNames ? '' : 'duplicate')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddCommentResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddCommentResponse copyWith(void Function(AddCommentResponse) updates) =>
      super.copyWith((message) => updates(message as AddCommentResponse)) as AddCommentResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AddCommentResponse() / AddCommentResponse.new instead')
  static AddCommentResponse create() => AddCommentResponse._();
  static $pb.GeneratedMessage $_createMessage() => AddCommentResponse._();
  @$core.override
  AddCommentResponse createEmptyInstance() => AddCommentResponse._();
  @$core.pragma('dart2js:noInline')
  static AddCommentResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AddCommentResponse>(AddCommentResponse.$_createMessage);
  static AddCommentResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $0.Comment get comment => $_getN(0);
  @$pb.TagNumber(1)
  set comment($0.Comment value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasComment() => $_has(0);
  @$pb.TagNumber(1)
  void clearComment() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Comment ensureComment() => $_ensure(0);

  /// The request_id named an earlier comment, which is returned.
  @$pb.TagNumber(2)
  $core.bool get duplicate => $_getBF(1);
  @$pb.TagNumber(2)
  set duplicate($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDuplicate() => $_has(1);
  @$pb.TagNumber(2)
  void clearDuplicate() => $_clearField(2);
}

class ListCommentsRequest extends $pb.GeneratedMessage {
  factory ListCommentsRequest({
    $core.String? postId,
    $core.int? pageSize,
    $core.String? pageToken,
    $core.String? replyTo,
    $core.bool? topLevel,
  }) {
    final result = ListCommentsRequest._();
    if (postId != null) result.postId = postId;
    if (pageSize != null) result.pageSize = pageSize;
    if (pageToken != null) result.pageToken = pageToken;
    if (replyTo != null) result.replyTo = replyTo;
    if (topLevel != null) result.topLevel = topLevel;
    return result;
  }

  ListCommentsRequest._();

  factory ListCommentsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListCommentsRequest()..mergeFromBuffer(data, registry);
  factory ListCommentsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListCommentsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListCommentsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: ListCommentsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'postId')
    ..aI(2, _omitFieldNames ? '' : 'pageSize')
    ..aOS(3, _omitFieldNames ? '' : 'pageToken')
    ..aOS(4, _omitFieldNames ? '' : 'replyTo')
    ..aOB(5, _omitFieldNames ? '' : 'topLevel')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListCommentsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListCommentsRequest copyWith(void Function(ListCommentsRequest) updates) =>
      super.copyWith((message) => updates(message as ListCommentsRequest)) as ListCommentsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListCommentsRequest() / ListCommentsRequest.new instead')
  static ListCommentsRequest create() => ListCommentsRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListCommentsRequest._();
  @$core.override
  ListCommentsRequest createEmptyInstance() => ListCommentsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListCommentsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListCommentsRequest>(ListCommentsRequest.$_createMessage);
  static ListCommentsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get postId => $_getSZ(0);
  @$pb.TagNumber(1)
  set postId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPostId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPostId() => $_clearField(1);

  /// At most 100; zero is 20.
  @$pb.TagNumber(2)
  $core.int get pageSize => $_getIZ(1);
  @$pb.TagNumber(2)
  set pageSize($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPageSize() => $_has(1);
  @$pb.TagNumber(2)
  void clearPageSize() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get pageToken => $_getSZ(2);
  @$pb.TagNumber(3)
  set pageToken($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPageToken() => $_has(2);
  @$pb.TagNumber(3)
  void clearPageToken() => $_clearField(3);

  /// Only the replies to this comment, which may be deleted.
  @$pb.TagNumber(4)
  $core.String get replyTo => $_getSZ(3);
  @$pb.TagNumber(4)
  set replyTo($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasReplyTo() => $_has(3);
  @$pb.TagNumber(4)
  void clearReplyTo() => $_clearField(4);

  /// Only the comments that answer the post itself. Not with reply_to.
  @$pb.TagNumber(5)
  $core.bool get topLevel => $_getBF(4);
  @$pb.TagNumber(5)
  set topLevel($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTopLevel() => $_has(4);
  @$pb.TagNumber(5)
  void clearTopLevel() => $_clearField(5);
}

class ListCommentsResponse extends $pb.GeneratedMessage {
  factory ListCommentsResponse({
    $core.Iterable<$0.Comment>? comments,
    $core.String? nextPageToken,
  }) {
    final result = ListCommentsResponse._();
    if (comments != null) result.comments.addAll(comments);
    if (nextPageToken != null) result.nextPageToken = nextPageToken;
    return result;
  }

  ListCommentsResponse._();

  factory ListCommentsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListCommentsResponse()..mergeFromBuffer(data, registry);
  factory ListCommentsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListCommentsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListCommentsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: ListCommentsResponse.$_createMessage)
    ..pPM<$0.Comment>(1, _omitFieldNames ? '' : 'comments', subBuilder: $0.Comment.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'nextPageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListCommentsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListCommentsResponse copyWith(void Function(ListCommentsResponse) updates) =>
      super.copyWith((message) => updates(message as ListCommentsResponse)) as ListCommentsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListCommentsResponse() / ListCommentsResponse.new instead')
  static ListCommentsResponse create() => ListCommentsResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListCommentsResponse._();
  @$core.override
  ListCommentsResponse createEmptyInstance() => ListCommentsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListCommentsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListCommentsResponse>(ListCommentsResponse.$_createMessage);
  static ListCommentsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$0.Comment> get comments => $_getList(0);

  @$pb.TagNumber(2)
  $core.String get nextPageToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set nextPageToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNextPageToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearNextPageToken() => $_clearField(2);
}

class DeleteCommentRequest extends $pb.GeneratedMessage {
  factory DeleteCommentRequest({
    $core.String? postId,
    $core.String? id,
  }) {
    final result = DeleteCommentRequest._();
    if (postId != null) result.postId = postId;
    if (id != null) result.id = id;
    return result;
  }

  DeleteCommentRequest._();

  factory DeleteCommentRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteCommentRequest()..mergeFromBuffer(data, registry);
  factory DeleteCommentRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteCommentRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'DeleteCommentRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: DeleteCommentRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'postId')
    ..aOS(2, _omitFieldNames ? '' : 'id')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteCommentRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteCommentRequest copyWith(void Function(DeleteCommentRequest) updates) =>
      super.copyWith((message) => updates(message as DeleteCommentRequest)) as DeleteCommentRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DeleteCommentRequest() / DeleteCommentRequest.new instead')
  static DeleteCommentRequest create() => DeleteCommentRequest._();
  static $pb.GeneratedMessage $_createMessage() => DeleteCommentRequest._();
  @$core.override
  DeleteCommentRequest createEmptyInstance() => DeleteCommentRequest._();
  @$core.pragma('dart2js:noInline')
  static DeleteCommentRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteCommentRequest>(DeleteCommentRequest.$_createMessage);
  static DeleteCommentRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get postId => $_getSZ(0);
  @$pb.TagNumber(1)
  set postId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPostId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPostId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get id => $_getSZ(1);
  @$pb.TagNumber(2)
  set id($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasId() => $_has(1);
  @$pb.TagNumber(2)
  void clearId() => $_clearField(2);
}

class DeleteCommentResponse extends $pb.GeneratedMessage {
  factory DeleteCommentResponse() => DeleteCommentResponse._();

  DeleteCommentResponse._();

  factory DeleteCommentResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteCommentResponse()..mergeFromBuffer(data, registry);
  factory DeleteCommentResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteCommentResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteCommentResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: DeleteCommentResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteCommentResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteCommentResponse copyWith(void Function(DeleteCommentResponse) updates) =>
      super.copyWith((message) => updates(message as DeleteCommentResponse))
          as DeleteCommentResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DeleteCommentResponse() / DeleteCommentResponse.new instead')
  static DeleteCommentResponse create() => DeleteCommentResponse._();
  static $pb.GeneratedMessage $_createMessage() => DeleteCommentResponse._();
  @$core.override
  DeleteCommentResponse createEmptyInstance() => DeleteCommentResponse._();
  @$core.pragma('dart2js:noInline')
  static DeleteCommentResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DeleteCommentResponse>(
          DeleteCommentResponse.$_createMessage);
  static DeleteCommentResponse? _defaultInstance;
}

class ReportPostRequest extends $pb.GeneratedMessage {
  factory ReportPostRequest({
    $core.String? postId,
    $core.String? kind,
    $core.String? note,
  }) {
    final result = ReportPostRequest._();
    if (postId != null) result.postId = postId;
    if (kind != null) result.kind = kind;
    if (note != null) result.note = note;
    return result;
  }

  ReportPostRequest._();

  factory ReportPostRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReportPostRequest()..mergeFromBuffer(data, registry);
  factory ReportPostRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReportPostRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ReportPostRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: ReportPostRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'postId')
    ..aOS(2, _omitFieldNames ? '' : 'kind')
    ..aOS(3, _omitFieldNames ? '' : 'note')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReportPostRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReportPostRequest copyWith(void Function(ReportPostRequest) updates) =>
      super.copyWith((message) => updates(message as ReportPostRequest)) as ReportPostRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ReportPostRequest() / ReportPostRequest.new instead')
  static ReportPostRequest create() => ReportPostRequest._();
  static $pb.GeneratedMessage $_createMessage() => ReportPostRequest._();
  @$core.override
  ReportPostRequest createEmptyInstance() => ReportPostRequest._();
  @$core.pragma('dart2js:noInline')
  static ReportPostRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReportPostRequest>(ReportPostRequest.$_createMessage);
  static ReportPostRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get postId => $_getSZ(0);
  @$pb.TagNumber(1)
  set postId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPostId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPostId() => $_clearField(1);

  /// One of the kinds in the app's configuration, such as spam.
  @$pb.TagNumber(2)
  $core.String get kind => $_getSZ(1);
  @$pb.TagNumber(2)
  set kind($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearKind() => $_clearField(2);

  /// What the caller adds: at most 500 characters, or nothing.
  @$pb.TagNumber(3)
  $core.String get note => $_getSZ(2);
  @$pb.TagNumber(3)
  set note($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasNote() => $_has(2);
  @$pb.TagNumber(3)
  void clearNote() => $_clearField(3);
}

class ReportPostResponse extends $pb.GeneratedMessage {
  factory ReportPostResponse({
    $0.Report? report,
    $core.bool? duplicate,
  }) {
    final result = ReportPostResponse._();
    if (report != null) result.report = report;
    if (duplicate != null) result.duplicate = duplicate;
    return result;
  }

  ReportPostResponse._();

  factory ReportPostResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReportPostResponse()..mergeFromBuffer(data, registry);
  factory ReportPostResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReportPostResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ReportPostResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: ReportPostResponse.$_createMessage)
    ..aOM<$0.Report>(1, _omitFieldNames ? '' : 'report', subBuilder: $0.Report.$_createMessage)
    ..aOB(2, _omitFieldNames ? '' : 'duplicate')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReportPostResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReportPostResponse copyWith(void Function(ReportPostResponse) updates) =>
      super.copyWith((message) => updates(message as ReportPostResponse)) as ReportPostResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ReportPostResponse() / ReportPostResponse.new instead')
  static ReportPostResponse create() => ReportPostResponse._();
  static $pb.GeneratedMessage $_createMessage() => ReportPostResponse._();
  @$core.override
  ReportPostResponse createEmptyInstance() => ReportPostResponse._();
  @$core.pragma('dart2js:noInline')
  static ReportPostResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReportPostResponse>(ReportPostResponse.$_createMessage);
  static ReportPostResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $0.Report get report => $_getN(0);
  @$pb.TagNumber(1)
  set report($0.Report value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasReport() => $_has(0);
  @$pb.TagNumber(1)
  void clearReport() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Report ensureReport() => $_ensure(0);

  /// The caller had reported it, and that report, which is returned, is
  /// still open.
  @$pb.TagNumber(2)
  $core.bool get duplicate => $_getBF(1);
  @$pb.TagNumber(2)
  set duplicate($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDuplicate() => $_has(1);
  @$pb.TagNumber(2)
  void clearDuplicate() => $_clearField(2);
}

class ReportCommentRequest extends $pb.GeneratedMessage {
  factory ReportCommentRequest({
    $core.String? postId,
    $core.String? id,
    $core.String? kind,
    $core.String? note,
  }) {
    final result = ReportCommentRequest._();
    if (postId != null) result.postId = postId;
    if (id != null) result.id = id;
    if (kind != null) result.kind = kind;
    if (note != null) result.note = note;
    return result;
  }

  ReportCommentRequest._();

  factory ReportCommentRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReportCommentRequest()..mergeFromBuffer(data, registry);
  factory ReportCommentRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReportCommentRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ReportCommentRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: ReportCommentRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'postId')
    ..aOS(2, _omitFieldNames ? '' : 'id')
    ..aOS(3, _omitFieldNames ? '' : 'kind')
    ..aOS(4, _omitFieldNames ? '' : 'note')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReportCommentRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReportCommentRequest copyWith(void Function(ReportCommentRequest) updates) =>
      super.copyWith((message) => updates(message as ReportCommentRequest)) as ReportCommentRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ReportCommentRequest() / ReportCommentRequest.new instead')
  static ReportCommentRequest create() => ReportCommentRequest._();
  static $pb.GeneratedMessage $_createMessage() => ReportCommentRequest._();
  @$core.override
  ReportCommentRequest createEmptyInstance() => ReportCommentRequest._();
  @$core.pragma('dart2js:noInline')
  static ReportCommentRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReportCommentRequest>(ReportCommentRequest.$_createMessage);
  static ReportCommentRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get postId => $_getSZ(0);
  @$pb.TagNumber(1)
  set postId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPostId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPostId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get id => $_getSZ(1);
  @$pb.TagNumber(2)
  set id($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasId() => $_has(1);
  @$pb.TagNumber(2)
  void clearId() => $_clearField(2);

  /// As those of ReportPostRequest.
  @$pb.TagNumber(3)
  $core.String get kind => $_getSZ(2);
  @$pb.TagNumber(3)
  set kind($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasKind() => $_has(2);
  @$pb.TagNumber(3)
  void clearKind() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get note => $_getSZ(3);
  @$pb.TagNumber(4)
  set note($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasNote() => $_has(3);
  @$pb.TagNumber(4)
  void clearNote() => $_clearField(4);
}

class ReportCommentResponse extends $pb.GeneratedMessage {
  factory ReportCommentResponse({
    $0.Report? report,
    $core.bool? duplicate,
  }) {
    final result = ReportCommentResponse._();
    if (report != null) result.report = report;
    if (duplicate != null) result.duplicate = duplicate;
    return result;
  }

  ReportCommentResponse._();

  factory ReportCommentResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReportCommentResponse()..mergeFromBuffer(data, registry);
  factory ReportCommentResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReportCommentResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReportCommentResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: ReportCommentResponse.$_createMessage)
    ..aOM<$0.Report>(1, _omitFieldNames ? '' : 'report', subBuilder: $0.Report.$_createMessage)
    ..aOB(2, _omitFieldNames ? '' : 'duplicate')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReportCommentResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReportCommentResponse copyWith(void Function(ReportCommentResponse) updates) =>
      super.copyWith((message) => updates(message as ReportCommentResponse))
          as ReportCommentResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ReportCommentResponse() / ReportCommentResponse.new instead')
  static ReportCommentResponse create() => ReportCommentResponse._();
  static $pb.GeneratedMessage $_createMessage() => ReportCommentResponse._();
  @$core.override
  ReportCommentResponse createEmptyInstance() => ReportCommentResponse._();
  @$core.pragma('dart2js:noInline')
  static ReportCommentResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ReportCommentResponse>(
          ReportCommentResponse.$_createMessage);
  static ReportCommentResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $0.Report get report => $_getN(0);
  @$pb.TagNumber(1)
  set report($0.Report value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasReport() => $_has(0);
  @$pb.TagNumber(1)
  void clearReport() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Report ensureReport() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.bool get duplicate => $_getBF(1);
  @$pb.TagNumber(2)
  set duplicate($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDuplicate() => $_has(1);
  @$pb.TagNumber(2)
  void clearDuplicate() => $_clearField(2);
}

class SubscribeRequest extends $pb.GeneratedMessage {
  factory SubscribeRequest({
    $core.String? userId,
  }) {
    final result = SubscribeRequest._();
    if (userId != null) result.userId = userId;
    return result;
  }

  SubscribeRequest._();

  factory SubscribeRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubscribeRequest()..mergeFromBuffer(data, registry);
  factory SubscribeRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubscribeRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SubscribeRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: SubscribeRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'userId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubscribeRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubscribeRequest copyWith(void Function(SubscribeRequest) updates) =>
      super.copyWith((message) => updates(message as SubscribeRequest)) as SubscribeRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SubscribeRequest() / SubscribeRequest.new instead')
  static SubscribeRequest create() => SubscribeRequest._();
  static $pb.GeneratedMessage $_createMessage() => SubscribeRequest._();
  @$core.override
  SubscribeRequest createEmptyInstance() => SubscribeRequest._();
  @$core.pragma('dart2js:noInline')
  static SubscribeRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SubscribeRequest>(SubscribeRequest.$_createMessage);
  static SubscribeRequest? _defaultInstance;

  /// The author.
  @$pb.TagNumber(1)
  $core.String get userId => $_getSZ(0);
  @$pb.TagNumber(1)
  set userId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUserId() => $_has(0);
  @$pb.TagNumber(1)
  void clearUserId() => $_clearField(1);
}

class UnsubscribeRequest extends $pb.GeneratedMessage {
  factory UnsubscribeRequest({
    $core.String? userId,
  }) {
    final result = UnsubscribeRequest._();
    if (userId != null) result.userId = userId;
    return result;
  }

  UnsubscribeRequest._();

  factory UnsubscribeRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UnsubscribeRequest()..mergeFromBuffer(data, registry);
  factory UnsubscribeRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UnsubscribeRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'UnsubscribeRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: UnsubscribeRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'userId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnsubscribeRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnsubscribeRequest copyWith(void Function(UnsubscribeRequest) updates) =>
      super.copyWith((message) => updates(message as UnsubscribeRequest)) as UnsubscribeRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UnsubscribeRequest() / UnsubscribeRequest.new instead')
  static UnsubscribeRequest create() => UnsubscribeRequest._();
  static $pb.GeneratedMessage $_createMessage() => UnsubscribeRequest._();
  @$core.override
  UnsubscribeRequest createEmptyInstance() => UnsubscribeRequest._();
  @$core.pragma('dart2js:noInline')
  static UnsubscribeRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UnsubscribeRequest>(UnsubscribeRequest.$_createMessage);
  static UnsubscribeRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get userId => $_getSZ(0);
  @$pb.TagNumber(1)
  set userId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUserId() => $_has(0);
  @$pb.TagNumber(1)
  void clearUserId() => $_clearField(1);
}

class UnsubscribeResponse extends $pb.GeneratedMessage {
  factory UnsubscribeResponse() => UnsubscribeResponse._();

  UnsubscribeResponse._();

  factory UnsubscribeResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UnsubscribeResponse()..mergeFromBuffer(data, registry);
  factory UnsubscribeResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UnsubscribeResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'UnsubscribeResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: UnsubscribeResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnsubscribeResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnsubscribeResponse copyWith(void Function(UnsubscribeResponse) updates) =>
      super.copyWith((message) => updates(message as UnsubscribeResponse)) as UnsubscribeResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UnsubscribeResponse() / UnsubscribeResponse.new instead')
  static UnsubscribeResponse create() => UnsubscribeResponse._();
  static $pb.GeneratedMessage $_createMessage() => UnsubscribeResponse._();
  @$core.override
  UnsubscribeResponse createEmptyInstance() => UnsubscribeResponse._();
  @$core.pragma('dart2js:noInline')
  static UnsubscribeResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UnsubscribeResponse>(UnsubscribeResponse.$_createMessage);
  static UnsubscribeResponse? _defaultInstance;
}

class ListSubscriptionsRequest extends $pb.GeneratedMessage {
  factory ListSubscriptionsRequest({
    $core.int? pageSize,
    $core.String? pageToken,
  }) {
    final result = ListSubscriptionsRequest._();
    if (pageSize != null) result.pageSize = pageSize;
    if (pageToken != null) result.pageToken = pageToken;
    return result;
  }

  ListSubscriptionsRequest._();

  factory ListSubscriptionsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListSubscriptionsRequest()..mergeFromBuffer(data, registry);
  factory ListSubscriptionsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListSubscriptionsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListSubscriptionsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: ListSubscriptionsRequest.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'pageSize')
    ..aOS(2, _omitFieldNames ? '' : 'pageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListSubscriptionsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListSubscriptionsRequest copyWith(void Function(ListSubscriptionsRequest) updates) =>
      super.copyWith((message) => updates(message as ListSubscriptionsRequest))
          as ListSubscriptionsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListSubscriptionsRequest() / ListSubscriptionsRequest.new instead')
  static ListSubscriptionsRequest create() => ListSubscriptionsRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListSubscriptionsRequest._();
  @$core.override
  ListSubscriptionsRequest createEmptyInstance() => ListSubscriptionsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListSubscriptionsRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListSubscriptionsRequest>(
          ListSubscriptionsRequest.$_createMessage);
  static ListSubscriptionsRequest? _defaultInstance;

  /// At most 100; zero is 20.
  @$pb.TagNumber(1)
  $core.int get pageSize => $_getIZ(0);
  @$pb.TagNumber(1)
  set pageSize($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPageSize() => $_has(0);
  @$pb.TagNumber(1)
  void clearPageSize() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get pageToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set pageToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPageToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearPageToken() => $_clearField(2);
}

class ListSubscriptionsResponse extends $pb.GeneratedMessage {
  factory ListSubscriptionsResponse({
    $core.Iterable<$0.Subscription>? subscriptions,
    $core.String? nextPageToken,
  }) {
    final result = ListSubscriptionsResponse._();
    if (subscriptions != null) result.subscriptions.addAll(subscriptions);
    if (nextPageToken != null) result.nextPageToken = nextPageToken;
    return result;
  }

  ListSubscriptionsResponse._();

  factory ListSubscriptionsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListSubscriptionsResponse()..mergeFromBuffer(data, registry);
  factory ListSubscriptionsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListSubscriptionsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListSubscriptionsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: ListSubscriptionsResponse.$_createMessage)
    ..pPM<$0.Subscription>(1, _omitFieldNames ? '' : 'subscriptions',
        subBuilder: $0.Subscription.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'nextPageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListSubscriptionsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListSubscriptionsResponse copyWith(void Function(ListSubscriptionsResponse) updates) =>
      super.copyWith((message) => updates(message as ListSubscriptionsResponse))
          as ListSubscriptionsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListSubscriptionsResponse() / ListSubscriptionsResponse.new instead')
  static ListSubscriptionsResponse create() => ListSubscriptionsResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListSubscriptionsResponse._();
  @$core.override
  ListSubscriptionsResponse createEmptyInstance() => ListSubscriptionsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListSubscriptionsResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListSubscriptionsResponse>(
          ListSubscriptionsResponse.$_createMessage);
  static ListSubscriptionsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$0.Subscription> get subscriptions => $_getList(0);

  @$pb.TagNumber(2)
  $core.String get nextPageToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set nextPageToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNextPageToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearNextPageToken() => $_clearField(2);
}

class ListSubscribersRequest extends $pb.GeneratedMessage {
  factory ListSubscribersRequest({
    $core.int? pageSize,
    $core.String? pageToken,
  }) {
    final result = ListSubscribersRequest._();
    if (pageSize != null) result.pageSize = pageSize;
    if (pageToken != null) result.pageToken = pageToken;
    return result;
  }

  ListSubscribersRequest._();

  factory ListSubscribersRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListSubscribersRequest()..mergeFromBuffer(data, registry);
  factory ListSubscribersRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListSubscribersRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListSubscribersRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: ListSubscribersRequest.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'pageSize')
    ..aOS(2, _omitFieldNames ? '' : 'pageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListSubscribersRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListSubscribersRequest copyWith(void Function(ListSubscribersRequest) updates) =>
      super.copyWith((message) => updates(message as ListSubscribersRequest))
          as ListSubscribersRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListSubscribersRequest() / ListSubscribersRequest.new instead')
  static ListSubscribersRequest create() => ListSubscribersRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListSubscribersRequest._();
  @$core.override
  ListSubscribersRequest createEmptyInstance() => ListSubscribersRequest._();
  @$core.pragma('dart2js:noInline')
  static ListSubscribersRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListSubscribersRequest>(
          ListSubscribersRequest.$_createMessage);
  static ListSubscribersRequest? _defaultInstance;

  /// At most 100; zero is 20.
  @$pb.TagNumber(1)
  $core.int get pageSize => $_getIZ(0);
  @$pb.TagNumber(1)
  set pageSize($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPageSize() => $_has(0);
  @$pb.TagNumber(1)
  void clearPageSize() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get pageToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set pageToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPageToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearPageToken() => $_clearField(2);
}

class ListSubscribersResponse extends $pb.GeneratedMessage {
  factory ListSubscribersResponse({
    $core.Iterable<$0.Subscription>? subscribers,
    $core.String? nextPageToken,
  }) {
    final result = ListSubscribersResponse._();
    if (subscribers != null) result.subscribers.addAll(subscribers);
    if (nextPageToken != null) result.nextPageToken = nextPageToken;
    return result;
  }

  ListSubscribersResponse._();

  factory ListSubscribersResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListSubscribersResponse()..mergeFromBuffer(data, registry);
  factory ListSubscribersResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListSubscribersResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListSubscribersResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: ListSubscribersResponse.$_createMessage)
    ..pPM<$0.Subscription>(1, _omitFieldNames ? '' : 'subscribers',
        subBuilder: $0.Subscription.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'nextPageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListSubscribersResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListSubscribersResponse copyWith(void Function(ListSubscribersResponse) updates) =>
      super.copyWith((message) => updates(message as ListSubscribersResponse))
          as ListSubscribersResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListSubscribersResponse() / ListSubscribersResponse.new instead')
  static ListSubscribersResponse create() => ListSubscribersResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListSubscribersResponse._();
  @$core.override
  ListSubscribersResponse createEmptyInstance() => ListSubscribersResponse._();
  @$core.pragma('dart2js:noInline')
  static ListSubscribersResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListSubscribersResponse>(
          ListSubscribersResponse.$_createMessage);
  static ListSubscribersResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$0.Subscription> get subscribers => $_getList(0);

  @$pb.TagNumber(2)
  $core.String get nextPageToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set nextPageToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNextPageToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearNextPageToken() => $_clearField(2);
}

class GetPersonRequest extends $pb.GeneratedMessage {
  factory GetPersonRequest({
    $core.String? userId,
  }) {
    final result = GetPersonRequest._();
    if (userId != null) result.userId = userId;
    return result;
  }

  GetPersonRequest._();

  factory GetPersonRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetPersonRequest()..mergeFromBuffer(data, registry);
  factory GetPersonRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetPersonRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'GetPersonRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: GetPersonRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'userId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPersonRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPersonRequest copyWith(void Function(GetPersonRequest) updates) =>
      super.copyWith((message) => updates(message as GetPersonRequest)) as GetPersonRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetPersonRequest() / GetPersonRequest.new instead')
  static GetPersonRequest create() => GetPersonRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetPersonRequest._();
  @$core.override
  GetPersonRequest createEmptyInstance() => GetPersonRequest._();
  @$core.pragma('dart2js:noInline')
  static GetPersonRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetPersonRequest>(GetPersonRequest.$_createMessage);
  static GetPersonRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get userId => $_getSZ(0);
  @$pb.TagNumber(1)
  set userId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUserId() => $_has(0);
  @$pb.TagNumber(1)
  void clearUserId() => $_clearField(1);
}

/// FeedService is murmur's API for signed-in users, and for machines where
/// the app lets them. Call it with Authorization: Bearer <ward access token>,
/// or through a gateway that signs the caller's identity. An app's backend
/// may call it as one of its users, with one of the app's keys and the user
/// in the Murmur-User-Id header: it then sees and may do what they may.
///
/// What a caller may not see is MURMUR_NOT_FOUND in every call, as if it were
/// not there. Two users whom the backend hides from each other see nothing of
/// each other.
class FeedServiceApi {
  final $pb.RpcClient _client;

  FeedServiceApi(this._client);

  /// CreatePost publishes a post of the caller's. The same request_id again
  /// returns the first post.
  $async.Future<CreatePostResponse> createPost($pb.ClientContext? ctx, CreatePostRequest request) =>
      _client.invoke<CreatePostResponse>(
          ctx, 'FeedService', 'CreatePost', request, CreatePostResponse());

  /// GetPost returns a post.
  $async.Future<$0.Post> getPost($pb.ClientContext? ctx, GetPostRequest request) =>
      _client.invoke<$0.Post>(ctx, 'FeedService', 'GetPost', request, $0.Post());

  /// ListPosts lists posts that the caller may see, the newest first. Without
  /// a filter it lists all of them.
  $async.Future<ListPostsResponse> listPosts($pb.ClientContext? ctx, ListPostsRequest request) =>
      _client.invoke<ListPostsResponse>(
          ctx, 'FeedService', 'ListPosts', request, ListPostsResponse());

  /// DeletePost deletes a post of the caller's, with its comments and
  /// reactions. Deleting it again changes nothing.
  $async.Future<DeletePostResponse> deletePost($pb.ClientContext? ctx, DeletePostRequest request) =>
      _client.invoke<DeletePostResponse>(
          ctx, 'FeedService', 'DeletePost', request, DeletePostResponse());

  /// AddReaction sets one of the app's reactions on a post for the caller.
  /// Setting it again changes nothing.
  $async.Future<$0.ReactionSummary> addReaction(
          $pb.ClientContext? ctx, AddReactionRequest request) =>
      _client.invoke<$0.ReactionSummary>(
          ctx, 'FeedService', 'AddReaction', request, $0.ReactionSummary());

  /// RemoveReaction takes the caller's reaction back.
  $async.Future<$0.ReactionSummary> removeReaction(
          $pb.ClientContext? ctx, RemoveReactionRequest request) =>
      _client.invoke<$0.ReactionSummary>(
          ctx, 'FeedService', 'RemoveReaction', request, $0.ReactionSummary());

  /// ListReactions lists who has a public reaction on a post, the latest
  /// first.
  $async.Future<ListReactionsResponse> listReactions(
          $pb.ClientContext? ctx, ListReactionsRequest request) =>
      _client.invoke<ListReactionsResponse>(
          ctx, 'FeedService', 'ListReactions', request, ListReactionsResponse());

  /// AddComment comments on a post, or replies to a comment of it. The same
  /// request_id again returns the first comment.
  $async.Future<AddCommentResponse> addComment($pb.ClientContext? ctx, AddCommentRequest request) =>
      _client.invoke<AddCommentResponse>(
          ctx, 'FeedService', 'AddComment', request, AddCommentResponse());

  /// ListComments lists a post's comments, the oldest first.
  $async.Future<ListCommentsResponse> listComments(
          $pb.ClientContext? ctx, ListCommentsRequest request) =>
      _client.invoke<ListCommentsResponse>(
          ctx, 'FeedService', 'ListComments', request, ListCommentsResponse());

  /// DeleteComment deletes a comment of the caller's, or on a post of
  /// theirs. The replies to it stay.
  $async.Future<DeleteCommentResponse> deleteComment(
          $pb.ClientContext? ctx, DeleteCommentRequest request) =>
      _client.invoke<DeleteCommentResponse>(
          ctx, 'FeedService', 'DeleteComment', request, DeleteCommentResponse());

  /// ReportPost tells the operators that something is wrong with a post that
  /// the caller may see. It needs reports in the app's configuration, and
  /// fails with MURMUR_REPORTS_OFF otherwise. Reporting it again while the
  /// first report is open returns that one.
  $async.Future<ReportPostResponse> reportPost($pb.ClientContext? ctx, ReportPostRequest request) =>
      _client.invoke<ReportPostResponse>(
          ctx, 'FeedService', 'ReportPost', request, ReportPostResponse());

  /// ReportComment reports a comment, as ReportPost does a post.
  $async.Future<ReportCommentResponse> reportComment(
          $pb.ClientContext? ctx, ReportCommentRequest request) =>
      _client.invoke<ReportCommentResponse>(
          ctx, 'FeedService', 'ReportComment', request, ReportCommentResponse());

  /// Subscribe adds an author to those whose posts the caller's following
  /// list holds. It needs subscriptions = "users" in the app's
  /// configuration, and fails with MURMUR_SUBSCRIPTIONS_BY_BACKEND
  /// otherwise.
  $async.Future<$0.Subscription> subscribe($pb.ClientContext? ctx, SubscribeRequest request) =>
      _client.invoke<$0.Subscription>(ctx, 'FeedService', 'Subscribe', request, $0.Subscription());

  /// Unsubscribe ends it.
  $async.Future<UnsubscribeResponse> unsubscribe(
          $pb.ClientContext? ctx, UnsubscribeRequest request) =>
      _client.invoke<UnsubscribeResponse>(
          ctx, 'FeedService', 'Unsubscribe', request, UnsubscribeResponse());

  /// ListSubscriptions lists whom the caller subscribes to, the latest first.
  $async.Future<ListSubscriptionsResponse> listSubscriptions(
          $pb.ClientContext? ctx, ListSubscriptionsRequest request) =>
      _client.invoke<ListSubscriptionsResponse>(
          ctx, 'FeedService', 'ListSubscriptions', request, ListSubscriptionsResponse());

  /// ListSubscribers lists who subscribes to the caller, the latest first.
  $async.Future<ListSubscribersResponse> listSubscribers(
          $pb.ClientContext? ctx, ListSubscribersRequest request) =>
      _client.invoke<ListSubscribersResponse>(
          ctx, 'FeedService', 'ListSubscribers', request, ListSubscribersResponse());

  /// GetPerson returns a user's counts. Of someone the caller is hidden from,
  /// and of someone murmur never heard of, they are all zero.
  $async.Future<$0.Person> getPerson($pb.ClientContext? ctx, GetPersonRequest request) =>
      _client.invoke<$0.Person>(ctx, 'FeedService', 'GetPerson', request, $0.Person());
}

const $core.bool _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
