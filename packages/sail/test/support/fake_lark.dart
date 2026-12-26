import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:protobuf/protobuf.dart';
import 'package:protobuf/well_known_types/google/protobuf/timestamp.pb.dart';
import 'package:sail/sail.dart';

/// An error lark answers with.
class LarkError implements Exception {
  LarkError(this.code, [this.status = 400]);
  final String code;
  final int status;
}

class _Conv {
  _Conv(this.id, this.type, this.members, {this.name = ''});
  final Int64 id;
  final ConversationType type;
  final Set<String> members;
  String name;
  final messages = <Message>[];
  final attributes = <String, String>{};
  final byClientId = <String, Message>{};
  final readSeq = <String, Int64>{};
  final cleared = <String, Int64>{};
  final pinned = <String, Timestamp>{};
  final hidden = <String>{};
  final marked = <String>{};
  final silenced = <String, Timestamp>{};
  final reactions = <Int64, Map<String, Set<String>>>{};
  String owner = '';
  bool silenceAll = false;
  int activity = 0;
  DateTime updated = DateTime.now().toUtc();
  Int64 get maxSeq => messages.isEmpty ? Int64.ZERO : messages.last.seq;
}

/// What lark would do, in memory: conversations, numbered messages,
/// idempotent sends, a per-user change log and the sync cursor.
class FakeLark {
  final _convs = <Int64, _Conv>{};
  final _changes = <String, List<(int, Change)>>{};
  int _clock = 0;
  var _nextId = Int64(7000);

  /// Delivers a push to a user's connections, except [exceptSession].
  void Function(String user, int command, Uint8List payload, {String? exceptSession})? deliver;

  /// Sends that fail with this code before being stored, once each.
  final failNextSends = <String>[];

  /// Cursors older than this counter fail with LARK_CURSOR_EXPIRED.
  int expireCursorsBefore = 0;

  /// Runs after the next Sync was answered, once: what happens between a
  /// device's Sync and its next call.
  void Function()? afterNextSync;

  /// Whether lark is one from before MarkUnread, UnhideConversation and
  /// client_group_id.
  bool old = false;

  /// The groups made with a client_group_id, by user and ID.
  final clientGroups = <String, Int64>{};

  /// How many PullMessages calls lark answered.
  int pulls = 0;

  /// How many sends lark stored.
  int stored = 0;

  /// The commands that came over pier.
  final pierCommands = <int>[];

  /// The uploads lark presigned, by key.
  final uploads = <String, CreateUploadRequest>{};

  /// Streams, by ID.
  final streams = <Int64, LarkStream>{};

  /// Deltas to leave undelivered, as frames are at most once.
  int dropDeltas = 0;

  /// The most messages of a page, whatever was asked for, as lark ends one that
  /// would not fit through a WebSocket.
  int mostPerPage = 200;

  /// Groups with more members get no deltas, as lark's
  /// delivery.full_push_limit.
  int fullPushLimit = 100;

  /// Appends that lark applies but whose answer is lost, once each.
  int loseAppendAnswers = 0;

  /// How many AppendStream calls lark answered or lost.
  int appends = 0;

  /// The ListStreams calls, by conversation.
  final listedStreams = <Int64>[];

  Int64 createDirect(String a, String b) {
    for (final c in _convs.values) {
      if (c.type == ConversationType.CONVERSATION_TYPE_DIRECT && c.members.containsAll([a, b])) {
        return c.id;
      }
    }
    final c = _Conv(_id(), ConversationType.CONVERSATION_TYPE_DIRECT, {a, b});
    _convs[c.id] = c;
    for (final u in c.members) {
      _change(u, Change(type: ChangeType.CHANGE_TYPE_JOINED, conversationId: c.id));
    }
    return c.id;
  }

  Int64 createGroup(String owner, String name, List<String> members) {
    final c = _Conv(_id(), ConversationType.CONVERSATION_TYPE_GROUP, {
      owner,
      ...members,
    }, name: name)..owner = owner;
    _convs[c.id] = c;
    for (final u in c.members) {
      _change(u, Change(type: ChangeType.CHANGE_TYPE_JOINED, conversationId: c.id));
    }
    return c.id;
  }

  Int64 _id() => _nextId += 1;

  /// Deletes a conversation with its messages.
  void delete(Int64 conv) => _convs.remove(conv);

  /// Removes a member from a group.
  void remove(Int64 conv, String user) {
    _convs[conv]!.members.remove(user);
    _change(user, Change(type: ChangeType.CHANGE_TYPE_REMOVED, conversationId: conv));
  }

  void _change(String user, Change ch) {
    _clock++;
    ch
      ..seq = Int64(_clock)
      ..time = Timestamp.fromDateTime(DateTime.now().toUtc());
    (_changes[user] ??= []).add((_clock, ch));
  }

  /// Adds a message as [sender] without pushing it: what a device that was
  /// offline missed.
  Message post(Int64 conv, String sender, String text, {bool push = false}) {
    final res = send(
      sender,
      SendMessageRequest(
        conversationId: conv,
        kind: MessageKind.MESSAGE_KIND_TEXT,
        text: text,
        clientMsgId: 'srv-${_clock + 1}-$sender-${text.hashCode}',
      ),
      push: push,
    );
    return res.message;
  }

