import 'dart:async';
import 'dart:typed_data';

import 'package:fixnum/fixnum.dart';
import 'package:http/http.dart' as http;
import 'package:protobuf/protobuf.dart';

import '../connection.dart';
import '../errors.dart';
import '../frame.dart';
import '../http_json.dart';
import '../proto/lark/chat/v1/chat.pb.dart';
import '../proto/lark/chat/v1/resources.pb.dart' hide Stream;
import '../proto/lark/chat/v1/resources.pb.dart' as res show Stream;
import '../proto/lark/chat/v1/socket.pb.dart';

/// lark's `Stream` message: a text that its sender writes a piece at a
/// time. `package:sail/sail.dart` exports it under this name, since `Stream`
/// is Dart's; `package:sail/lark.dart` has it as `Stream` too.
typedef LarkStream = res.Stream;

/// lark's chat API for a signed-in user.
///
/// Every method goes over the [PierConnection] while it is connected and
/// over HTTP otherwise. A lark older than 0.10, which serves only messages,
/// sync and typing over pier, answers the rest with LARK_UNKNOWN_COMMAND,
/// and the client then calls it over HTTP.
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
  }) : _token = token,
       _http = httpClient ?? http.Client(),
       _upload = uploadClient ?? httpClient ?? http.Client();

  /// lark's HTTP address, such as `https://chat.example.com`.
  final Uri baseUrl;

  /// pier, when the client has a socket.
  final PierConnection? connection;

  /// The `Accept-Language` for lark's error messages.
  final String? language;

  final TokenSource _token;
  final http.Client _http;
  final http.Client _upload;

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
  Future<Conversation> createDirectConversation(String peerId) => _call(
    Command.COMMAND_CREATE_DIRECT_CONVERSATION,
    CreateDirectConversationRequest(peerId: peerId),
    Conversation(),
    'POST',
    '/v1/conversations:direct',
  );

  /// Creates a group owned by the user.
  Future<Conversation> createGroup(String name, List<String> memberIds, {String avatarKey = ''}) =>
      _call(
        Command.COMMAND_CREATE_GROUP,
        CreateGroupRequest(name: name, memberIds: memberIds, avatarKey: avatarKey),
        Conversation(),
        'POST',
        '/v1/conversations:group',
      );

  /// Returns a conversation of the user.
  Future<Conversation> getConversation(Int64 conversationId) => _call(
    Command.COMMAND_GET_CONVERSATION,
    GetConversationRequest(conversationId: conversationId),
    Conversation(),
    'GET',
    '/v1/conversations/{conversation_id}',
  );

  /// Returns a page of the user's conversations. With [attributeKey] and
  /// [attributeValue], which go together, only those with that attribute,
  /// such as `agent` and `helper`; pass the same filter with each page.
  Future<ListConversationsResponse> listConversations({
    int pageSize = 0,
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
        attributeKey: attributeKey,
        attributeValue: attributeValue,
      ),
      ListConversationsResponse(),
      'GET',
      '/v1/conversations',
    );
  }

  /// Walks every conversation of the user, or with [attributeKey] and
  /// [attributeValue] those with that attribute.
  Stream<Conversation> conversations({
    int pageSize = 100,
    String attributeKey = '',
    String attributeValue = '',
  }) async* {
    var token = '';
    do {
      final page = await listConversations(
        pageSize: pageSize,
        pageToken: token,
        attributeKey: attributeKey,
        attributeValue: attributeValue,
      );
      yield* Stream.fromIterable(page.conversations);
      token = page.nextPageToken;
    } while (token.isNotEmpty);
  }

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

  /// Hides a conversation from the user's list until it has news.
  Future<void> hideConversation(Int64 conversationId) => _call(
    Command.COMMAND_HIDE_CONVERSATION,
    HideConversationRequest(conversationId: conversationId),
    HideConversationResponse(),
    'POST',
    '/v1/conversations/{conversation_id}:hide',
  );

  /// Mutes or unmutes a conversation's push notifications.
  Future<void> setMuted(Int64 conversationId, bool muted) => _call(
    Command.COMMAND_SET_MUTED,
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
  }) => _call(
    Command.COMMAND_LIST_MEMBERS,
    ListMembersRequest(conversationId: conversationId, pageSize: pageSize, pageToken: pageToken),
    ListMembersResponse(),
    'GET',
    '/v1/conversations/{conversation_id}/members',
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
  /// the oldest first.
  Future<List<LarkStream>> listStreams(Int64 conversationId) async => (await _call(
    Command.COMMAND_LIST_STREAMS,
    ListStreamsRequest(conversationId: conversationId),
    ListStreamsResponse(),
    'GET',
    '/v1/conversations/{conversation_id}/streams',
  )).streams;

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
  /// headers, and reports the bytes handed to the HTTP client so far to
  /// [onProgress]. In a browser, the bytes are buffered before they leave.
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
    final req = http.StreamedRequest(
      target.method.isEmpty ? 'PUT' : target.method,
      Uri.parse(target.url),
    )..contentLength = size;
    for (final h in target.headers.entries) {
      if (h.key.toLowerCase() != 'content-length') req.headers[h.key] = h.value;
    }
    req.headers.putIfAbsent('Content-Type', () => contentType);
    final response = _upload.send(req);
    var sent = 0;
    try {
      await for (final chunk in data) {
        req.sink.add(chunk);
        sent += chunk.length;
        onProgress?.call(sent, size);
      }
    } on Object {
      unawaited(req.sink.close());
      response.ignore();
      rethrow;
    }
    unawaited(req.sink.close());
    if (sent != size) {
      response.ignore();
      throw SailException('LARK_INVALID_ARGUMENT', 'The data has $sent bytes, not $size.');
    }
    final res = await response;
    await res.stream.drain<void>();
    if (res.statusCode < 200 || res.statusCode > 299) {
      throw SailException('UPLOAD_FAILED', 'The store refused the upload.', res.statusCode);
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
      _chunks(bytes),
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

  static Stream<List<int>> _chunks(Uint8List bytes) async* {
    const size = 64 * 1024;
    for (var i = 0; i < bytes.length; i += size) {
      yield Uint8List.sublistView(bytes, i, i + size > bytes.length ? bytes.length : i + size);
    }
  }

  /// Closes the HTTP client.
  void close() {
    _http.close();
    if (!identical(_upload, _http)) _upload.close();
  }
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
