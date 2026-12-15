import 'dart:async';
import 'package:fixnum/fixnum.dart';
import 'package:http/http.dart' as http;
import 'package:protobuf/protobuf.dart';

import '../connection.dart';
import '../errors.dart';
import '../frame.dart';
import '../http_json.dart';
import '../proto/lark/chat/v1/chat.pb.dart';
import '../proto/lark/chat/v1/resources.pb.dart';
import '../proto/lark/chat/v1/socket.pb.dart';

/// lark's chat API for a signed-in user.
///
/// The seven methods that pier carries — [sendMessage], [markRead],
/// [typing], [sync], [pullMessages], [recallMessage] and [editMessage] — go
/// over the [PierConnection] while it is connected and over HTTP otherwise.
/// The rest of lark's API, such as creating conversations and managing
/// members, goes over HTTP.
class LarkClient {
  /// Creates a client of lark at [baseUrl] that authenticates with the
  /// access tokens of [token] and prefers [connection] when given.
  LarkClient({
    required this.baseUrl,
    required TokenSource token,
    this.connection,
    http.Client? httpClient,
    this.language,
  }) : _token = token,
       _http = httpClient ?? http.Client();

  /// lark's HTTP address, such as `https://chat.example.com`.
  final Uri baseUrl;

  /// pier, when the client has a socket.
  final PierConnection? connection;

  /// The `Accept-Language` for lark's error messages.
  final String? language;

  final TokenSource _token;
  final http.Client _http;

