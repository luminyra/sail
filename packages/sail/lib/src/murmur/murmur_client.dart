import 'dart:math';

import 'package:http/http.dart' as http;
import 'package:protobuf/protobuf.dart';

import '../client_info.dart';
import '../connection.dart';
import '../errors.dart';
import '../proto/murmur/v1/feed.pb.dart';
import '../proto/murmur/v1/resources.pb.dart';
import '../proto/murmur/v1/resources.pb.dart' as pb;
import '../retry.dart';
import '../service_http.dart';
import '../upgrades.dart';
import '../watch.dart';

/// murmur's `Attachment`, a file that a post shows. `package:sail/sail.dart`
/// exports murmur's types under names of their own where lark, till or
/// Flutter have the same; `package:sail/murmur.dart` has them all as murmur
/// does.
typedef FeedAttachment = pb.Attachment;

/// murmur's `Ref`, a thing of the app's that a post is about.
typedef FeedRef = pb.Ref;

/// murmur's `Visibility`: who sees a post.
typedef FeedVisibility = pb.Visibility;

/// murmur's `Person`: what it counts of a user.
typedef FeedPerson = pb.Person;

/// murmur's `Subscription`: one end of following someone.
typedef FeedSubscription = pb.Subscription;

/// murmur's `Report`: what the user reported, as they see it.
typedef FeedReport = pb.Report;

/// murmur's feed for a signed-in user: posts, reactions, comments, whom they
/// follow, and who follows them. What the user may not see is
/// `MURMUR_NOT_FOUND` in every call, as if it were not there.
class MurmurClient {
  /// Creates a client of murmur at [baseUrl], such as
  /// `https://api.example.com/murmur`, that authenticates with the access
  /// tokens of [token].
  ///
  /// [createPost] and [addComment] are tried up to [attempts] times while the
  /// answer is lost or murmur cannot be reached, after [retryDelay], doubled
  /// each time.
  MurmurClient({
    required this.baseUrl,
    required TokenSource token,
    Reauthenticate? reauthenticate,
    this.attempts = 3,
    this.retryDelay = const Duration(milliseconds: 500),
    http.Client? httpClient,
    String? language,
    ClientInfo? client,
    Upgrades? upgrades,
    Random? random,
  }) : _http = ServiceHttp(
         baseUrl: baseUrl,
         client: httpClient ?? http.Client(),
         token: token,
         reauthenticate: reauthenticate,
         language: language,
         info: client,
         upgrades: upgrades,
       ),
       _random = random ?? Random.secure();

  /// murmur's HTTP address.
  final Uri baseUrl;

  /// How often a post or a comment is sent.
  final int attempts;

  /// The wait before the first retry.
  final Duration retryDelay;

  final ServiceHttp _http;
  final Random _random;

  Future<T> _call<T extends GeneratedMessage>(
    String method,
    String path,
    GeneratedMessage req,
    T Function() res,
  ) => _http.call(method, path, req, res());

  /// Sends what is safe to send again, such as by a request ID. A rate limit is the
  /// caller's to wait for.
  Future<T> _once<T extends GeneratedMessage>(
    String path,
    GeneratedMessage req,
    T Function() res,
  ) => retrying(
    () => _call('POST', path, req, res),
    attempts: attempts,
    delay: retryDelay,
    mayPass: (e) => e.kind == ErrorKind.unavailable,
  );

  static int? _size(int n) => n == 0 ? null : n;
  static String? _text(String s) => s.isEmpty ? null : s;

  // Posts.

  /// Publishes a post of the user's, which cannot be changed later: a text,
  /// attachments such as files of crate's by their key, or refs, with tags
  /// and more, for everyone unless its `visibility` says otherwise.
  ///
  /// [requestId] names the post, so that sending it again returns the first
  /// one, with `duplicate`, instead of posting twice. sail makes a random one
  /// when it is not given, which covers its own retries: give one, and keep
  /// it with the draft, to try again later or after a restart.
  Future<CreatePostResponse> createPost(PostContent content, {String? requestId}) => _once(
    '/v1/feed/posts',
    CreatePostRequest(requestId: requestId ?? randomId(_random), content: content),
    CreatePostResponse.new,
  );

  /// Returns a post.
  Future<Post> getPost(String id) =>
      _call('GET', '/v1/feed/posts/{id}', GetPostRequest(id: id), Post.new);