  SendMessageResponse send(
    String user,
    SendMessageRequest req, {
    bool push = true,
    String? session,
  }) {
    var id = req.conversationId;
    if (id == Int64.ZERO) {
      if (req.peerId.isEmpty) throw LarkError('INVALID_ARGUMENT');
      id = createDirect(user, req.peerId);
    }
    final c = _member(user, id);
    if (failNextSends.isNotEmpty) throw LarkError(failNextSends.removeAt(0), 503);
    final key = '$user/${req.clientMsgId}';
    final dup = c.byClientId[key];
    if (dup != null) return SendMessageResponse(message: dup, duplicate: true);
    final m = Message(
      senderId: user,
      kind: req.kind,
      clientMsgId: req.clientMsgId,
      text: req.text,
      attachment: req.hasAttachment() ? req.attachment : null,
      mentions: req.mentions,
      replyToSeq: req.replyToSeq,
      createTime: Timestamp.fromDateTime(DateTime.now().toUtc()),
    );
    return _postNamed(c, m, user: user, key: key, push: push, session: session);
  }

  SendMessageResponse _postNamed(
    _Conv c,
    Message m, {
    String? user,
    String? key,
    bool push = true,
    String? session,
  }) {
    m
      ..messageId = _id()
      ..seq = c.maxSeq + 1
      ..conversationId = c.id;
    c.messages.add(m);
    if (key != null) c.byClientId[key] = m;
    c.activity = ++_clock;
    c.updated = DateTime.now().toUtc();
    if (m.kind != MessageKind.MESSAGE_KIND_REACTION && !m.isAttributesChange) c.hidden.clear();
    if (m.countsAsUnread) c.marked.remove(m.senderId);
    stored++;
    if (push) {
      for (final u in c.members) {
        deliver?.call(
          u,
          0x00018001,
          MessagePush(message: m, conversationType: c.type).writeToBuffer(),
          exceptSession: u == user ? session : null,
        );
      }
    }
    return SendMessageResponse(message: m);
  }

  /// What AdminService.SetConversationAttributes does: replaces the
  /// attributes and posts an ATTRIBUTES_CHANGED system message.
  Message setAttributes(Int64 conv, Map<String, String> attributes, {bool push = true}) {
    final c = _convs[conv]!;
    c.attributes
      ..clear()
      ..addAll(attributes);
    return _postNamed(
      c,
      Message(
        kind: MessageKind.MESSAGE_KIND_SYSTEM,
        system: SystemEvent(
          type: SystemEventType.SYSTEM_EVENT_TYPE_ATTRIBUTES_CHANGED,
          attributes: attributes.entries,
        ),
        createTime: Timestamp.fromDateTime(DateTime.now().toUtc()),
      ),
      push: push,
    ).message;
  }

  void _own(String user, _Conv c, Change ch, String? session) {
    _change(user, ch..conversationId = c.id);
    deliver?.call(
      user,
      0x00018005,
      ChangeNotice(conversationId: c.id, type: ch.type).writeToBuffer(),
      exceptSession: session,
    );
  }

  static Timestamp now() => Timestamp.fromDateTime(DateTime.now().toUtc());

  SetPinnedResponse setPinned(String user, SetPinnedRequest req, {String? session}) {
    final c = _member(user, req.conversationId);
    if (req.pinned) {
      c.pinned.putIfAbsent(user, now);
    } else {
      c.pinned.remove(user);
    }
    final time = c.pinned[user];
    _own(
      user,
      c,
      Change(type: ChangeType.CHANGE_TYPE_PINNED, pinned: req.pinned, pinTime: time),
      session,
    );
    return SetPinnedResponse(pinTime: time);
  }

  MarkUnreadResponse markUnread(String user, MarkUnreadRequest req, {String? session}) {
    final c = _member(user, req.conversationId);
    if (c.marked.add(user)) {
      _own(user, c, Change(type: ChangeType.CHANGE_TYPE_MARKED_UNREAD), session);
    }
    return MarkUnreadResponse();
  }

  HideConversationResponse hide(String user, HideConversationRequest req, {String? session}) {
    final c = _member(user, req.conversationId);
    c.hidden.add(user);
    _own(user, c, Change(type: ChangeType.CHANGE_TYPE_HIDDEN), session);
    return HideConversationResponse();
  }

  UnhideConversationResponse unhide(String user, UnhideConversationRequest req, {String? session}) {
    final c = _member(user, req.conversationId);
    if (c.hidden.remove(user)) {
      _own(user, c, Change(type: ChangeType.CHANGE_TYPE_UNHIDDEN), session);
    }
    return UnhideConversationResponse();
  }

  Int64 _unread(_Conv c, String user) {
    final read = c.readSeq[user] ?? Int64.ZERO;
    return Int64(
      c.messages.where((m) => m.seq > read && m.senderId != user && m.countsAsUnread).length,
    );
  }

