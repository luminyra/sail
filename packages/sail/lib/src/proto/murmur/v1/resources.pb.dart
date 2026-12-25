// This is a generated file - do not edit.
//
// Generated from murmur/v1/resources.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;
import 'package:protobuf/well_known_types/google/protobuf/timestamp.pb.dart' as $0;

import 'resources.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'resources.pbenum.dart';

/// Attachment names a file that a post shows, such as one in crate. murmur
/// never opens it.
class Attachment extends $pb.GeneratedMessage {
  factory Attachment({
    $core.String? key,
    $core.String? contentType,
  }) {
    final result = Attachment._();
    if (key != null) result.key = key;
    if (contentType != null) result.contentType = contentType;
    return result;
  }

  Attachment._();

  factory Attachment.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Attachment()..mergeFromBuffer(data, registry);
  factory Attachment.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Attachment()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Attachment',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: Attachment.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'key')
    ..aOS(2, _omitFieldNames ? '' : 'contentType')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Attachment clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Attachment copyWith(void Function(Attachment) updates) =>
      super.copyWith((message) => updates(message as Attachment)) as Attachment;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Attachment() / Attachment.new instead')
  static Attachment create() => Attachment._();
  static $pb.GeneratedMessage $_createMessage() => Attachment._();
  @$core.override
  Attachment createEmptyInstance() => Attachment._();
  @$core.pragma('dart2js:noInline')
  static Attachment getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Attachment>(Attachment.$_createMessage);
  static Attachment? _defaultInstance;

