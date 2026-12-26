import 'dart:async';
import 'dart:math';
import 'dart:typed_data';

import 'package:fixnum/fixnum.dart';
import 'package:http/http.dart' as http;
import 'package:protobuf/protobuf.dart';
import 'package:protobuf/well_known_types/google/protobuf/timestamp.pb.dart';

import '../client_info.dart';
import '../connection.dart';
import '../errors.dart';
import '../frame.dart';
import '../proto/lark/chat/v1/chat.pb.dart';
import '../proto/lark/chat/v1/resources.pb.dart' hide Stream;
import '../proto/lark/chat/v1/resources.pb.dart' as res show Stream;
import '../proto/lark/chat/v1/socket.pb.dart';
import '../service_http.dart';
import '../storage.dart';
import '../upgrades.dart';
import '../watch.dart';

/// lark's `Stream` message: a text that its sender writes a piece at a
/// time. `package:sail/sail.dart` exports it under this name, since `Stream`
/// is Dart's; `package:sail/lark.dart` has it as `Stream` too.
typedef LarkStream = res.Stream;

/// The code of a call to a method that the lark at the other end does not
/// serve: it is older than the method, or its address is wrong.
const String unsupportedCode = 'SAIL_UNSUPPORTED';

/// lark's chat API for a signed-in user.
///
/// Every method goes over the [PierConnection] while it is connected and
/// over HTTP otherwise. A lark older than 0.10, which serves only messages,
/// sync and typing over pier, answers the rest with LARK_UNKNOWN_COMMAND,
/// and the client then calls it over HTTP. A method that lark does not serve
/// there either fails with [unsupportedCode].
class LarkClient {
  /// Creates a client of lark at [baseUrl] that authenticates with the
  /// access tokens of [token] and prefers [connection] when given.
  LarkClient({
    required this.baseUrl,
    required TokenSource token,
    this.connection,
    http.Client? httpClient,
    http.Client? uploadClient,
    this.language,
    Reauthenticate? reauthenticate,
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
       _upload = uploadClient ?? httpClient ?? http.Client(),
       _random = random ?? Random.secure();

  /// lark's HTTP address, such as `https://chat.example.com` or, behind a
  /// gateway, `https://api.example.com/lark`.
  final Uri baseUrl;

  /// pier, when the client has a socket.
  final PierConnection? connection;

  /// The `Accept-Language` for lark's error messages.
  final String? language;

  final ServiceHttp _http;
  final http.Client _upload;
  final Random _random;

  /// lark's pushes, decoded: messages, notices, receipts, typing and
  /// streams.
  Stream<LarkPush> get pushes => (connection?.pushesOf(1) ?? const Stream<Frame>.empty())
      .map(LarkPush.decode)
      .where((p) => p != null)
      .cast<LarkPush>();

  bool get _socket => connection?.isConnected ?? false;

  Future<T> _call<T extends GeneratedMessage>(
    Command command,
    GeneratedMessage req,
    T res,
    String method,
    String path,
  ) async {
    if (_socket) {
      try {
        final b = await connection!.request(command.value, req.writeToBuffer());
        return res..mergeFromBuffer(b);
      } on DisconnectedException {
        // The socket dropped before the request left; fall back to HTTP.
      } on SailException catch (e) {
        // A lark older than 0.10 serves only seven methods over pier.
        if (e.code != 'LARK_UNKNOWN_COMMAND') rethrow;
      }
    }
    return _http1(req, res, method, path);
  }

  Future<T> _http1<T extends GeneratedMessage>(
    GeneratedMessage req,
    T res,
    String method,
    String path,
  ) async {
    try {
      return await _http.call(method, path, req, res);
    } on SailException catch (e) {
      // lark gives a reason with everything it does not find. A path that it
      // does not serve is UNIMPLEMENTED, and NOT_FOUND is a gateway's, with
      // no lark at the address.
      if (e.code == 'UNIMPLEMENTED' || e.status == 404 && e.code == 'NOT_FOUND') {
        throw SailException(unsupportedCode, e.message, e.status);
      }
      rethrow;
    }
  }

  /// Sends a message to a conversation, or to the direct conversation with
  /// `peerId`. A repeated `clientMsgId` returns the first message with
  /// `duplicate` set instead of posting again.
  Future<SendMessageResponse> sendMessage(SendMessageRequest req) => _call(
    Command.COMMAND_SEND_MESSAGE,
    req,
    SendMessageResponse(),
    'POST',
    req.conversationId == 0 ? '/v1/messages' : '/v1/conversations/{conversation_id}/messages',
  );

  /// Finds the messages that have every word of [query], the newest first,
  /// a page at a time: in all of the user's conversations, or in one, and
  /// optionally of one sender, of some kinds or of a time. Pass the same
  /// arguments with each page. Fails with `LARK_SEARCH_UNAVAILABLE` when
  /// the app's lark does not search.
  Future<SearchMessagesResponse> searchMessages(
    String query, {
    Int64? conversationId,
    String senderId = '',
    List<MessageKind> kinds = const [],
    DateTime? from,
    DateTime? before,
    int pageSize = 0,
    String pageToken = '',
  }) => _call(
    Command.COMMAND_SEARCH_MESSAGES,
    SearchMessagesRequest(
      query: query,
      conversationId: conversationId,
      senderId: senderId,
      kinds: kinds,
      startTime: _timestamp(from),
      endTime: _timestamp(before),
      pageSize: pageSize,
      pageToken: pageToken,
    ),
    SearchMessagesResponse(),
    'POST',
    conversationId == null || conversationId == 0
        ? '/v1/messages:search'
        : '/v1/conversations/{conversation_id}/messages:search',
  );

  /// Every message that [searchMessages] finds, fetching pages as needed.
  Stream<SearchHit> search(
    String query, {
    Int64? conversationId,
    String senderId = '',
    List<MessageKind> kinds = const [],
    DateTime? from,
    DateTime? before,
    int pageSize = 20,
  }) => pages(
    (token) => searchMessages(
      query,
      conversationId: conversationId,
      senderId: senderId,
      kinds: kinds,
      from: from,
      before: before,
      pageSize: pageSize,
      pageToken: token,
    ),
    (r) => (r.hits, r.nextPageToken),
  );

  static Timestamp? _timestamp(DateTime? t) => t == null ? null : Timestamp.fromDateTime(t.toUtc());

  /// Moves the read position forward, which also ends a mark of
  /// [markUnread]. `SyncEngine.markRead` keeps the store in step.
  Future<MarkReadResponse> markRead(Int64 conversationId, Int64 seq) => _call(
    Command.COMMAND_MARK_READ,
    MarkReadRequest(conversationId: conversationId, seq: seq),
    MarkReadResponse(),
    'POST',
    '/v1/conversations/{conversation_id}:markRead',
  );

  /// Marks a conversation unread for the user, on all their devices, until
  /// they read it or write in it. It moves no read position, and nobody else
  /// hears of it. A lark that does not have it yet fails with
  /// [unsupportedCode].
  Future<void> markUnread(Int64 conversationId) => _call(
    Command.COMMAND_MARK_UNREAD,
    MarkUnreadRequest(conversationId: conversationId),
    MarkUnreadResponse(),
    'POST',
    '/v1/conversations/{conversation_id}:markUnread',
  );

  /// Clears the user's own history of a conversation through [throughSeq],
  /// for good; the other members keep theirs.
  Future<ClearHistoryResponse> clearHistory(Int64 conversationId, Int64 throughSeq) => _call(
    Command.COMMAND_CLEAR_HISTORY,
    ClearHistoryRequest(conversationId: conversationId, throughSeq: throughSeq),
    ClearHistoryResponse(),
    'POST',
    '/v1/conversations/{conversation_id}:clearHistory',
  );

  /// Tells the other members the user is typing, or stopped.
  Future<void> typing(Int64 conversationId, bool typing) => _call(
    Command.COMMAND_TYPING,
    TypingRequest(conversationId: conversationId, typing: typing),
    TypingResponse(),
    'POST',
    '/v1/conversations/{conversation_id}:typing',
  );

  /// Returns the changes and active conversations since [cursor].
  Future<SyncResponse> sync(String cursor, {int limit = 0}) => _call(
    Command.COMMAND_SYNC,
    SyncRequest(cursor: cursor, limit: limit),
    SyncResponse(),
    'POST',
    '/v1/sync',
  );

  /// Returns messages of a conversation from [fromSeq], forward or backward.
  Future<PullMessagesResponse> pullMessages(
    Int64 conversationId, {
    Int64? fromSeq,
    int limit = 0,
    Direction direction = Direction.DIRECTION_FORWARD,
  }) => _call(
    Command.COMMAND_PULL_MESSAGES,
    PullMessagesRequest(
      conversationId: conversationId,
      fromSeq: fromSeq,
      limit: limit,
      direction: direction,
    ),
    PullMessagesResponse(),
    'GET',
    '/v1/conversations/{conversation_id}/messages',
  );

  /// Recalls a message.
  Future<RecallMessageResponse> recallMessage(Int64 conversationId, Int64 seq) => _call(
    Command.COMMAND_RECALL_MESSAGE,
    RecallMessageRequest(conversationId: conversationId, seq: seq),
    RecallMessageResponse(),
    'POST',
    '/v1/conversations/{conversation_id}/messages/{seq}:recall',
  );

  /// Reports messages of others in a conversation, 1 to 20 by their [seqs],
  /// to the people who operate the app. [kind] is one of the app's, in
  /// lark's `reports.kinds`, such as `spam`, which the app words itself, and
  /// [note] what the user adds, at most 500 characters.
  ///
  /// The report keeps a copy of the messages, and no member hears of it.
  /// Reporting the same ones again while the report is open returns it, with
  /// `duplicate`. `MessageDisplay.canReport` tells which messages can be
  /// reported. Fails with `LARK_REPORTS_UNAVAILABLE` when the app has
  /// reports off, and with `LARK_NOT_REPORTABLE` for a message that was
  /// recalled meanwhile.
  Future<ReportMessagesResponse> reportMessages(
    Int64 conversationId,
    Iterable<Int64> seqs, {
    required String kind,
    String note = '',
  }) => _call(
    Command.COMMAND_REPORT_MESSAGES,
    ReportMessagesRequest(conversationId: conversationId, seqs: seqs, kind: kind, note: note),
    ReportMessagesResponse(),
    'POST',
    '/v1/conversations/{conversation_id}:report',
  );

  /// Edits a text message.
  Future<EditMessageResponse> editMessage(EditMessageRequest req) => _call(
    Command.COMMAND_EDIT_MESSAGE,
    req,
    EditMessageResponse(),
    'POST',
    '/v1/conversations/{conversation_id}/messages/{seq}:edit',
  );

  /// Adds an emoji of the user's to a message. Adding it again changes
  /// nothing. Fails with `LARK_REACTIONS_UNAVAILABLE` when the app's lark
  /// has reactions off.
  Future<AddReactionResponse> addReaction(Int64 conversationId, Int64 seq, String emoji) => _call(
    Command.COMMAND_ADD_REACTION,
    AddReactionRequest(conversationId: conversationId, seq: seq, emoji: emoji),
    AddReactionResponse(),
    'POST',
    '/v1/conversations/{conversation_id}/messages/{seq}:addReaction',
  );

  /// Takes the user's emoji back from a message.
  Future<RemoveReactionResponse> removeReaction(Int64 conversationId, Int64 seq, String emoji) =>
      _call(
        Command.COMMAND_REMOVE_REACTION,
        RemoveReactionRequest(conversationId: conversationId, seq: seq, emoji: emoji),
        RemoveReactionResponse(),
        'POST',
        '/v1/conversations/{conversation_id}/messages/{seq}:removeReaction',
      );

  /// Returns a page of who reacted to a message, the oldest reaction first,
  /// with any emoji or with [emoji] alone.
  Future<ListReactionsResponse> listReactions(
    Int64 conversationId,
    Int64 seq, {
    String emoji = '',
    int pageSize = 0,
    String pageToken = '',
  }) => _call(
    Command.COMMAND_LIST_REACTIONS,
    ListReactionsRequest(
      conversationId: conversationId,
      seq: seq,
      emoji: emoji,
      pageSize: pageSize,
      pageToken: pageToken,
    ),
    ListReactionsResponse(),
    'GET',
    '/v1/conversations/{conversation_id}/messages/{seq}/reactions',
  );

  /// Everyone who reacted to a message, fetching pages as needed.
  Stream<Reaction> reactions(Int64 conversationId, Int64 seq, {String emoji = ''}) => pages(
    (token) => listReactions(conversationId, seq, emoji: emoji, pageSize: 200, pageToken: token),
    (r) => (r.reactions, r.nextPageToken),
  );

  /// Returns the direct conversation with [peerId], creating it if needed.
  Future<Conversation> createDirectConversation(String peerId) => _call(
    Command.COMMAND_CREATE_DIRECT_CONVERSATION,
    CreateDirectConversationRequest(peerId: peerId),
    Conversation(),
    'POST',
    '/v1/conversations:direct',
  );

  /// Creates a group owned by the user. [clientGroupId] names it, so that
  /// creating again with the same ID returns the first group: keep it to
  /// retry after a lost answer. sail makes a random one when it is not
  /// given, which covers its own switch from pier to HTTP. A lark that does
  /// not know it yet makes a group each time.
  Future<Conversation> createGroup(
    String name,
    List<String> memberIds, {
    String avatarKey = '',
    String? clientGroupId,
  }) => _call(
    Command.COMMAND_CREATE_GROUP,
    CreateGroupRequest(
      name: name,
      memberIds: memberIds,
      avatarKey: avatarKey,
      clientGroupId: clientGroupId ?? randomId(_random),
    ),
    Conversation(),
    'POST',
    '/v1/conversations:group',
  );

  /// Returns a conversation of the user, with [includeSummary] also what a
  /// list shows of it: the last message and unread mentions.
  Future<Conversation> getConversation(Int64 conversationId, {bool includeSummary = false}) =>
      _call(
        Command.COMMAND_GET_CONVERSATION,
        GetConversationRequest(
          conversationId: conversationId,
          includeSummary: includeSummary ? true : null,
        ),
        Conversation(),
        'GET',
        '/v1/conversations/{conversation_id}',
      );

  /// Returns a page of the user's conversations, without hidden ones. With [attributeKey] and
  /// [attributeValue], which go together, only those with that attribute,
  /// such as `agent` and `helper`; pass the same filter with each page.
  ///
  /// They come by their last update, or with [pinnedFirst] the pinned ones
  /// before; page tokens are of one order alone. [includeSummary] adds what
  /// a list shows of each: the last message and unread mentions.
  Future<ListConversationsResponse> listConversations({
    int pageSize = 0,
    bool pinnedFirst = false,
    bool includeSummary = false,
    String pageToken = '',
    String attributeKey = '',
    String attributeValue = '',
  }) {
    if (attributeKey.isEmpty != attributeValue.isEmpty) {
      throw ArgumentError('attributeKey and attributeValue must be set together');
    }
    return _call(
      Command.COMMAND_LIST_CONVERSATIONS,
      ListConversationsRequest(
        pageSize: pageSize,
        pageToken: pageToken,
        order: pinnedFirst ? ConversationOrder.CONVERSATION_ORDER_PINNED_FIRST : null,
        includeSummary: includeSummary ? true : null,
        attributeKey: attributeKey,
        attributeValue: attributeValue,
      ),
      ListConversationsResponse(),
      'GET',
      '/v1/conversations',
    );
  }

  /// Walks every conversation of the user, as [listConversations] pages
  /// through them.
  Stream<Conversation> conversations({
    int pageSize = 100,
    bool pinnedFirst = false,
    bool includeSummary = false,
    String attributeKey = '',
    String attributeValue = '',
  }) => pages(
    (token) => listConversations(
      pageSize: pageSize,
      pageToken: token,
      pinnedFirst: pinnedFirst,
      includeSummary: includeSummary,
      attributeKey: attributeKey,
      attributeValue: attributeValue,
    ),
    (r) => (r.conversations, r.nextPageToken),
  );

  /// Renames a group or changes its picture.
  Future<Conversation> updateGroup(Int64 conversationId, {String? name, String? avatarKey}) =>
      _call(
        Command.COMMAND_UPDATE_GROUP,
        UpdateGroupRequest(conversationId: conversationId, name: name, avatarKey: avatarKey),
        Conversation(),
        'POST',
        '/v1/conversations/{conversation_id}:update',
      );

  /// Disbands a group the user owns.
  Future<void> disbandGroup(Int64 conversationId) => _call(
    Command.COMMAND_DISBAND_GROUP,
    DisbandGroupRequest(conversationId: conversationId),
    DisbandGroupResponse(),
    'POST',
    '/v1/conversations/{conversation_id}:disband',
  );

  /// Hides a conversation from the user's list until it has news, or until
  /// [unhideConversation].
  Future<void> hideConversation(Int64 conversationId) => _call(
    Command.COMMAND_HIDE_CONVERSATION,
    HideConversationRequest(conversationId: conversationId),
    HideConversationResponse(),
    'POST',
    '/v1/conversations/{conversation_id}:hide',
  );

  /// Puts a conversation that the user hid back on their list, on all their
  /// devices. One that is not hidden stays as it is. A lark that does not
  /// have it yet fails with [unsupportedCode].
  Future<void> unhideConversation(Int64 conversationId) => _call(
    Command.COMMAND_UNHIDE_CONVERSATION,
    UnhideConversationRequest(conversationId: conversationId),
    UnhideConversationResponse(),
    'POST',
    '/v1/conversations/{conversation_id}:unhide',
  );

  /// Mutes or unmutes a conversation's push notifications.
  Future<void> setMuted(Int64 conversationId, bool muted) => _call(
    Command.COMMAND_SET_MUTED,
    SetMutedRequest(conversationId: conversationId, muted: muted),
    SetMutedResponse(),
    'POST',
    '/v1/conversations/{conversation_id}:setMuted',
  );

  /// Pins a conversation to the top of the user's list, or unpins it, and
  /// returns since when it is pinned, null when it is not.
  Future<DateTime?> setPinned(Int64 conversationId, bool pinned) async {
    final r = await _call(
      Command.COMMAND_SET_PINNED,
      SetPinnedRequest(conversationId: conversationId, pinned: pinned),
      SetPinnedResponse(),
      'POST',
      '/v1/conversations/{conversation_id}:setPinned',
    );
    return r.hasPinTime() ? r.pinTime.toDateTime() : null;
  }

  /// Returns a page of a conversation's members.
  Future<ListMembersResponse> listMembers(
    Int64 conversationId, {
    int pageSize = 0,
    String pageToken = '',
  }) => _call(
    Command.COMMAND_LIST_MEMBERS,
    ListMembersRequest(conversationId: conversationId, pageSize: pageSize, pageToken: pageToken),
    ListMembersResponse(),
    'GET',
    '/v1/conversations/{conversation_id}/members',
  );

  /// Every member of a conversation, fetching pages as needed.
  Stream<Member> members(Int64 conversationId, {int pageSize = 100}) => pages(
    (token) => listMembers(conversationId, pageSize: pageSize, pageToken: token),
    (r) => (r.members, r.nextPageToken),
  );

  /// Adds members to a group.
  Future<List<String>> addMembers(Int64 conversationId, List<String> userIds) async => (await _call(
    Command.COMMAND_ADD_MEMBERS,
    AddMembersRequest(conversationId: conversationId, userIds: userIds),
    AddMembersResponse(),
    'POST',
    '/v1/conversations/{conversation_id}/members',
  )).addedIds;

  /// Removes a member from a group.
  Future<void> removeMember(Int64 conversationId, String userId) => _call(
    Command.COMMAND_REMOVE_MEMBER,
    RemoveMemberRequest(conversationId: conversationId, userId: userId),
    RemoveMemberResponse(),
    'POST',
    '/v1/conversations/{conversation_id}/members/{user_id}:remove',
  );

  /// Leaves a group.
  Future<void> leaveConversation(Int64 conversationId) => _call(
    Command.COMMAND_LEAVE_CONVERSATION,
    LeaveConversationRequest(conversationId: conversationId),
    LeaveConversationResponse(),
    'POST',
    '/v1/conversations/{conversation_id}:leave',
  );

  /// Makes a member an admin or a plain member.
  Future<void> setMemberRole(Int64 conversationId, String userId, Role role) => _call(
    Command.COMMAND_SET_MEMBER_ROLE,
    SetMemberRoleRequest(conversationId: conversationId, userId: userId, role: role),
    SetMemberRoleResponse(),
    'POST',
    '/v1/conversations/{conversation_id}/members/{user_id}:setRole',
  );

  /// Hands a group to another member.
  Future<void> transferOwnership(Int64 conversationId, String userId) => _call(
    Command.COMMAND_TRANSFER_OWNERSHIP,
    TransferOwnershipRequest(conversationId: conversationId, userId: userId),
    TransferOwnershipResponse(),
    'POST',
    '/v1/conversations/{conversation_id}:transferOwnership',
  );

  /// Silences a member of a group until a time, or with null lets them
  /// speak again. The owner silences admins and members, admins members.
  Future<void> setMemberSilence(Int64 conversationId, String userId, DateTime? until) => _call(
    Command.COMMAND_SET_MEMBER_SILENCE,
    SetMemberSilenceRequest(
      conversationId: conversationId,
      userId: userId,
      until: _timestamp(until),
      clear_4: until == null ? true : null,
    ),
    SetMemberSilenceResponse(),
    'POST',
    '/v1/conversations/{conversation_id}/members/{user_id}:silence',
  );

  /// Leaves speaking in a group to its owner and admins, or lets everyone
  /// speak again. The owner only.
  Future<Conversation> setGroupSilence(Int64 conversationId, bool silenceAll) => _call(
    Command.COMMAND_SET_GROUP_SILENCE,
    SetGroupSilenceRequest(conversationId: conversationId, silenceAll: silenceAll),
    Conversation(),
    'POST',
    '/v1/conversations/{conversation_id}:setSilence',
  );

  /// Asks where to upload an attachment; upload to the returned URL
  /// directly, then send a message with its key.
  Future<CreateUploadResponse> createUpload(CreateUploadRequest req) => _call(
    Command.COMMAND_CREATE_UPLOAD,
    req,
    CreateUploadResponse(),
    'POST',
    '/v1/conversations/{conversation_id}/uploads',
  );

  /// Returns a short-lived download URL of an attachment.
  Future<GetDownloadURLResponse> getDownloadUrl(Int64 conversationId, String key) => _call(
    Command.COMMAND_GET_DOWNLOAD_URL,
    GetDownloadURLRequest(conversationId: conversationId, key: key),
    GetDownloadURLResponse(),
    'GET',
    '/v1/conversations/{conversation_id}/downloads',
  );

  /// Starts a stream: a text message the user writes a piece at a time,
  /// which finishing posts. Starting again with the same `clientMsgId`
  /// returns the same stream with `duplicate`. [StreamWriter] numbers the
  /// pieces and retries for you.
  Future<StartStreamResponse> startStream(StartStreamRequest req) => _call(
    Command.COMMAND_START_STREAM,
    req,
    StartStreamResponse(),
    'POST',
    '/v1/conversations/{conversation_id}/streams',
  );

  /// Appends piece [index] to the user's stream. An index below the
  /// stream's next index is a retry and changes nothing; one above it fails
  /// with LARK_STREAM_OUT_OF_ORDER.
  Future<AppendStreamResponse> appendStream(
    Int64 conversationId,
    Int64 streamId,
    int index,
    String text,
  ) => _call(
    Command.COMMAND_APPEND_STREAM,
    AppendStreamRequest(
      conversationId: conversationId,
      streamId: streamId,
      index: index,
      text: text,
    ),
    AppendStreamResponse(),
    'POST',
    '/v1/conversations/{conversation_id}/streams/{stream_id}:append',
  );

  /// Posts the stream's text as a TEXT message, given the number of pieces
  /// appended. Finishing again returns the message.
  Future<FinishStreamResponse> finishStream(Int64 conversationId, Int64 streamId, int nextIndex) =>
      _call(
        Command.COMMAND_FINISH_STREAM,
        FinishStreamRequest(
          conversationId: conversationId,
          streamId: streamId,
          nextIndex: nextIndex,
        ),
        FinishStreamResponse(),
        'POST',
        '/v1/conversations/{conversation_id}/streams/{stream_id}:finish',
      );

  /// Ends the user's stream without a message.
  Future<LarkStream> abortStream(Int64 conversationId, Int64 streamId) => _call(
    Command.COMMAND_ABORT_STREAM,
    AbortStreamRequest(conversationId: conversationId, streamId: streamId),
    LarkStream(),
    'POST',
    '/v1/conversations/{conversation_id}/streams/{stream_id}:abort',
  );

  /// Returns the conversation's active streams with their text so far,
  /// the oldest first. Those whose texts do not fit into one answer come with
  /// further calls.
  Future<List<LarkStream>> listStreams(Int64 conversationId) => pages(
    (token) => _call(
      Command.COMMAND_LIST_STREAMS,
      ListStreamsRequest(conversationId: conversationId, pageToken: token),
      ListStreamsResponse(),
      'GET',
      '/v1/conversations/{conversation_id}/streams',
    ),
    (r) => (r.streams, r.nextPageToken),
  ).toList();

  /// Returns a stream of the conversation, active, or ended within lark's
  /// `streams.retention`.
  Future<LarkStream> getStream(Int64 conversationId, Int64 streamId) => _call(
    Command.COMMAND_GET_STREAM,
    GetStreamRequest(conversationId: conversationId, streamId: streamId),
    LarkStream(),
    'GET',
    '/v1/conversations/{conversation_id}/streams/{stream_id}',
  );

  /// Uploads a file of [size] bytes from [data] to the conversation's
  /// storage and returns the [Attachment] to send. It asks lark for a
  /// presigned PUT, sends the bytes straight to the store with the signed
  /// headers, past any gateway and without the user's token, and reports the
  /// bytes that the HTTP client took so far to [onProgress]. The client takes
  /// them as the network does; in a browser it takes them all before they
  /// leave.
  Future<Attachment> upload(
    Int64 conversationId,
    MessageKind kind,
    String contentType,
    Stream<List<int>> data,
    int size, {
    String name = '',
    int width = 0,
    int height = 0,
    int durationMs = 0,
    String caption = '',
    void Function(int sent, int total)? onProgress,
  }) async {
    final target = await createUpload(
      CreateUploadRequest(
        conversationId: conversationId,
        kind: kind,
        contentType: contentType,
        size: Int64(size),
        method: UploadMethod.UPLOAD_METHOD_PUT,
      ),
    );
    try {
      await sendToStorage(
        _upload,
        method: target.method.isEmpty ? 'PUT' : target.method,
        url: Uri.parse(target.url),
        headers: {'Content-Type': contentType, ...target.headers},
        data: data,
        size: size,
        onSent: (sent) => onProgress?.call(sent, size),
      );
    } on SourceFailure catch (e) {
      e.raise();
    }
    return Attachment(
      key: target.key,
      contentType: contentType,
      size: Int64(size),
      name: name,
      width: width,
      height: height,
      durationMs: durationMs,
      caption: caption,
    );
  }

  /// Uploads [bytes] with [upload] and sends them as a message of [kind]
  /// with [clientMsgId], so that a retry after a lost answer posts once.
  Future<SendMessageResponse> sendAttachment(
    Int64 conversationId,
    String clientMsgId,
    MessageKind kind,
    String contentType,
    Uint8List bytes, {
    String name = '',
    int width = 0,
    int height = 0,
    int durationMs = 0,
    String caption = '',
    void Function(int sent, int total)? onProgress,
  }) async {
    final attachment = await upload(
      conversationId,
      kind,
      contentType,
      Stream.value(bytes),
      bytes.length,
      name: name,
      width: width,
      height: height,
      durationMs: durationMs,
      caption: caption,
      onProgress: onProgress,
    );
    return sendMessage(
      SendMessageRequest(
        conversationId: conversationId,
        clientMsgId: clientMsgId,
        kind: kind,
        attachment: attachment,
      ),
    );
  }

  /// Closes the HTTP client.
  void close() {
    _http.close();
    _upload.close();
  }
}

/// A decoded push of lark.
sealed class LarkPush {
  const LarkPush();

  /// Decodes a push frame, or returns null for one that is not lark's, of a
  /// kind that sail does not know, or that does not decode: a newer lark
  /// must not end the stream of pushes.
  static LarkPush? decode(Frame f) {
    try {
      return _decode(f.command, f.payload);
    } on InvalidProtocolBufferException {
      return null;
    }
  }

  static LarkPush? _decode(int command, Uint8List p) {
    return switch (command) {
      0x00018001 => MessagePushed(MessagePush.fromBuffer(p)),
      0x00018002 => ConversationNoticed(ConversationNotice.fromBuffer(p)),
      0x00018003 => ReadReceipted(ReadReceipt.fromBuffer(p)),
      0x00018004 => TypingNoticed(TypingNotice.fromBuffer(p)),
      0x00018005 => ChangeNoticed(ChangeNotice.fromBuffer(p)),
      0x00018006 => StreamDeltaPushed(StreamDelta.fromBuffer(p)),
      0x00018007 => StreamNoticed(StreamNotice.fromBuffer(p)),
      _ => null,
    };
  }
}

/// A message or event of a conversation, with its seq.
final class MessagePushed extends LarkPush {
  /// Wraps the push.
  const MessagePushed(this.push);

  /// The push.
  final MessagePush push;
}

/// A large group has messages up to max_seq to pull.
final class ConversationNoticed extends LarkPush {
  /// Wraps the notice.
  const ConversationNoticed(this.notice);

  /// The notice.
  final ConversationNotice notice;
}

/// Another member read up to a seq.
final class ReadReceipted extends LarkPush {
  /// Wraps the receipt.
  const ReadReceipted(this.receipt);

  /// The receipt.
  final ReadReceipt receipt;
}

/// Another member is typing, or stopped.
final class TypingNoticed extends LarkPush {
  /// Wraps the notice.
  const TypingNoticed(this.notice);

  /// The notice.
  final TypingNotice notice;
}

/// The user's change log grew: sync.
final class ChangeNoticed extends LarkPush {
  /// Wraps the notice.
  const ChangeNoticed(this.notice);

  /// The notice.
  final ChangeNotice notice;
}

/// A piece of a stream, or its whole text with `replace`.
final class StreamDeltaPushed extends LarkPush {
  /// Wraps the delta.
  const StreamDeltaPushed(this.delta);

  /// The delta.
  final StreamDelta delta;
}

/// A stream started, or ended with its state.
final class StreamNoticed extends LarkPush {
  /// Wraps the notice.
  const StreamNoticed(this.notice);

  /// The notice.
  final StreamNotice notice;
}