  ClearHistoryResponse clearHistory(String user, ClearHistoryRequest req, {String? session}) {
    final c = _member(user, req.conversationId);
    if (req.throughSeq > c.maxSeq) throw LarkError('LARK_INVALID_ARGUMENT');
    if (req.throughSeq > (c.cleared[user] ?? Int64.ZERO)) c.cleared[user] = req.throughSeq;
    if (req.throughSeq > (c.readSeq[user] ?? Int64.ZERO)) c.readSeq[user] = req.throughSeq;
    final res = ClearHistoryResponse(
      clearedThrough: c.cleared[user],
      readSeq: c.readSeq[user],
      unreadCount: _unread(c, user),
    );
    _own(
      user,
      c,
      Change(
        type: ChangeType.CHANGE_TYPE_CLEARED,
        clearedThrough: res.clearedThrough,
        readSeq: res.readSeq,
        unreadCount: res.unreadCount,
      ),
      session,
    );
    return res;
  }

  SetMemberSilenceResponse silence(String user, SetMemberSilenceRequest req, {String? session}) {
    final c = _member(user, req.conversationId);
    if (req.hasUntil() == req.clear_4) throw LarkError('LARK_INVALID_ARGUMENT');
    if (req.hasUntil()) {
      c.silenced[req.userId] = req.until;
    } else {
      c.silenced.remove(req.userId);
    }
    for (final u in {req.userId, c.owner}) {
      _own(
        u,
        c,
        Change(
          type: ChangeType.CHANGE_TYPE_SILENCED,
          userId: req.userId,
          silenceUntil: req.hasUntil() ? req.until : null,
        ),
        session,
      );
    }
    return SetMemberSilenceResponse();
  }

  Conversation silenceGroup(String user, SetGroupSilenceRequest req, {String? session}) {
    final c = _member(user, req.conversationId)..silenceAll = req.silenceAll;
    _system(
      c,
      user,
      SystemEvent(
        type: SystemEventType.SYSTEM_EVENT_TYPE_SILENCE_CHANGED,
        silenceAll: req.silenceAll,
      ),
      session,
    );
    return conversation(user, c.id);
  }

  Conversation updateGroup(String user, UpdateGroupRequest req, {String? session}) {
    final c = _member(user, req.conversationId);
    if (req.hasName()) c.name = req.name;
    _system(
      c,
      user,
      SystemEvent(type: SystemEventType.SYSTEM_EVENT_TYPE_UPDATED, name: c.name),
      session,
    );
    return conversation(user, c.id);
  }

  void _system(_Conv c, String user, SystemEvent e, String? session) => _postNamed(
    c,
    Message(
      senderId: user,
      kind: MessageKind.MESSAGE_KIND_SYSTEM,
      system: e..actorId = user,
      createTime: now(),
    ),
    user: user,
    session: session,
  );

  /// Posts an event as [user], such as one of a kind of tomorrow.
  Message event(Int64 conv, String user, Message m, {bool push = true}) => _postNamed(
    _convs[conv]!,
    m
      ..senderId = user
      ..createTime = now(),
    push: push,
  ).message;

  /// Logs a change of [user]'s, such as one of a type of tomorrow.
  void change(String user, Change ch) => _change(user, ch);

  /// Adds or removes a reaction, and returns its event, or null when it
  /// changes nothing, with the message's reactions.
  (Message?, List<ReactionCount>) react(
    String user,
    Int64 conv,
    Int64 seq,
    String emoji, {
    bool remove = false,
    bool push = true,
    String? session,
  }) {
    final c = _member(user, conv);
    if (!c.messages.any((m) => m.seq == seq && m.countsAsUnread)) {
      throw LarkError('LARK_NOT_REACTABLE');
    }
    final who = (c.reactions[seq] ??= {})[emoji] ??= {};
    final changed = remove ? who.remove(user) : who.add(user);
    if (!changed) return (null, _reactions(c, seq, user));
    final e = _postNamed(
      c,
      Message(
        senderId: user,
        kind: MessageKind.MESSAGE_KIND_REACTION,
        targetSeq: seq,
        reaction: ReactionChange(emoji: emoji, removed: remove, count: who.length),
        createTime: now(),
      ),
      user: user,
      push: push,
      session: session,
    ).message;
    return (e, _reactions(c, seq, user));
  }

  List<ReactionCount> _reactions(_Conv c, Int64 seq, String user) => [
    for (final e in (c.reactions[seq] ?? const <String, Set<String>>{}).entries)
      if (e.value.isNotEmpty)
        ReactionCount(emoji: e.key, count: e.value.length, mine: e.value.contains(user)),
  ];

  AddReactionResponse addReaction(String user, AddReactionRequest r, {String? session}) {
    final (e, now) = react(user, r.conversationId, r.seq, r.emoji, session: session);
    return AddReactionResponse(event: e, reactions: now);
  }

  RemoveReactionResponse removeReaction(String user, RemoveReactionRequest r, {String? session}) {
    final (e, now) = react(user, r.conversationId, r.seq, r.emoji, remove: true, session: session);
    return RemoveReactionResponse(event: e, reactions: now);
  }