  /// Lists posts that the user may see, the newest first, a page at a time:
  /// all of them, or by one of these, and by [tags] with any of them:
  ///
  /// - [following]: of whom the user subscribes to, and their own;
  /// - [author]: of one user;
  /// - [audience]: for one audience that the user is in;
  /// - [reaction]: on which the user has this private reaction, such as what
  ///   they saved.
  Future<ListPostsResponse> listPosts({
    bool following = false,
    String author = '',
    String audience = '',
    String reaction = '',
    Iterable<String> tags = const [],
    int pageSize = 0,
    String pageToken = '',
  }) => _call(
    'GET',
    '/v1/feed/posts',
    ListPostsRequest(
      following: following ? true : null,
      author: _text(author),
      audience: _text(audience),
      reaction: _text(reaction),
      tags: tags,
      pageSize: _size(pageSize),
      pageToken: _text(pageToken),
    ),
    ListPostsResponse.new,
  );

  /// Every post that [listPosts] lists, fetching pages as needed: stop
  /// listening when the user has seen enough.
  Stream<Post> posts({
    bool following = false,
    String author = '',
    String audience = '',
    String reaction = '',
    Iterable<String> tags = const [],
    int pageSize = 20,
  }) => pages(
    (token) => listPosts(
      following: following,
      author: author,
      audience: audience,
      reaction: reaction,
      tags: tags,
      pageSize: pageSize,
      pageToken: token,
    ),
    (r) => (r.posts, r.nextPageToken),
  );

  /// Deletes a post of the user's, with its comments and reactions. Deleting
  /// it again changes nothing.
  Future<void> deletePost(String id) =>
      _call('DELETE', '/v1/feed/posts/{id}', DeletePostRequest(id: id), DeletePostResponse.new);

  // Reactions.

  /// Sets one of the app's reactions, such as `like`, on a post, and returns
  /// how it stands now. Setting it again changes nothing.
  Future<ReactionSummary> addReaction(String postId, String reaction) => _call(
    'PUT',
    '/v1/feed/posts/{post_id}/reactions/{reaction}',
    AddReactionRequest(postId: postId, reaction: reaction),
    ReactionSummary.new,
  );

  /// Takes the user's reaction back, and returns how it stands now.
  Future<ReactionSummary> removeReaction(String postId, String reaction) => _call(
    'DELETE',
    '/v1/feed/posts/{post_id}/reactions/{reaction}',
    RemoveReactionRequest(postId: postId, reaction: reaction),
    ReactionSummary.new,
  );

  /// Lists who has a public reaction on a post, the latest first, a page at a
  /// time.
  Future<ListReactionsResponse> listReactions(
    String postId,
    String reaction, {
    int pageSize = 0,
    String pageToken = '',
  }) => _call(
    'GET',
    '/v1/feed/posts/{post_id}/reactions/{reaction}',
    ListReactionsRequest(
      postId: postId,
      reaction: reaction,
      pageSize: _size(pageSize),
      pageToken: _text(pageToken),
    ),
    ListReactionsResponse.new,
  );

  /// The IDs of everyone who has a public reaction on a post, fetching pages
  /// as needed.
  Stream<String> reactors(String postId, String reaction, {int pageSize = 100}) => pages(
    (token) => listReactions(postId, reaction, pageSize: pageSize, pageToken: token),
    (r) => (r.userIds, r.nextPageToken),
  );

  // Comments.

  /// Comments on a post, or answers a comment of it with [replyTo].
  /// [requestId] works as in [createPost].
  Future<AddCommentResponse> addComment(
    String postId,
    String text, {
    String replyTo = '',
    String? requestId,
  }) => _once(
    '/v1/feed/posts/{post_id}/comments',
    AddCommentRequest(
      postId: postId,
      requestId: requestId ?? randomId(_random),
      text: text,
      replyTo: replyTo,
    ),
    AddCommentResponse.new,
  );

  /// Lists a post's comments, the oldest first, a page at a time: all of
  /// them, with [topLevel] those that answer the post itself, or with
  /// [replyTo] the replies to one comment.
  Future<ListCommentsResponse> listComments(
    String postId, {
    bool topLevel = false,
    String replyTo = '',
    int pageSize = 0,
    String pageToken = '',
  }) => _call(
    'GET',
    '/v1/feed/posts/{post_id}/comments',
    ListCommentsRequest(
      postId: postId,
      topLevel: topLevel ? true : null,
      replyTo: _text(replyTo),
      pageSize: _size(pageSize),
      pageToken: _text(pageToken),
    ),
    ListCommentsResponse.new,
  );