  /// The key by which the app finds the file: 1 to 512 bytes of printable
  /// ASCII without spaces.
  @$pb.TagNumber(1)
  $core.String get key => $_getSZ(0);
  @$pb.TagNumber(1)
  set key($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearKey() => $_clearField(1);

  /// Its media type, such as image/webp.
  @$pb.TagNumber(2)
  $core.String get contentType => $_getSZ(1);
  @$pb.TagNumber(2)
  set contentType($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasContentType() => $_has(1);
  @$pb.TagNumber(2)
  void clearContentType() => $_clearField(2);
}

/// Ref points to something outside murmur that a post is about. murmur does
/// not look it up: a client that does not know the kind shows the title.
class Ref extends $pb.GeneratedMessage {
  factory Ref({
    $core.String? kind,
    $core.String? id,
    $core.String? title,
  }) {
    final result = Ref._();
    if (kind != null) result.kind = kind;
    if (id != null) result.id = id;
    if (title != null) result.title = title;
    return result;
  }

  Ref._();

  factory Ref.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Ref()..mergeFromBuffer(data, registry);
  factory Ref.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Ref()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Ref',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: Ref.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'kind')
    ..aOS(2, _omitFieldNames ? '' : 'id')
    ..aOS(3, _omitFieldNames ? '' : 'title')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Ref clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Ref copyWith(void Function(Ref) updates) =>
      super.copyWith((message) => updates(message as Ref)) as Ref;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Ref() / Ref.new instead')
  static Ref create() => Ref._();
  static $pb.GeneratedMessage $_createMessage() => Ref._();
  @$core.override
  Ref createEmptyInstance() => Ref._();
  @$core.pragma('dart2js:noInline')
  static Ref getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Ref>(Ref.$_createMessage);
  static Ref? _defaultInstance;

  /// What it is, in lower snake case, such as event: at most 40 bytes.
  @$pb.TagNumber(1)
  $core.String get kind => $_getSZ(0);
  @$pb.TagNumber(1)
  set kind($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasKind() => $_has(0);
  @$pb.TagNumber(1)
  void clearKind() => $_clearField(1);

  /// At most 128 bytes of printable ASCII without spaces.
  @$pb.TagNumber(2)
  $core.String get id => $_getSZ(1);
  @$pb.TagNumber(2)
  set id($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasId() => $_has(1);
  @$pb.TagNumber(2)
  void clearId() => $_clearField(2);

  /// At most 200 characters.
  @$pb.TagNumber(3)
  $core.String get title => $_getSZ(2);
  @$pb.TagNumber(3)
  set title($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTitle() => $_has(2);
  @$pb.TagNumber(3)
  void clearTitle() => $_clearField(3);
}

/// PostContent is what a post says. It never changes once posted.
class PostContent extends $pb.GeneratedMessage {
  factory PostContent({
    $core.String? text,
    $core.Iterable<Attachment>? attachments,
    $core.Iterable<$core.String>? tags,
    $core.String? place,
    $core.Iterable<Ref>? refs,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? attributes,
    Visibility? visibility,
    $core.Iterable<$core.String>? audiences,
  }) {
    final result = PostContent._();
    if (text != null) result.text = text;
    if (attachments != null) result.attachments.addAll(attachments);
    if (tags != null) result.tags.addAll(tags);
    if (place != null) result.place = place;
    if (refs != null) result.refs.addAll(refs);
    if (attributes != null) result.attributes.addEntries(attributes);
    if (visibility != null) result.visibility = visibility;
    if (audiences != null) result.audiences.addAll(audiences);
    return result;
  }

  PostContent._();

  factory PostContent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PostContent()..mergeFromBuffer(data, registry);
  factory PostContent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PostContent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'PostContent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: PostContent.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'text')
    ..pPM<Attachment>(2, _omitFieldNames ? '' : 'attachments',
        subBuilder: Attachment.$_createMessage)
    ..pPS(3, _omitFieldNames ? '' : 'tags')
    ..aOS(4, _omitFieldNames ? '' : 'place')
    ..pPM<Ref>(5, _omitFieldNames ? '' : 'refs', subBuilder: Ref.$_createMessage)
    ..m<$core.String, $core.String>(6, _omitFieldNames ? '' : 'attributes',
        entryClassName: 'PostContent.AttributesEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('murmur.v1'))
    ..aE<Visibility>(7, _omitFieldNames ? '' : 'visibility', enumValues: Visibility.values)
    ..pPS(8, _omitFieldNames ? '' : 'audiences')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PostContent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PostContent copyWith(void Function(PostContent) updates) =>
      super.copyWith((message) => updates(message as PostContent)) as PostContent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PostContent() / PostContent.new instead')
  static PostContent create() => PostContent._();
  static $pb.GeneratedMessage $_createMessage() => PostContent._();
  @$core.override
  PostContent createEmptyInstance() => PostContent._();
  @$core.pragma('dart2js:noInline')
  static PostContent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PostContent>(PostContent.$_createMessage);
  static PostContent? _defaultInstance;

  /// At most 10,000 characters. A post has a text, an attachment or a ref.
  @$pb.TagNumber(1)
  $core.String get text => $_getSZ(0);
  @$pb.TagNumber(1)
  set text($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasText() => $_has(0);
  @$pb.TagNumber(1)
  void clearText() => $_clearField(1);

  /// At most 20, each key once.
  @$pb.TagNumber(2)
  $pb.PbList<Attachment> get attachments => $_getList(1);

  /// At most 10, of at most 50 characters. They are kept, and compared,
  /// without '#', spaces and case.
  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get tags => $_getList(2);

  /// Where it is about, in the author's words: at most 100 characters.
  @$pb.TagNumber(4)
  $core.String get place => $_getSZ(3);
  @$pb.TagNumber(4)
  set place($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPlace() => $_has(3);
  @$pb.TagNumber(4)
  void clearPlace() => $_clearField(4);

  /// At most 10.
  @$pb.TagNumber(5)
  $pb.PbList<Ref> get refs => $_getList(4);

  /// Small strings of the app's own, as whoever posted gave them: at most 16.
  /// Keys are 1 to 64 letters, digits, '_', '-', '.' and ':'; values at most
  /// 512 bytes.
  @$pb.TagNumber(6)
  $pb.PbMap<$core.String, $core.String> get attributes => $_getMap(5);

  @$pb.TagNumber(7)
  Visibility get visibility => $_getN(6);
  @$pb.TagNumber(7)
  set visibility(Visibility value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasVisibility() => $_has(6);
  @$pb.TagNumber(7)
  void clearVisibility() => $_clearField(7);

  /// The names of the audiences, 1 to 5, with VISIBILITY_AUDIENCES, and none
  /// otherwise. In a post that is read, those of them that the caller is a
  /// member of; its author and the backend get them all.
  @$pb.TagNumber(8)
  $pb.PbList<$core.String> get audiences => $_getList(7);
}

/// Post is a post as the caller sees it.
class Post extends $pb.GeneratedMessage {
  factory Post({
    $core.String? id,
    $core.String? author,
    PostContent? content,
    $core.Iterable<ReactionSummary>? reactions,
    $fixnum.Int64? commentCount,
    $0.Timestamp? createTime,
  }) {
    final result = Post._();
    if (id != null) result.id = id;
    if (author != null) result.author = author;
    if (content != null) result.content = content;
    if (reactions != null) result.reactions.addAll(reactions);
    if (commentCount != null) result.commentCount = commentCount;
    if (createTime != null) result.createTime = createTime;
    return result;
  }

  Post._();

  factory Post.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Post()..mergeFromBuffer(data, registry);
  factory Post.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Post()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Post',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: Post.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'author')
    ..aOM<PostContent>(3, _omitFieldNames ? '' : 'content', subBuilder: PostContent.$_createMessage)
    ..pPM<ReactionSummary>(4, _omitFieldNames ? '' : 'reactions',
        subBuilder: ReactionSummary.$_createMessage)
    ..aInt64(5, _omitFieldNames ? '' : 'commentCount')
    ..aOM<$0.Timestamp>(6, _omitFieldNames ? '' : 'createTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Post clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Post copyWith(void Function(Post) updates) =>
      super.copyWith((message) => updates(message as Post)) as Post;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Post() / Post.new instead')
  static Post create() => Post._();
  static $pb.GeneratedMessage $_createMessage() => Post._();
  @$core.override
  Post createEmptyInstance() => Post._();
  @$core.pragma('dart2js:noInline')
  static Post getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Post>(Post.$_createMessage);
  static Post? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  /// The author's user ID.
  @$pb.TagNumber(2)
  $core.String get author => $_getSZ(1);
  @$pb.TagNumber(2)
  set author($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAuthor() => $_has(1);
  @$pb.TagNumber(2)
  void clearAuthor() => $_clearField(2);

  @$pb.TagNumber(3)
  PostContent get content => $_getN(2);
  @$pb.TagNumber(3)
  set content(PostContent value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasContent() => $_has(2);
  @$pb.TagNumber(3)
  void clearContent() => $_clearField(3);
  @$pb.TagNumber(3)
  PostContent ensureContent() => $_ensure(2);

  /// The app's reactions, in the order of its configuration.
  @$pb.TagNumber(4)
  $pb.PbList<ReactionSummary> get reactions => $_getList(3);

  /// How many comments it has, replies included.
  @$pb.TagNumber(5)
  $fixnum.Int64 get commentCount => $_getI64(4);
  @$pb.TagNumber(5)
  set commentCount($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCommentCount() => $_has(4);
  @$pb.TagNumber(5)
  void clearCommentCount() => $_clearField(5);

  @$pb.TagNumber(6)
  $0.Timestamp get createTime => $_getN(5);
  @$pb.TagNumber(6)
  set createTime($0.Timestamp value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasCreateTime() => $_has(5);
  @$pb.TagNumber(6)
  void clearCreateTime() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.Timestamp ensureCreateTime() => $_ensure(5);
}

/// ReactionSummary is one kind of reaction to a post.
class ReactionSummary extends $pb.GeneratedMessage {
  factory ReactionSummary({
    $core.String? reaction,
    $fixnum.Int64? count,
    $core.bool? mine,
  }) {
    final result = ReactionSummary._();
    if (reaction != null) result.reaction = reaction;
    if (count != null) result.count = count;
    if (mine != null) result.mine = mine;
    return result;
  }

  ReactionSummary._();

  factory ReactionSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReactionSummary()..mergeFromBuffer(data, registry);
  factory ReactionSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReactionSummary()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ReactionSummary',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: ReactionSummary.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'reaction')
    ..aInt64(2, _omitFieldNames ? '' : 'count')
    ..aOB(3, _omitFieldNames ? '' : 'mine')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReactionSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReactionSummary copyWith(void Function(ReactionSummary) updates) =>
      super.copyWith((message) => updates(message as ReactionSummary)) as ReactionSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ReactionSummary() / ReactionSummary.new instead')
  static ReactionSummary create() => ReactionSummary._();
  static $pb.GeneratedMessage $_createMessage() => ReactionSummary._();
  @$core.override
  ReactionSummary createEmptyInstance() => ReactionSummary._();
  @$core.pragma('dart2js:noInline')
  static ReactionSummary getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReactionSummary>(ReactionSummary.$_createMessage);
  static ReactionSummary? _defaultInstance;

  /// The name of the reaction in the app's configuration, such as like.
  @$pb.TagNumber(1)
  $core.String get reaction => $_getSZ(0);
  @$pb.TagNumber(1)
  set reaction($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasReaction() => $_has(0);
  @$pb.TagNumber(1)
  void clearReaction() => $_clearField(1);

  /// How many users have it on the post; always 0 of a private reaction.
  @$pb.TagNumber(2)
  $fixnum.Int64 get count => $_getI64(1);
  @$pb.TagNumber(2)
  set count($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCount() => $_has(1);
  @$pb.TagNumber(2)
  void clearCount() => $_clearField(2);

  /// The caller has it on the post.
  @$pb.TagNumber(3)
  $core.bool get mine => $_getBF(2);
  @$pb.TagNumber(3)
  set mine($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMine() => $_has(2);
  @$pb.TagNumber(3)
  void clearMine() => $_clearField(3);
}

/// Comment is a comment on a post, or a reply to another comment of it.
class Comment extends $pb.GeneratedMessage {
  factory Comment({
    $core.String? id,
    $core.String? postId,
    $core.String? author,
    $core.String? text,
    $core.String? replyTo,
    $core.String? replyToAuthor,
    $fixnum.Int64? replyCount,
    $0.Timestamp? createTime,
  }) {
    final result = Comment._();
    if (id != null) result.id = id;
    if (postId != null) result.postId = postId;
    if (author != null) result.author = author;
    if (text != null) result.text = text;
    if (replyTo != null) result.replyTo = replyTo;
    if (replyToAuthor != null) result.replyToAuthor = replyToAuthor;
    if (replyCount != null) result.replyCount = replyCount;
    if (createTime != null) result.createTime = createTime;
    return result;
  }

  Comment._();

  factory Comment.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Comment()..mergeFromBuffer(data, registry);
  factory Comment.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Comment()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Comment',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: Comment.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'postId')
    ..aOS(3, _omitFieldNames ? '' : 'author')
    ..aOS(4, _omitFieldNames ? '' : 'text')
    ..aOS(5, _omitFieldNames ? '' : 'replyTo')
    ..aOS(6, _omitFieldNames ? '' : 'replyToAuthor')
    ..aInt64(7, _omitFieldNames ? '' : 'replyCount')
    ..aOM<$0.Timestamp>(8, _omitFieldNames ? '' : 'createTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Comment clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Comment copyWith(void Function(Comment) updates) =>
      super.copyWith((message) => updates(message as Comment)) as Comment;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Comment() / Comment.new instead')
  static Comment create() => Comment._();
  static $pb.GeneratedMessage $_createMessage() => Comment._();
  @$core.override
  Comment createEmptyInstance() => Comment._();
  @$core.pragma('dart2js:noInline')
  static Comment getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Comment>(Comment.$_createMessage);
  static Comment? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get postId => $_getSZ(1);
  @$pb.TagNumber(2)
  set postId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPostId() => $_has(1);
  @$pb.TagNumber(2)
  void clearPostId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get author => $_getSZ(2);
  @$pb.TagNumber(3)
  set author($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAuthor() => $_has(2);
  @$pb.TagNumber(3)
  void clearAuthor() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get text => $_getSZ(3);
  @$pb.TagNumber(4)
  set text($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasText() => $_has(3);
  @$pb.TagNumber(4)
  void clearText() => $_clearField(4);

  /// The comment it answers, empty when it answers the post, and that
  /// comment's author. The comment may be deleted since.
  @$pb.TagNumber(5)
  $core.String get replyTo => $_getSZ(4);
  @$pb.TagNumber(5)
  set replyTo($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasReplyTo() => $_has(4);
  @$pb.TagNumber(5)
  void clearReplyTo() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get replyToAuthor => $_getSZ(5);
  @$pb.TagNumber(6)
  set replyToAuthor($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasReplyToAuthor() => $_has(5);
  @$pb.TagNumber(6)
  void clearReplyToAuthor() => $_clearField(6);

  /// How many replies answer this comment.
  @$pb.TagNumber(7)
  $fixnum.Int64 get replyCount => $_getI64(6);
  @$pb.TagNumber(7)
  set replyCount($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasReplyCount() => $_has(6);
  @$pb.TagNumber(7)
  void clearReplyCount() => $_clearField(7);

  @$pb.TagNumber(8)
  $0.Timestamp get createTime => $_getN(7);
  @$pb.TagNumber(8)
  set createTime($0.Timestamp value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasCreateTime() => $_has(7);
  @$pb.TagNumber(8)
  void clearCreateTime() => $_clearField(8);
  @$pb.TagNumber(8)
  $0.Timestamp ensureCreateTime() => $_ensure(7);
}

/// Person is what murmur counts of a user.
class Person extends $pb.GeneratedMessage {
  factory Person({
    $core.String? userId,
    $fixnum.Int64? postCount,
    $fixnum.Int64? subscriberCount,
    $fixnum.Int64? subscriptionCount,
    $core.bool? subscribed,
  }) {
    final result = Person._();
    if (userId != null) result.userId = userId;
    if (postCount != null) result.postCount = postCount;
    if (subscriberCount != null) result.subscriberCount = subscriberCount;
    if (subscriptionCount != null) result.subscriptionCount = subscriptionCount;
    if (subscribed != null) result.subscribed = subscribed;
    return result;
  }

  Person._();

  factory Person.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Person()..mergeFromBuffer(data, registry);
  factory Person.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Person()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Person',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: Person.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'userId')
    ..aInt64(2, _omitFieldNames ? '' : 'postCount')
    ..aInt64(3, _omitFieldNames ? '' : 'subscriberCount')
    ..aInt64(4, _omitFieldNames ? '' : 'subscriptionCount')
    ..aOB(5, _omitFieldNames ? '' : 'subscribed')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Person clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Person copyWith(void Function(Person) updates) =>
      super.copyWith((message) => updates(message as Person)) as Person;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Person() / Person.new instead')
  static Person create() => Person._();
  static $pb.GeneratedMessage $_createMessage() => Person._();
  @$core.override
  Person createEmptyInstance() => Person._();
  @$core.pragma('dart2js:noInline')
  static Person getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Person>(Person.$_createMessage);
  static Person? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get userId => $_getSZ(0);
  @$pb.TagNumber(1)
  set userId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUserId() => $_has(0);
  @$pb.TagNumber(1)
  void clearUserId() => $_clearField(1);

  /// How many of their posts the caller may see, counted up to 10,000.
  @$pb.TagNumber(2)
  $fixnum.Int64 get postCount => $_getI64(1);
  @$pb.TagNumber(2)
  set postCount($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPostCount() => $_has(1);
  @$pb.TagNumber(2)
  void clearPostCount() => $_clearField(2);

  /// How many users subscribe to them, and to how many they subscribe.
  @$pb.TagNumber(3)
  $fixnum.Int64 get subscriberCount => $_getI64(2);
  @$pb.TagNumber(3)
  set subscriberCount($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSubscriberCount() => $_has(2);
  @$pb.TagNumber(3)
  void clearSubscriberCount() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get subscriptionCount => $_getI64(3);
  @$pb.TagNumber(4)
  set subscriptionCount($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSubscriptionCount() => $_has(3);
  @$pb.TagNumber(4)
  void clearSubscriptionCount() => $_clearField(4);

  /// The caller subscribes to them.
  @$pb.TagNumber(5)
  $core.bool get subscribed => $_getBF(4);
  @$pb.TagNumber(5)
  set subscribed($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSubscribed() => $_has(4);
  @$pb.TagNumber(5)
  void clearSubscribed() => $_clearField(5);
}

/// Subscription is one end of a subscription, as the caller lists them.
class Subscription extends $pb.GeneratedMessage {
  factory Subscription({
    $core.String? userId,
    $0.Timestamp? createTime,
    $core.bool? subscribed,
  }) {
    final result = Subscription._();
    if (userId != null) result.userId = userId;
    if (createTime != null) result.createTime = createTime;
    if (subscribed != null) result.subscribed = subscribed;
    return result;
  }

  Subscription._();

  factory Subscription.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Subscription()..mergeFromBuffer(data, registry);
  factory Subscription.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Subscription()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Subscription',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: Subscription.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'userId')
    ..aOM<$0.Timestamp>(2, _omitFieldNames ? '' : 'createTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOB(3, _omitFieldNames ? '' : 'subscribed')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Subscription clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Subscription copyWith(void Function(Subscription) updates) =>
      super.copyWith((message) => updates(message as Subscription)) as Subscription;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Subscription() / Subscription.new instead')
  static Subscription create() => Subscription._();
  static $pb.GeneratedMessage $_createMessage() => Subscription._();
  @$core.override
  Subscription createEmptyInstance() => Subscription._();
  @$core.pragma('dart2js:noInline')
  static Subscription getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Subscription>(Subscription.$_createMessage);
  static Subscription? _defaultInstance;

  /// The other user: the author, or the subscriber.
  @$pb.TagNumber(1)
  $core.String get userId => $_getSZ(0);
  @$pb.TagNumber(1)
  set userId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUserId() => $_has(0);
  @$pb.TagNumber(1)
  void clearUserId() => $_clearField(1);

  @$pb.TagNumber(2)
  $0.Timestamp get createTime => $_getN(1);
  @$pb.TagNumber(2)
  set createTime($0.Timestamp value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasCreateTime() => $_has(1);
  @$pb.TagNumber(2)
  void clearCreateTime() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.Timestamp ensureCreateTime() => $_ensure(1);

  /// The caller subscribes to them.
  @$pb.TagNumber(3)
  $core.bool get subscribed => $_getBF(2);
  @$pb.TagNumber(3)
  set subscribed($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSubscribed() => $_has(2);
  @$pb.TagNumber(3)
  void clearSubscribed() => $_clearField(3);
}

/// Report is what a user reported, as they see it.
class Report extends $pb.GeneratedMessage {
  factory Report({
    $core.String? id,
    $core.String? kind,
    $0.Timestamp? createTime,
  }) {
    final result = Report._();
    if (id != null) result.id = id;
    if (kind != null) result.kind = kind;
    if (createTime != null) result.createTime = createTime;
    return result;
  }

  Report._();

  factory Report.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Report()..mergeFromBuffer(data, registry);
  factory Report.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Report()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Report',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: Report.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'kind')
    ..aOM<$0.Timestamp>(3, _omitFieldNames ? '' : 'createTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Report clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Report copyWith(void Function(Report) updates) =>
      super.copyWith((message) => updates(message as Report)) as Report;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Report() / Report.new instead')
  static Report create() => Report._();
  static $pb.GeneratedMessage $_createMessage() => Report._();
  @$core.override
  Report createEmptyInstance() => Report._();
  @$core.pragma('dart2js:noInline')
  static Report getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Report>(Report.$_createMessage);
  static Report? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get kind => $_getSZ(1);
  @$pb.TagNumber(2)
  set kind($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearKind() => $_clearField(2);

  @$pb.TagNumber(3)
  $0.Timestamp get createTime => $_getN(2);
  @$pb.TagNumber(3)
  set createTime($0.Timestamp value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasCreateTime() => $_has(2);
  @$pb.TagNumber(3)
  void clearCreateTime() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.Timestamp ensureCreateTime() => $_ensure(2);
}

/// Audience is a group of users under a name that the app chose.
class Audience extends $pb.GeneratedMessage {
  factory Audience({
    $core.String? name,
    $core.String? owner,
    Posting? posting,
    $fixnum.Int64? memberCount,
    $fixnum.Int64? revision,
    $fixnum.Int64? settingsRevision,
    $fixnum.Int64? membersRevision,
  }) {
    final result = Audience._();
    if (name != null) result.name = name;
    if (owner != null) result.owner = owner;
    if (posting != null) result.posting = posting;
    if (memberCount != null) result.memberCount = memberCount;
    if (revision != null) result.revision = revision;
    if (settingsRevision != null) result.settingsRevision = settingsRevision;
    if (membersRevision != null) result.membersRevision = membersRevision;
    return result;
  }

  Audience._();

  factory Audience.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Audience()..mergeFromBuffer(data, registry);
  factory Audience.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Audience()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Audience',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'murmur.v1'),
      createEmptyInstance: Audience.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOS(2, _omitFieldNames ? '' : 'owner')
    ..aE<Posting>(3, _omitFieldNames ? '' : 'posting', enumValues: Posting.values)
    ..aInt64(4, _omitFieldNames ? '' : 'memberCount')
    ..aInt64(5, _omitFieldNames ? '' : 'revision')
    ..aInt64(6, _omitFieldNames ? '' : 'settingsRevision')
    ..aInt64(7, _omitFieldNames ? '' : 'membersRevision')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Audience clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Audience copyWith(void Function(Audience) updates) =>
      super.copyWith((message) => updates(message as Audience)) as Audience;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Audience() / Audience.new instead')
  static Audience create() => Audience._();
  static $pb.GeneratedMessage $_createMessage() => Audience._();
  @$core.override
  Audience createEmptyInstance() => Audience._();
  @$core.pragma('dart2js:noInline')
  static Audience getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Audience>(Audience.$_createMessage);
  static Audience? _defaultInstance;

  /// 1 to 128 bytes of printable ASCII without spaces, such as team:7.
  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  /// The user for whom posting is OWNER, or empty.
  @$pb.TagNumber(2)
  $core.String get owner => $_getSZ(1);
  @$pb.TagNumber(2)
  set owner($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOwner() => $_has(1);
  @$pb.TagNumber(2)
  void clearOwner() => $_clearField(2);

  @$pb.TagNumber(3)
  Posting get posting => $_getN(2);
  @$pb.TagNumber(3)
  set posting(Posting value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasPosting() => $_has(2);
  @$pb.TagNumber(3)
  void clearPosting() => $_clearField(3);

  /// How many members it has.
  @$pb.TagNumber(4)
  $fixnum.Int64 get memberCount => $_getI64(3);
  @$pb.TagNumber(4)
  set memberCount($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMemberCount() => $_has(3);
  @$pb.TagNumber(4)
  void clearMemberCount() => $_clearField(4);

  /// The highest revision of any change to it.
  @$pb.TagNumber(5)
  $fixnum.Int64 get revision => $_getI64(4);
  @$pb.TagNumber(5)
  set revision($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasRevision() => $_has(4);
  @$pb.TagNumber(5)
  void clearRevision() => $_clearField(5);

  /// The revisions of its settings, 0 when they were never set, and of the
  /// last replacement of its members, 0 without one.
  @$pb.TagNumber(6)
  $fixnum.Int64 get settingsRevision => $_getI64(5);
  @$pb.TagNumber(6)
  set settingsRevision($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSettingsRevision() => $_has(5);
  @$pb.TagNumber(6)
  void clearSettingsRevision() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get membersRevision => $_getI64(6);
  @$pb.TagNumber(7)
  set membersRevision($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasMembersRevision() => $_has(6);
  @$pb.TagNumber(7)
  void clearMembersRevision() => $_clearField(7);
}

const $core.bool _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