  ListReactionsResponse listReactions(String user, ListReactionsRequest r) {
    final c = _member(user, r.conversationId);
    final all = [
      for (final e in (c.reactions[r.seq] ?? const <String, Set<String>>{}).entries)
        if (r.emoji.isEmpty || r.emoji == e.key)
          for (final u in e.value) Reaction(userId: u, emoji: e.key),
    ];
    final from = int.parse(r.pageToken.isEmpty ? '0' : r.pageToken);
    // Pages of two, whatever was asked for.
    return ListReactionsResponse(
      reactions: all.skip(from).take(2),
      nextPageToken: all.length > from + 2 ? '${from + 2}' : '',
    );
  }

  SearchMessagesResponse search(String user, SearchMessagesRequest r) {
    final hits = <SearchHit>[
      for (final c in _convs.values)
        if (c.members.contains(user) &&
            (r.conversationId == Int64.ZERO || r.conversationId == c.id))
          for (final m in c.messages)
            if (m.text.contains(r.query) &&
                (r.senderId.isEmpty || m.senderId == r.senderId) &&
                (r.kinds.isEmpty || r.kinds.contains(m.kind)))
              SearchHit(
                message: m,
                highlights: [
                  Highlight(
                    field_1: SearchField.SEARCH_FIELD_TEXT,
                    start: m.text.indexOf(r.query),
                    end: m.text.indexOf(r.query) + r.query.length,
                  ),
                ],
              ),
    ];
    final from = int.parse(r.pageToken.isEmpty ? '0' : r.pageToken);
    return SearchMessagesResponse(
      hits: hits.skip(from).take(r.pageSize == 0 ? 20 : r.pageSize),
      nextPageToken: r.pageSize > 0 && hits.length > from + r.pageSize
          ? '${from + r.pageSize}'
          : '',
    );
  }

  Conversation makeGroup(String user, CreateGroupRequest r) {
    final key = '$user/${r.clientGroupId}';
    if (!old && r.clientGroupId.isNotEmpty && clientGroups[key] != null) {
      return conversation(user, clientGroups[key]!);
    }
    final id = createGroup(user, r.name, r.memberIds);
    clientGroups[key] = id;
    return conversation(user, id);
  }

  void _toMembers(_Conv c, int command, GeneratedMessage payload, String user, String? session) {
    for (final u in c.members) {
      deliver?.call(u, command, payload.writeToBuffer(), exceptSession: u == user ? session : null);
    }
  }

  LarkStream _ownStream(String user, Int64 conv, Int64 id) {
    _member(user, conv);
    final s = streams[id];
    if (s == null || s.conversationId != conv || s.senderId != user) {
      throw LarkError('LARK_STREAM_NOT_FOUND', 404);
    }
    return s;
  }

  void _notice(_Conv c, LarkStream s, String user, String? session) =>
      _toMembers(c, 0x00018007, StreamNotice(stream: s.deepCopy()..text = ''), user, session);

  StartStreamResponse startStream(String user, StartStreamRequest req, {String? session}) {
    final c = _member(user, req.conversationId);
    for (final s in streams.values) {
      if (s.senderId == user && s.clientMsgId == req.clientMsgId) {
        return StartStreamResponse(stream: s.deepCopy(), duplicate: true);
      }
    }
    final s = LarkStream(
      streamId: _id(),
      conversationId: c.id,
      senderId: user,
      clientMsgId: req.clientMsgId,
      state: StreamState.STREAM_STATE_ACTIVE,
      replyToSeq: req.replyToSeq,
      mentions: req.mentions,
      createTime: Timestamp.fromDateTime(DateTime.now().toUtc()),
    );
    streams[s.streamId] = s;
    _notice(c, s, user, session);
    return StartStreamResponse(stream: s.deepCopy());
  }

  AppendStreamResponse appendStream(String user, AppendStreamRequest req, {String? session}) {
    appends++;
    final s = _ownStream(user, req.conversationId, req.streamId);
    if (s.state != StreamState.STREAM_STATE_ACTIVE) throw LarkError('LARK_STREAM_ENDED');
    if (req.index < s.nextIndex) {
      if (loseAppendAnswers > 0) {
        loseAppendAnswers--;
        throw LarkError('UNAVAILABLE', 503);
      }
      return AppendStreamResponse(nextIndex: s.nextIndex, duplicate: true);
    }
    if (req.index > s.nextIndex) throw LarkError('LARK_STREAM_OUT_OF_ORDER', 409);
    s
      ..text += req.text
      ..nextIndex += 1;
    final c = _convs[s.conversationId]!;
    if (dropDeltas > 0) {
      dropDeltas--;
    } else if (c.members.length <= fullPushLimit) {
      _toMembers(
        c,
        0x00018006,
        StreamDelta(
          conversationId: c.id,
          streamId: s.streamId,
          senderId: user,
          index: req.index,
          text: req.text,
        ),
        user,
        session,
      );
    }
    if (loseAppendAnswers > 0) {
      loseAppendAnswers--;
      throw LarkError('UNAVAILABLE', 503);
    }
    return AppendStreamResponse(nextIndex: s.nextIndex);
  }