  /// Every comment that [listComments] lists, fetching pages as needed.
  Stream<Comment> comments(
    String postId, {
    bool topLevel = false,
    String replyTo = '',
    int pageSize = 50,
  }) => pages(
    (token) => listComments(
      postId,
      topLevel: topLevel,
      replyTo: replyTo,
      pageSize: pageSize,
      pageToken: token,
    ),
    (r) => (r.comments, r.nextPageToken),
  );

  /// Deletes a comment of the user's, or one on a post of theirs. The replies
  /// to it stay.
  Future<void> deleteComment(String postId, String id) => _call(
    'DELETE',
    '/v1/feed/posts/{post_id}/comments/{id}',
    DeleteCommentRequest(postId: postId, id: id),
    DeleteCommentResponse.new,
  );

  // Reports.

  /// Tells the app's operators that something is wrong with a post that the
  /// user may see. [kind] is one of the app's, in murmur's configuration,
  /// such as `spam`, which the app words itself, and [note] what the user
  /// adds, at most 500 characters.
  ///
  /// Reporting it again while the first report is open returns that one,
  /// with `duplicate`, so sail tries again as with [createPost]. Fails with
  /// `MURMUR_REPORTS_OFF` in an app that takes no reports.
  Future<ReportPostResponse> reportPost(String postId, {required String kind, String note = ''}) =>
      _once(
        '/v1/feed/posts/{post_id}/reports',
        ReportPostRequest(postId: postId, kind: kind, note: note),
        ReportPostResponse.new,
      );

  /// Reports a comment on a post, as [reportPost] does a post.
  Future<ReportCommentResponse> reportComment(
    String postId,
    String id, {
    required String kind,
    String note = '',
  }) => _once(
    '/v1/feed/posts/{post_id}/comments/{id}/reports',
    ReportCommentRequest(postId: postId, id: id, kind: kind, note: note),
    ReportCommentResponse.new,
  );

  // People.

  /// Follows [userId]: their posts are in the user's `following` list from
  /// then on. Fails with `MURMUR_SUBSCRIPTIONS_BY_BACKEND` in an app whose
  /// backend decides who follows whom.
  Future<FeedSubscription> subscribe(String userId) => _call(
    'PUT',
    '/v1/feed/subscriptions/{user_id}',
    SubscribeRequest(userId: userId),
    pb.Subscription.new,
  );

  /// Ends it.
  Future<void> unsubscribe(String userId) => _call(
    'DELETE',
    '/v1/feed/subscriptions/{user_id}',
    UnsubscribeRequest(userId: userId),
    UnsubscribeResponse.new,
  );

  /// Lists whom the user follows, the latest first, a page at a time.
  Future<ListSubscriptionsResponse> listSubscriptions({int pageSize = 0, String pageToken = ''}) =>
      _call(
        'GET',
        '/v1/feed/subscriptions',
        ListSubscriptionsRequest(pageSize: _size(pageSize), pageToken: _text(pageToken)),
        ListSubscriptionsResponse.new,
      );

  /// Everyone whom the user follows, fetching pages as needed.
  Stream<FeedSubscription> subscriptions({int pageSize = 100}) => pages(
    (token) => listSubscriptions(pageSize: pageSize, pageToken: token),
    (r) => (r.subscriptions, r.nextPageToken),
  );

  /// Lists who follows the user, the latest first, a page at a time.
  Future<ListSubscribersResponse> listSubscribers({int pageSize = 0, String pageToken = ''}) =>
      _call(
        'GET',
        '/v1/feed/subscribers',
        ListSubscribersRequest(pageSize: _size(pageSize), pageToken: _text(pageToken)),
        ListSubscribersResponse.new,
      );

  /// Everyone who follows the user, fetching pages as needed.
  Stream<FeedSubscription> subscribers({int pageSize = 100}) => pages(
    (token) => listSubscribers(pageSize: pageSize, pageToken: token),
    (r) => (r.subscribers, r.nextPageToken),
  );

  /// Returns how many posts, followers and followed a user has. They are all
  /// zero for someone murmur never heard of.
  Future<FeedPerson> getPerson(String userId) =>
      _call('GET', '/v1/feed/people/{user_id}', GetPersonRequest(userId: userId), pb.Person.new);

  /// Closes the HTTP client.
  void close() => _http.close();
}