  /// lark's pushes, decoded: messages, notices, receipts and typing.
  Stream<LarkPush> get pushes => (connection?.pushes ?? const Stream<Frame>.empty())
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
    final token = await _token();
    final json = req.toProto3Json()! as Map<String, Object?>;
    var url = baseUrl.resolve(_expand(path, json));
    Object? body;
    if (method == 'GET') {
      final q = <String, String>{
        for (final e in json.entries)
          if (e.value is String || e.value is num || e.value is bool) e.key: '${e.value}',
      };
      if (q.isNotEmpty) url = url.replace(queryParameters: q);
    } else {
      body = json;
    }
    final j = await callJson(
      _http,
      method,
      url,
      headers: {'Authorization': 'Bearer ${token.value}', 'Accept-Language': ?language},
      body: body,
    );
    return res..mergeFromProto3Json(j, ignoreUnknownFields: true);
  }

  /// Fills `{field}` path templates from the request, removing the fields
  /// from [json].
  static String _expand(String path, Map<String, Object?> json) =>
      path.replaceAllMapped(RegExp(r'\{(\w+)\}'), (m) {
        final camel = m[1]!.replaceAllMapped(RegExp(r'_(\w)'), (c) => c[1]!.toUpperCase());
        final v = json.remove(camel);
        return Uri.encodeComponent('${v ?? 0}');
      });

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

  /// Moves the read position forward.
  Future<MarkReadResponse> markRead(Int64 conversationId, Int64 seq) => _call(
    Command.COMMAND_MARK_READ,
    MarkReadRequest(conversationId: conversationId, seq: seq),
    MarkReadResponse(),
    'POST',
    '/v1/conversations/{conversation_id}:markRead',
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

  /// Edits a text message.
  Future<EditMessageResponse> editMessage(EditMessageRequest req) => _call(
    Command.COMMAND_EDIT_MESSAGE,
    req,
    EditMessageResponse(),
    'POST',
    '/v1/conversations/{conversation_id}/messages/{seq}:edit',
  );

  /// Returns the direct conversation with [peerId], creating it if needed.
  Future<Conversation> createDirectConversation(String peerId) => _http1(
    CreateDirectConversationRequest(peerId: peerId),
    Conversation(),
    'POST',
    '/v1/conversations:direct',
  );

  /// Creates a group owned by the user.
  Future<Conversation> createGroup(String name, List<String> memberIds, {String avatarKey = ''}) =>
      _http1(
        CreateGroupRequest(name: name, memberIds: memberIds, avatarKey: avatarKey),
        Conversation(),
        'POST',
        '/v1/conversations:group',
      );

  /// Returns a conversation of the user.
  Future<Conversation> getConversation(Int64 conversationId) => _http1(
    GetConversationRequest(conversationId: conversationId),
    Conversation(),
    'GET',
    '/v1/conversations/{conversation_id}',
  );

  /// Returns a page of the user's conversations.
  Future<ListConversationsResponse> listConversations({int pageSize = 0, String pageToken = ''}) =>
      _http1(
        ListConversationsRequest(pageSize: pageSize, pageToken: pageToken),
        ListConversationsResponse(),
        'GET',
        '/v1/conversations',
      );

  /// Walks every conversation of the user.
  Stream<Conversation> conversations({int pageSize = 100}) async* {
    var token = '';
    do {
      final page = await listConversations(pageSize: pageSize, pageToken: token);
      yield* Stream.fromIterable(page.conversations);
      token = page.nextPageToken;
    } while (token.isNotEmpty);
  }

  /// Renames a group or changes its picture.
  Future<Conversation> updateGroup(Int64 conversationId, {String? name, String? avatarKey}) =>
      _http1(
        UpdateGroupRequest(conversationId: conversationId, name: name, avatarKey: avatarKey),
        Conversation(),
        'POST',
        '/v1/conversations/{conversation_id}:update',
      );

  /// Disbands a group the user owns.
  Future<void> disbandGroup(Int64 conversationId) => _http1(
    DisbandGroupRequest(conversationId: conversationId),
    DisbandGroupResponse(),
    'POST',
    '/v1/conversations/{conversation_id}:disband',
  );

  /// Hides a conversation from the user's list until it has news.
  Future<void> hideConversation(Int64 conversationId) => _http1(
    HideConversationRequest(conversationId: conversationId),
    HideConversationResponse(),
    'POST',
    '/v1/conversations/{conversation_id}:hide',
  );

  /// Mutes or unmutes a conversation's push notifications.
  Future<void> setMuted(Int64 conversationId, bool muted) => _http1(
    SetMutedRequest(conversationId: conversationId, muted: muted),
    SetMutedResponse(),
    'POST',
    '/v1/conversations/{conversation_id}:setMuted',
  );

  /// Returns a page of a conversation's members.
  Future<ListMembersResponse> listMembers(
    Int64 conversationId, {
    int pageSize = 0,
    String pageToken = '',
  }) => _http1(
    ListMembersRequest(conversationId: conversationId, pageSize: pageSize, pageToken: pageToken),
    ListMembersResponse(),
    'GET',
    '/v1/conversations/{conversation_id}/members',
  );

  /// Adds members to a group.
  Future<List<String>> addMembers(Int64 conversationId, List<String> userIds) async =>
      (await _http1(
        AddMembersRequest(conversationId: conversationId, userIds: userIds),
        AddMembersResponse(),
        'POST',
        '/v1/conversations/{conversation_id}/members',
      )).addedIds;

  /// Removes a member from a group.
  Future<void> removeMember(Int64 conversationId, String userId) => _http1(
    RemoveMemberRequest(conversationId: conversationId, userId: userId),
    RemoveMemberResponse(),
    'POST',
    '/v1/conversations/{conversation_id}/members/{user_id}:remove',
  );

  /// Leaves a group.
  Future<void> leaveConversation(Int64 conversationId) => _http1(
    LeaveConversationRequest(conversationId: conversationId),
    LeaveConversationResponse(),
    'POST',
    '/v1/conversations/{conversation_id}:leave',
  );

  /// Makes a member an admin or a plain member.
  Future<void> setMemberRole(Int64 conversationId, String userId, Role role) => _http1(
    SetMemberRoleRequest(conversationId: conversationId, userId: userId, role: role),
    SetMemberRoleResponse(),
    'POST',
    '/v1/conversations/{conversation_id}/members/{user_id}:setRole',
  );

  /// Hands a group to another member.
  Future<void> transferOwnership(Int64 conversationId, String userId) => _http1(
    TransferOwnershipRequest(conversationId: conversationId, userId: userId),
    TransferOwnershipResponse(),
    'POST',
    '/v1/conversations/{conversation_id}:transferOwnership',
  );

  /// Asks where to upload an attachment; upload to the returned URL
  /// directly, then send a message with its key.
  Future<CreateUploadResponse> createUpload(CreateUploadRequest req) =>
      _http1(req, CreateUploadResponse(), 'POST', '/v1/conversations/{conversation_id}/uploads');

  /// Returns a short-lived download URL of an attachment.
  Future<GetDownloadURLResponse> getDownloadUrl(Int64 conversationId, String key) => _http1(
    GetDownloadURLRequest(conversationId: conversationId, key: key),
    GetDownloadURLResponse(),
    'GET',
    '/v1/conversations/{conversation_id}/downloads',
  );

  /// Closes the HTTP client.
  void close() => _http.close();
}

/// A decoded push of lark.
sealed class LarkPush {
  const LarkPush();

  /// Decodes a push frame, or returns null for one that is not lark's.
  static LarkPush? decode(Frame f) {
    final p = f.payload;
    return switch (f.command) {
      0x00018001 => MessagePushed(MessagePush.fromBuffer(p)),
      0x00018002 => ConversationNoticed(ConversationNotice.fromBuffer(p)),
      0x00018003 => ReadReceipted(ReadReceipt.fromBuffer(p)),
      0x00018004 => TypingNoticed(TypingNotice.fromBuffer(p)),
      0x00018005 => ChangeNoticed(ChangeNotice.fromBuffer(p)),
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