  FinishStreamResponse finishStream(String user, FinishStreamRequest req, {String? session}) {
    final s = _ownStream(user, req.conversationId, req.streamId);
    final c = _convs[s.conversationId]!;
    if (s.state == StreamState.STREAM_STATE_FINISHED) {
      return FinishStreamResponse(
        message: c.messages.firstWhere((m) => m.seq == s.seq),
        duplicate: true,
      );
    }
    if (s.state != StreamState.STREAM_STATE_ACTIVE) throw LarkError('LARK_STREAM_ENDED');
    if (req.nextIndex != s.nextIndex) throw LarkError('LARK_STREAM_OUT_OF_ORDER', 409);
    final m = _postNamed(
      c,
      Message(
        senderId: user,
        kind: MessageKind.MESSAGE_KIND_TEXT,
        clientMsgId: s.clientMsgId,
        text: s.text,
        mentions: s.mentions,
        replyToSeq: s.replyToSeq,
        streamId: s.streamId,
        createTime: Timestamp.fromDateTime(DateTime.now().toUtc()),
      ),
      user: user,
      key: '$user/${s.clientMsgId}',
      push: c.members.length <= fullPushLimit,
      session: session,
    ).message;
    if (c.members.length > fullPushLimit) {
      _toMembers(
        c,
        0x00018002,
        ConversationNotice(conversationId: c.id, maxSeq: m.seq),
        user,
        session,
      );
    }
    s
      ..state = StreamState.STREAM_STATE_FINISHED
      ..seq = m.seq;
    _notice(c, s, user, session);
    return FinishStreamResponse(message: m);
  }

  LarkStream abortStream(String user, AbortStreamRequest req, {String? session}) {
    final s = _ownStream(user, req.conversationId, req.streamId);
    if (s.state != StreamState.STREAM_STATE_ACTIVE) throw LarkError('LARK_STREAM_ENDED');
    s.state = StreamState.STREAM_STATE_ABORTED;
    _notice(_convs[s.conversationId]!, s, user, session);
    return s.deepCopy();
  }

  /// Ends a stream as lark's sweep does when it idles.
  void expire(Int64 id) {
    final s = streams[id]!..state = StreamState.STREAM_STATE_EXPIRED;
    _notice(_convs[s.conversationId]!, s, s.senderId, null);
  }

  ListStreamsResponse listStreams(String user, ListStreamsRequest req) {
    _member(user, req.conversationId);
    listedStreams.add(req.conversationId);
    final after = req.pageToken.isEmpty ? Int64.ZERO : Int64.parseInt(req.pageToken);
    final all = [
      for (final s in streams.values)
        if (s.conversationId == req.conversationId &&
            s.state == StreamState.STREAM_STATE_ACTIVE &&
            s.streamId > after)
          s.deepCopy(),
    ];
    final page = all.take(mostPerPage).toList();
    return ListStreamsResponse(
      streams: page,
      nextPageToken: page.length < all.length ? '${page.last.streamId}' : null,
    );
  }

  LarkStream getStream(String user, GetStreamRequest req) {
    _member(user, req.conversationId);
    final s = streams[req.streamId];
    if (s == null || s.conversationId != req.conversationId) {
      throw LarkError('LARK_STREAM_NOT_FOUND', 404);
    }
    return s.deepCopy();
  }

  _Conv _member(String user, Int64 id) {
    final c = _convs[id];
    if (c == null) throw LarkError('LARK_CONVERSATION_NOT_FOUND', 404);
    if (!c.members.contains(user)) throw LarkError('LARK_NOT_MEMBER', 403);
    return c;
  }

  Conversation conversation(String user, Int64 id) {
    final c = _member(user, id);
    final read = c.readSeq[user] ?? Int64.ZERO;
    return Conversation(
      conversationId: c.id,
      type: c.type,
      name: c.name,
      ownerId: c.owner,
      silenceAll: c.silenceAll,
      maxSeq: c.maxSeq,
      memberCount: c.members.length,
      updateTime: Timestamp.fromDateTime(c.updated),
      attributes: c.attributes.entries,
      peerId: c.type == ConversationType.CONVERSATION_TYPE_DIRECT
          ? c.members.firstWhere((m) => m != user, orElse: () => user)
          : '',
      membership: Membership(
        role: Role.ROLE_MEMBER,
        readSeq: read,
        unreadCount: _unread(c, user),
        clearedThrough: c.cleared[user],
        pinTime: c.pinned[user],
        hidden: c.hidden.contains(user),
        markedUnread: c.marked.contains(user),
        silenceUntil: c.silenced[user],
      ),
    );
  }

  PullMessagesResponse pull(String user, PullMessagesRequest req) {
    pulls++;
    final c = _member(user, req.conversationId);
    final asked = req.limit == 0 ? 50 : req.limit;
    final limit = asked > mostPerPage ? mostPerPage : asked;
    final backward = req.direction == Direction.DIRECTION_BACKWARD;
    var list = c.messages
        .where((m) => backward ? m.seq <= req.fromSeq : m.seq >= req.fromSeq)
        .toList();
    list = [
      for (final m in list)
        if (m.seq > (c.cleared[user] ?? Int64.ZERO))
          m.deepCopy()..reactions.addAll(_reactions(c, m.seq, user)),
    ];
    if (backward) list = list.reversed.toList();
    final more = list.length > limit;
    return PullMessagesResponse(messages: list.take(limit), maxSeq: c.maxSeq, hasMore: more);
  }

  SyncResponse sync(String user, SyncRequest req) {
    if (req.cursor.isEmpty) return SyncResponse(cursor: 'c$_clock');
    final from = int.parse(req.cursor.substring(1));
    if (from < expireCursorsBefore) throw LarkError('LARK_CURSOR_EXPIRED');
    final changes = [
      for (final (n, ch) in _changes[user] ?? const <(int, Change)>[])
        if (n > from) ch,
    ];
    final active = [
      for (final c in _convs.values)
        if (c.members.contains(user) && c.activity > from)
          ConversationActivity(
            conversationId: c.id,
            maxSeq: c.maxSeq,
            type: c.type,
            name: c.name,
            ownerId: c.owner,
            silenceAll: c.silenceAll,
            memberCount: c.members.length,
            updateTime: Timestamp.fromDateTime(c.updated),
            attributes: c.attributes.entries,
          ),
    ];
    final res = SyncResponse(changes: changes, conversations: active, cursor: 'c$_clock');
    final after = afterNextSync;
    afterNextSync = null;
    after?.call();
    return res;
  }

  MarkReadResponse markRead(String user, MarkReadRequest req, {String? session}) {
    final c = _member(user, req.conversationId);
    final seq = req.seq == Int64.ZERO ? c.maxSeq : req.seq;
    if (seq > (c.readSeq[user] ?? Int64.ZERO)) c.readSeq[user] = seq;
    c.marked.remove(user);
    final res = MarkReadResponse(readSeq: c.readSeq[user], unreadCount: _unread(c, user));
    _own(
      user,
      c,
      Change(type: ChangeType.CHANGE_TYPE_READ, readSeq: res.readSeq, unreadCount: res.unreadCount),
      session,
    );
    return res;
  }

  /// Answers a pier command for [user].
  Uint8List handle(String user, int command, Uint8List payload, String session) {
    GeneratedMessage res;
    pierCommands.add(command);
    try {
      res = switch (command) {
        0x00010001 => send(user, SendMessageRequest.fromBuffer(payload), session: session),
        0x00010002 => markRead(user, MarkReadRequest.fromBuffer(payload), session: session),
        0x00010003 => TypingResponse(),
        0x00010004 => sync(user, SyncRequest.fromBuffer(payload)),
        0x00010005 => pull(user, PullMessagesRequest.fromBuffer(payload)),
        0x00010008 => conversation(
          user,
          createDirect(user, CreateDirectConversationRequest.fromBuffer(payload).peerId),
        ),
        0x00010009 => makeGroup(user, CreateGroupRequest.fromBuffer(payload)),
        0x0001000c => updateGroup(user, UpdateGroupRequest.fromBuffer(payload), session: session),
        0x0001000e => hide(user, HideConversationRequest.fromBuffer(payload), session: session),
        0x00010018 => silence(user, SetMemberSilenceRequest.fromBuffer(payload), session: session),
        0x00010019 => silenceGroup(
          user,
          SetGroupSilenceRequest.fromBuffer(payload),
          session: session,
        ),
        0x0001001a => clearHistory(user, ClearHistoryRequest.fromBuffer(payload), session: session),
        0x0001001b => setPinned(user, SetPinnedRequest.fromBuffer(payload), session: session),
        0x00010022 => search(user, SearchMessagesRequest.fromBuffer(payload)),
        0x00010023 => addReaction(user, AddReactionRequest.fromBuffer(payload), session: session),
        0x00010024 => removeReaction(
          user,
          RemoveReactionRequest.fromBuffer(payload),
          session: session,
        ),
        0x00010025 => listReactions(user, ListReactionsRequest.fromBuffer(payload)),
        0x00010028 when !old => report(user, ReportMessagesRequest.fromBuffer(payload)),
        0x00010026 when !old => markUnread(
          user,
          MarkUnreadRequest.fromBuffer(payload),
          session: session,
        ),
        0x00010027 when !old => unhide(
          user,
          UnhideConversationRequest.fromBuffer(payload),
          session: session,
        ),
        0x0001000a => conversation(user, GetConversationRequest.fromBuffer(payload).conversationId),
        0x00010016 => createUpload(user, CreateUploadRequest.fromBuffer(payload)),
        0x0001001c => startStream(user, StartStreamRequest.fromBuffer(payload), session: session),
        0x0001001d => appendStream(user, AppendStreamRequest.fromBuffer(payload), session: session),
        0x0001001e => finishStream(user, FinishStreamRequest.fromBuffer(payload), session: session),
        0x0001001f => abortStream(user, AbortStreamRequest.fromBuffer(payload), session: session),
        0x00010020 => listStreams(user, ListStreamsRequest.fromBuffer(payload)),
        0x00010021 => getStream(user, GetStreamRequest.fromBuffer(payload)),
        _ => throw LarkError('LARK_UNKNOWN_COMMAND'),
      };
    } on InvalidProtocolBufferException {
      throw LarkError('LARK_BAD_PAYLOAD');
    }
    return res.writeToBuffer();
  }

  /// The reports that are open, by who made them.
  final reports = <(String, ReportMessagesRequest)>[];

  /// The app's reports.
  bool takesReports = true;

  /// Reports messages of others to the operators, once while a report of the
  /// same is open.
  ReportMessagesResponse report(String user, ReportMessagesRequest r) {
    final c = _member(user, r.conversationId);
    if (!takesReports) throw LarkError('LARK_REPORTS_UNAVAILABLE');
    if (r.seqs.isEmpty || r.seqs.length > 20 || r.kind.isEmpty || r.note.runes.length > 500) {
      throw LarkError('LARK_INVALID_ARGUMENT');
    }
    for (final seq in r.seqs) {
      final m = c.messages.where((m) => m.seq == seq).firstOrNull;
      if (m == null) throw LarkError('LARK_MESSAGE_NOT_FOUND', 404);
      if (!m.canReport(user)) throw LarkError('LARK_NOT_REPORTABLE');
    }
    final seqs = r.seqs.toSet();
    final first = reports.indexWhere(
      (o) =>
          o.$1 == user &&
          o.$2.conversationId == r.conversationId &&
          o.$2.seqs.toSet().containsAll(seqs) &&
          o.$2.seqs.length == seqs.length,
    );
    if (first >= 0) return ReportMessagesResponse(reportId: Int64(first + 1), duplicate: true);
    reports.add((user, r));
    return ReportMessagesResponse(reportId: Int64(reports.length));
  }

  /// Presigns an upload to https://store.test.
  CreateUploadResponse createUpload(String user, CreateUploadRequest req) {
    _member(user, req.conversationId);
    final key = 'app-1/${req.conversationId}/${uploads.length + 1}';
    uploads[key] = req;
    return CreateUploadResponse(key: key, method: 'PUT', url: 'https://store.test/$key?sig=1')
      ..headers.addAll({'Content-Type': req.contentType, 'x-amz-checksum-sha256': 'abc'});
  }

  /// lark's HTTP API for the users of [tokens], as an http.Client.
  http.Client httpClient(Map<String, String> tokens) => MockClient((r) async {
    final user = tokens[r.headers['Authorization']?.replaceFirst('Bearer ', '')];
    if (user == null) return _problem(LarkError('UNAUTHENTICATED', 401));
    try {
      final body = r.body.isEmpty
          ? <String, Object?>{}
          : jsonDecode(r.body) as Map<String, Object?>;
      final path = r.url.path;
      final seg = path.split('/');
      GeneratedMessage out;
      if (r.method == 'GET' && path == '/v1/conversations') {
        final q = r.url.queryParameters;
        final key = q['attributeKey'] ?? '', value = q['attributeValue'] ?? '';
        if (key.isEmpty != value.isEmpty) throw LarkError('INVALID_ARGUMENT');
        final list = [
          for (final c in _convs.values)
            if (c.members.contains(user) &&
                !c.hidden.contains(user) &&
                (key.isEmpty || c.attributes[key] == value))
              conversation(user, c.id),
        ];
        out = ListConversationsResponse(conversations: list);
      } else if (r.method == 'POST' && path == '/v1/conversations:direct') {
        out = conversation(user, createDirect(user, body['peerId']! as String));
      } else if (r.method == 'POST' && path == '/v1/conversations:group') {
        out = makeGroup(user, CreateGroupRequest()..mergeFromProto3Json(body));
      } else if (r.method == 'POST' && path.endsWith('/messages:search') ||
          path == '/v1/messages:search') {
        final req = SearchMessagesRequest()..mergeFromProto3Json(body);
        if (seg.length == 5) req.conversationId = Int64.parseInt(seg[3]);
        out = search(user, req);
      } else if (_verb(seg) case final f?) {
        out = f(user, body);
      } else if (r.method == 'GET' && seg.length == 4) {
        out = conversation(user, Int64.parseInt(seg[3]));
      } else if (r.method == 'GET' && path.endsWith('/messages')) {
        final q = r.url.queryParameters;
        out = pull(
          user,
          PullMessagesRequest(
            conversationId: Int64.parseInt(seg[3]),
            fromSeq: Int64.parseInt(q['fromSeq'] ?? '0'),
            limit: int.parse(q['limit'] ?? '0'),
            direction: q['direction'] == 'DIRECTION_BACKWARD'
                ? Direction.DIRECTION_BACKWARD
                : Direction.DIRECTION_FORWARD,
          ),
        );
      } else if (r.method == 'POST' && (path.endsWith('/messages') || path == '/v1/messages')) {
        final req = SendMessageRequest()..mergeFromProto3Json(body);
        if (seg.length > 3 && seg[2] == 'conversations') {
          req.conversationId = Int64.parseInt(seg[3]);
        }
        out = send(user, req);
      } else if (r.method == 'POST' && path.endsWith('/uploads')) {
        out = createUpload(
          user,
          CreateUploadRequest()
            ..mergeFromProto3Json(body)
            ..conversationId = Int64.parseInt(seg[3]),
        );
      } else if (r.method == 'GET' && path.endsWith('/reactions')) {
        out = listReactions(
          user,
          ListReactionsRequest()..mergeFromProto3Json({
            ...r.url.queryParameters,
            'conversationId': seg[3],
            'seq': seg[5],
          }),
        );
      } else if (seg.length >= 5 && seg[4] == 'streams') {
        out = _streamHttp(user, r.method, seg, {...body, ...r.url.queryParameters});
      } else if (r.method == 'POST' && path == '/v1/sync') {
        out = sync(user, SyncRequest()..mergeFromProto3Json(body));
      } else if (r.method == 'POST' && path.endsWith(':markRead')) {
        out = markRead(
          user,
          MarkReadRequest()
            ..mergeFromProto3Json(body)
            ..conversationId = Int64.parseInt(seg[3].split(':').first),
        );
      } else {
        // As lark answers for a path it does not serve.
        return http.Response(
          '{"title":"Not Found","status":404,"detail":"Not Found","code":"UNIMPLEMENTED"}',
          404,
        );
      }
      return http.Response(jsonEncode(out.toProto3Json()), 200);
    } on LarkError catch (e) {
      return _problem(e);
    }
  });

  /// The methods whose path ends with a verb: what comes before it fills the
  /// request's conversation, message and member.
  GeneratedMessage Function(String user, Map<String, Object?> body)? _verb(List<String> seg) {
    final last = seg.last.split(':');
    if (last.length != 2 || seg.length < 4 || seg[2] != 'conversations') return null;
    final conv = Int64.parseInt(seg[3].split(':').first).toString();
    Map<String, Object?> fill(Map<String, Object?> body) => {
      ...body,
      'conversationId': conv,
      if (seg.length > 5 && seg[4] == 'messages') 'seq': last.first,
      if (seg.length > 5 && seg[4] == 'members') 'userId': Uri.decodeComponent(last.first),
    };
    return switch (last.last) {
      'setPinned' => (u, b) => setPinned(u, SetPinnedRequest()..mergeFromProto3Json(fill(b))),
      'markUnread' when !old => (u, b) => markUnread(
        u,
        MarkUnreadRequest()..mergeFromProto3Json(fill(b)),
      ),
      'report' when !old => (u, b) => report(
        u,
        ReportMessagesRequest()..mergeFromProto3Json(fill(b)),
      ),
      'hide' => (u, b) => hide(u, HideConversationRequest()..mergeFromProto3Json(fill(b))),
      'unhide' when !old => (u, b) => unhide(
        u,
        UnhideConversationRequest()..mergeFromProto3Json(fill(b)),
      ),
      'clearHistory' => (u, b) => clearHistory(
        u,
        ClearHistoryRequest()..mergeFromProto3Json(fill(b)),
      ),
      'silence' => (u, b) => silence(u, SetMemberSilenceRequest()..mergeFromProto3Json(fill(b))),
      'setSilence' => (u, b) => silenceGroup(
        u,
        SetGroupSilenceRequest()..mergeFromProto3Json(fill(b)),
      ),
      'addReaction' => (u, b) => addReaction(u, AddReactionRequest()..mergeFromProto3Json(fill(b))),
      'removeReaction' => (u, b) => removeReaction(
        u,
        RemoveReactionRequest()..mergeFromProto3Json(fill(b)),
      ),
      _ => null,
    };
  }

  GeneratedMessage _streamHttp(
    String user,
    String method,
    List<String> seg,
    Map<String, Object?> body,
  ) {
    final conv = Int64.parseInt(seg[3]);
    if (seg.length == 5) {
      return method == 'GET'
          ? listStreams(
              user,
              ListStreamsRequest(conversationId: conv, pageToken: body['pageToken'] as String?),
            )
          : startStream(
              user,
              StartStreamRequest()
                ..mergeFromProto3Json(body)
                ..conversationId = conv,
            );
    }
    final [id, verb] = seg[5].contains(':') ? seg[5].split(':') : [seg[5], ''];
    final sid = Int64.parseInt(id);
    return switch (verb) {
      'append' => appendStream(
        user,
        AppendStreamRequest()
          ..mergeFromProto3Json(body)
          ..conversationId = conv
          ..streamId = sid,
      ),
      'finish' => finishStream(
        user,
        FinishStreamRequest()
          ..mergeFromProto3Json(body)
          ..conversationId = conv
          ..streamId = sid,
      ),
      'abort' => abortStream(user, AbortStreamRequest(conversationId: conv, streamId: sid)),
      _ => getStream(user, GetStreamRequest(conversationId: conv, streamId: sid)),
    };
  }

  static http.Response _problem(LarkError e) => http.Response(
    jsonEncode({
      'status': e.status,
      'code': 'FAILED_PRECONDITION',
      'detail': e.code,
      'details': [
        {'@type': 'type.googleapis.com/google.rpc.ErrorInfo', 'reason': e.code},
      ],
    }),
    e.status,
    headers: {'content-type': 'application/problem+json'},
  );
}
