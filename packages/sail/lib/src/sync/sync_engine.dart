import 'dart:async';
import 'dart:math';

import 'package:fixnum/fixnum.dart';

import '../connection.dart';
import '../errors.dart';
import '../lark/lark_client.dart';
import '../proto/lark/chat/v1/chat.pb.dart';
import '../proto/lark/chat/v1/resources.pb.dart' hide Stream;
import '../proto/lark/chat/v1/socket.pb.dart';
import 'live_stream.dart';
import 'store.dart';

/// What changed in the [Store], for the app to redraw.
sealed class SyncEvent {
  const SyncEvent();
}

/// Conversations were added, changed or removed.
final class ConversationsChanged extends SyncEvent {
  /// Creates the event.
  const ConversationsChanged(this.ids);

  /// The conversations that changed.
  final Set<Int64> ids;

  @override
  String toString() => 'ConversationsChanged($ids)';
}

/// Messages of a conversation were added or changed.
final class MessagesChanged extends SyncEvent {
  /// Creates the event.
  const MessagesChanged(this.conversationId, this.messages);

  /// The conversation.
  final Int64 conversationId;

  /// The new or changed messages, in seq order.
  final List<Message> messages;

  @override
  String toString() => 'MessagesChanged($conversationId, ${messages.map((m) => m.seq).toList()})';
}

/// The outbox changed: a message was queued, sent or failed.
final class OutboxChanged extends SyncEvent {
  /// Creates the event.
  const OutboxChanged(this.pending);

  /// The outbox now, oldest first.
  final List<PendingMessage> pending;

  @override
  String toString() => 'OutboxChanged(${pending.length})';
}

/// Another member read up to a seq.
final class ReadBy extends SyncEvent {
  /// Creates the event.
  const ReadBy(this.conversationId, this.userId, this.readSeq);

  /// The conversation.
  final Int64 conversationId;

  /// Who read.
  final String userId;

  /// How far.
  final Int64 readSeq;
}

/// Another member is typing, or stopped.
final class Typing extends SyncEvent {
  /// Creates the event.
  const Typing(this.conversationId, this.userId, this.typing, this.until);

  /// The conversation.
  final Int64 conversationId;

  /// Who.
  final String userId;

  /// Whether they are typing.
  final bool typing;

  /// When to treat typing as over without another notice.
  final DateTime? until;
}

/// The streams being written in a conversation changed: one started,
/// grew, or ended.
final class StreamsChanged extends SyncEvent {
  /// Creates the event.
  const StreamsChanged(this.conversationId, this.streams);

  /// The conversation.
  final Int64 conversationId;

  /// Its streams now, the oldest first.
  final List<LiveStream> streams;

  @override
  String toString() =>
      'StreamsChanged($conversationId, ${streams.map((s) => s.streamId).toList()})';
}

/// Keeps a [Store] in step with lark: syncs on connect and on lark's
/// notices, fills gaps in each conversation's seq, and sends queued messages
/// until lark confirms them.
class SyncEngine {
  /// Creates an engine of [lark] over [store], for the user [userId].
  SyncEngine({
    required this.lark,
    required this.store,
    required this.userId,
    this.initialMessages = 20,
    this.maxCatchUp = 1000,
    this.pageSize = 100,
    Random? random,
  }) : _random = random ?? Random.secure();

  /// lark's client.
  final LarkClient lark;

  /// What sail keeps.
  final Store store;

  /// The signed-in user, whose own messages do not count as unread.
  final String userId;

  /// How many of a conversation's newest messages to fetch when sail
  /// starts following it. Older ones load on demand with [history].
  final int initialMessages;

  /// The most messages fetched to fill one gap; beyond that sail fetches
  /// only the newest and [history] loads the rest.
  final int maxCatchUp;

  /// Messages per PullMessages call.
  final int pageSize;

  final Random _random;
  final _events = StreamController<SyncEvent>.broadcast();
  Future<void> _tail = Future.value();
  StreamSubscription<LarkPush>? _pushSub;
  StreamSubscription<PierState>? _stateSub;
  Timer? _retry;
  final _live = <Int64, Map<Int64, LiveStream>>{};
  final _ended = <Int64>{};
  final _open = <Int64>{};

  /// What changed, as it changes.
  Stream<SyncEvent> get events => _events.stream;

  /// Starts following the connection: syncs and flushes the outbox each
  /// time it connects, and applies lark's pushes.
  void start() {
    final c = lark.connection;
    _pushSub = lark.pushes.listen(
      (p) => unawaited(_serial(() => _onPush(p)).catchError((Object _) {})),
    );
    if (c != null) {
      _stateSub = c.states.listen((s) {
        if (s is Connected) unawaited(resume());
      });
      if (c.isConnected) unawaited(resume());
    }
  }

  /// Stops following the connection.
  Future<void> stop() async {
    _retry?.cancel();
    await _pushSub?.cancel();
    await _stateSub?.cancel();
  }

  /// Syncs, reads the streams being written in the open conversations and
  /// those this device follows, and sends the outbox, as on every connect.
  /// Errors are left for the next connect, except that a failed outbox
  /// send is retried later.
  Future<void> resume() async {
    try {
      await sync();
    } on SailException {
      // The next connect or notice syncs again.
    }
    for (final id in {..._open, ..._live.keys}) {
      try {
        await refreshStreams(id);
      } on SailException {
        // Read again on the next connect or open.
      }
    }
    await flush();
  }

  /// Brings the store up to date with lark: the user's changes and the new
  /// messages of every active conversation.
  Future<void> sync() => _serial(_sync);

  Future<void> _sync() async {
    var cursor = await store.cursor();
    if (cursor == null) {
      await _bootstrap();
      return;
    }
    while (true) {
      final SyncResponse res;
      try {
        res = await lark.sync(cursor!, limit: pageSize);
      } on SailException catch (e) {
        if (e.code == 'LARK_CURSOR_EXPIRED') {
          await store.setCursor(null);
          await _bootstrap();
          return;
        }
        rethrow;
      }
      final changed = <Int64>{};
      for (final ch in res.changes) {
        await _applyChange(ch);
        changed.add(ch.conversationId);
      }
      for (final a in res.conversations) {
        await _applyActivity(a);
        changed.add(a.conversationId);
      }
      cursor = res.cursor;
      await store.setCursor(cursor);
      if (changed.isNotEmpty) _events.add(ConversationsChanged(changed));
      if (!res.hasMore) break;
    }
  }

  Future<void> _bootstrap() async {
    // A cursor of the present first, so nothing between the listing and
    // the cursor is missed: changes after it come with the next sync.
    final cursor = (await lark.sync('')).cursor;
    final ids = <Int64>{};
    await for (final c in lark.conversations(pageSize: pageSize)) {
      await store.putConversation(c);
      ids.add(c.conversationId);
      await _fetchNewest(c.conversationId, c.maxSeq);
    }
    await store.setCursor(cursor);
    _events.add(ConversationsChanged(ids));
  }

  Future<void> _applyChange(Change ch) async {
    final id = ch.conversationId;
    switch (ch.type) {
      case ChangeType.CHANGE_TYPE_JOINED:
      case ChangeType.CHANGE_TYPE_ROLE_CHANGED:
        if (ch.hasConversation()) {
          await store.putConversation(ch.conversation);
        } else {
          await store.putConversation(await lark.getConversation(id));
        }
      case ChangeType.CHANGE_TYPE_LEFT:
      case ChangeType.CHANGE_TYPE_REMOVED:
      case ChangeType.CHANGE_TYPE_DISBANDED:
        await store.deleteConversation(id);
      case ChangeType.CHANGE_TYPE_MUTED:
        await _updateMembership(id, (m) => m.muted = ch.muted);
      case ChangeType.CHANGE_TYPE_READ:
        await _updateMembership(id, (m) {
          if (ch.readSeq > m.readSeq) m.readSeq = ch.readSeq;
          m.unreadCount = ch.unreadCount;
        });
      case ChangeType.CHANGE_TYPE_HIDDEN:
        await _updateMembership(id, (m) => m.hidden = true);
      default:
        break;
    }
  }

  Future<void> _updateMembership(Int64 id, void Function(Membership) f) async {
    final c = await store.conversation(id);
    if (c == null) return;
    f(c.membership);
    await store.putConversation(c);
  }

  Future<void> _applyActivity(ConversationActivity a) async {
    var c = await store.conversation(a.conversationId);
    final known = c != null;
    if (c == null) {
      try {
        c = await lark.getConversation(a.conversationId);
      } on SailException catch (e) {
        if (e.code == 'NOT_FOUND' || e.status == 404) return;
        rethrow;
      }
    } else {
      c
        ..maxSeq = a.maxSeq
        ..name = a.name
        ..avatarKey = a.avatarKey
        ..ownerId = a.ownerId
        ..memberCount = a.memberCount
        ..updateTime = a.updateTime
        ..silenceAll = a.silenceAll
        ..attributes.clear()
        ..attributes.addAll(a.attributes);
    }
    await store.putConversation(c);
    // New messages show a hidden conversation again, but attribute
    // changes, the backend's metadata, do not.
    if (await _catchUp(a.conversationId, a.maxSeq) && known) {
      await _updateMembership(a.conversationId, (m) => m.hidden = false);
    }
  }

  /// Fetches what the conversation has between what the store holds and
  /// [maxSeq], and returns whether that brought news: a message that shows
  /// a hidden conversation again.
  Future<bool> _catchUp(Int64 id, Int64 maxSeq) async {
    final synced = await store.syncedSeq(id);
    if (synced >= maxSeq) return false;
    if (synced == Int64.ZERO || maxSeq - synced > maxCatchUp) {
      return _fetchNewest(id, maxSeq);
    }
    var news = false;
    var from = synced + 1;
    while (from <= maxSeq) {
      final page = await lark.pullMessages(id, fromSeq: from, limit: pageSize);
      if (page.messages.isEmpty) {
        await store.setSyncedSeq(id, page.maxSeq > maxSeq ? page.maxSeq : maxSeq);
        break;
      }
      news = await _store(id, page.messages) || news;
      from = page.messages.last.seq + 1;
      await store.setSyncedSeq(id, page.messages.last.seq);
      if (!page.hasMore) break;
    }
    return news;
  }

  Future<bool> _fetchNewest(Int64 id, Int64 maxSeq) async {
    if (maxSeq == Int64.ZERO) return false;
    var news = false;
    if (initialMessages > 0) {
      final page = await lark.pullMessages(
        id,
        fromSeq: maxSeq,
        limit: initialMessages,
        direction: Direction.DIRECTION_BACKWARD,
      );
      news = await _store(id, page.messages.reversed.toList());
    }
    await store.setSyncedSeq(id, maxSeq);
    return news;
  }

  /// Stores messages in seq order and applies what they tell: recalls and
  /// edits to their targets, attribute changes to the conversation, and
  /// finished streams. Returns whether any is news: a new message other
  /// than an attribute change.
  Future<bool> _store(Int64 id, List<Message> messages) async {
    if (messages.isEmpty) return false;
    // Messages at or below the synced seq were applied when they first
    // came: a repeat must not take the attributes back.
    final synced = await store.syncedSeq(id);
    await store.putMessages(messages);
    final changed = [...messages];
    var news = false;
    Message? attributes;
    for (final m in messages) {
      final target = await _applyEvent(m);
      if (target != null) changed.add(target);
      if (m.streamId != Int64.ZERO) _dropStream(id, m.streamId);
      if (m.seq > synced) {
        if (m.isAttributesChange) {
          if (attributes == null || m.seq > attributes.seq) attributes = m;
        } else {
          news = true;
        }
      }
    }
    if (attributes != null) {
      final c = await store.conversation(id);
      if (c != null) {
        c.attributes
          ..clear()
          ..addAll(attributes.system.attributes);
        await store.putConversation(c);
        _events.add(ConversationsChanged({id}));
      }
    }
    _events.add(MessagesChanged(id, changed));
    return news;
  }

  /// Applies a RECALL or EDIT event to its target message and returns the
  /// target.
  Future<Message?> _applyEvent(Message m) async {
    if (m.kind != MessageKind.MESSAGE_KIND_RECALL && m.kind != MessageKind.MESSAGE_KIND_EDIT) {
      return null;
    }
    final t = await store.message(m.conversationId, m.targetSeq);
    if (t == null) return null;
    if (m.kind == MessageKind.MESSAGE_KIND_RECALL) {
      t
        ..recalled = true
        ..text = ''
        ..clearAttachment()
        ..clearCustom();
    } else {
      t
        ..text = m.text
        ..editTime = m.createTime
        ..mentions.clear()
        ..mentions.addAll(m.mentions)
        ..mentionAll = m.mentionAll;
    }
    await store.putMessages([t]);
    return t;
  }

  Future<void> _onPush(LarkPush p) async {
    switch (p) {
      case MessagePushed(:final push):
        await _onMessage(push.message);
      case ConversationNoticed(:final notice):
        if (await _catchUp(notice.conversationId, notice.maxSeq)) {
          await _updateMembership(notice.conversationId, (m) => m.hidden = false);
        }
        await _bumpConversation(notice.conversationId, notice.maxSeq, null);
      case ChangeNoticed():
        try {
          await _sync();
        } on SailException {
          // Synced on the next notice or connect.
        }
      case ReadReceipted(:final receipt):
        _events.add(ReadBy(receipt.conversationId, receipt.userId, receipt.readSeq));
      case TypingNoticed(:final notice):
        _events.add(
          Typing(
            notice.conversationId,
            notice.userId,
            notice.typing,
            notice.hasExpireTime() ? notice.expireTime.toDateTime() : null,
          ),
        );
      case StreamDeltaPushed(:final delta):
        await _onDelta(delta);
      case StreamNoticed(:final notice):
        await _applyStream(notice.stream);
    }
  }

  Future<void> _onMessage(Message m) async {
    final id = m.conversationId;
    if (await store.conversation(id) == null) {
      try {
        await store.putConversation(await lark.getConversation(id));
      } on SailException {
        return; // Synced later.
      }
    }
    final synced = await store.syncedSeq(id);
    if (m.seq <= synced) {
      await _store(id, [m]); // A repeat, or an edit of what we hold.
    } else if (synced == Int64.ZERO || m.seq == synced + 1) {
      await _store(id, [m]);
      await store.setSyncedSeq(id, m.seq);
    } else {
      await _catchUp(id, m.seq);
    }
    await _bumpConversation(id, m.seq, m);
  }

  Future<void> _bumpConversation(Int64 id, Int64 seq, Message? m) async {
    final c = await store.conversation(id);
    if (c == null) return;
    if (seq > c.maxSeq) c.maxSeq = seq;
    if (m != null) {
      if (m.hasCreateTime()) c.updateTime = m.createTime;
      final counts =
          m.kind.value >= MessageKind.MESSAGE_KIND_TEXT.value &&
          m.kind.value <= MessageKind.MESSAGE_KIND_CUSTOM.value;
      if (m.senderId != userId && counts && m.seq > c.membership.readSeq) {
        c.membership.unreadCount = c.membership.unreadCount + 1;
      }
      if (!m.isAttributesChange) c.membership.hidden = false;
    }
    await store.putConversation(c);
    _events.add(ConversationsChanged({id}));
  }

  /// The streams being written in a conversation, as this device has them,
  /// the oldest first. A chat shows each as a growing placeholder; the
  /// message whose `streamId` is the stream's replaces it.
  ///
  /// sail follows a stream from lark's notices and deltas, and reads the
  /// conversation's streams with ListStreams on each connect for the open
  /// conversations ([openConversation]) and those it follows. Groups
  /// larger than lark's `delivery.full_push_limit` get no deltas, only
  /// that a stream started and ended: call [readStream] to show its text.
  List<LiveStream> streams(Int64 conversationId) {
    final list = [...?_live[conversationId]?.values]..sort(_byAge);
    return List.unmodifiable(list);
  }

  static int _byAge(LiveStream a, LiveStream b) {
    final ta = a.createTime, tb = b.createTime;
    if (ta != null && tb != null && ta != tb) return ta.compareTo(tb);
    return a.streamId.compareTo(b.streamId);
  }

  /// [streams] now, then each time they change: for a chat that renders
  /// them, such as with a StreamBuilder.
  Stream<List<LiveStream>> watchStreams(Int64 conversationId) {
    StreamSubscription<SyncEvent>? sub;
    late final StreamController<List<LiveStream>> out;
    out = StreamController<List<LiveStream>>(
      onListen: () {
        out.add(streams(conversationId));
        sub = _events.stream.listen((e) {
          if (e is StreamsChanged && e.conversationId == conversationId) out.add(e.streams);
        });
      },
      onCancel: () async {
        await sub?.cancel();
        await out.close();
      },
    );
    return out.stream;
  }

  /// Tells sail the app shows a conversation: it reads the streams being
  /// written in it now, and again on each connect until
  /// [closeConversation]. Errors reach the caller; the streams are read
  /// again on the next connect.
  Future<List<LiveStream>> openConversation(Int64 conversationId) {
    _open.add(conversationId);
    return refreshStreams(conversationId);
  }

  /// The app no longer shows the conversation.
  void closeConversation(Int64 conversationId) => _open.remove(conversationId);

  /// Reads the streams being written in a conversation with ListStreams,
  /// and forgets those that ended meanwhile.
  Future<List<LiveStream>> refreshStreams(Int64 conversationId) =>
      _serial(() => _reconcile(conversationId));

  Future<List<LiveStream>> _reconcile(Int64 id) async {
    final list = await lark.listStreams(id);
    final active = {for (final s in list) s.streamId};
    for (final s in list) {
      await _applyStream(s);
    }
    for (final sid in [...?_live[id]?.keys]) {
      if (!active.contains(sid)) _dropStream(id, sid);
    }
    return streams(id);
  }

  /// Reads a stream with GetStream and returns it as this device now has
  /// it, null once it ended: for a stream that gets no deltas, in groups
  /// larger than lark's `delivery.full_push_limit`.
  Future<LiveStream?> readStream(Int64 conversationId, Int64 streamId) => _serial(() async {
    await _resync(conversationId, streamId, rethrowErrors: true);
    return _live[conversationId]?[streamId];
  });

  Future<void> _onDelta(StreamDelta d) async {
    final id = d.conversationId, sid = d.streamId;
    if (_ended.contains(sid)) return;
    final cur = _live[id]?[sid];
    final expire = d.hasExpireTime() ? d.expireTime.toDateTime() : null;
    LiveStream fresh(String text) => LiveStream(
      streamId: sid,
      conversationId: id,
      senderId: d.senderId,
      text: text,
      nextIndex: d.index + 1,
      expireTime: expire,
    );
    if (d.replace) {
      // The whole text, which the word filter rewrote.
      if (cur != null && d.index + 1 < cur.nextIndex) return;
      _putStream(
        cur?.copyWith(text: d.text, nextIndex: d.index + 1, expireTime: expire) ?? fresh(d.text),
      );
      return;
    }
    final have = cur?.nextIndex ?? 0;
    if (d.index < have) return; // A repeat.
    if (d.index == have) {
      _putStream(
        cur?.copyWith(text: cur.text + d.text, nextIndex: d.index + 1, expireTime: expire) ??
            fresh(d.text),
      );
      return;
    }
    // A piece was missed, or the device came in mid-stream.
    await _resync(id, sid);
  }

  Future<void> _resync(Int64 id, Int64 sid, {bool rethrowErrors = false}) async {
    final LarkStream s;
    try {
      s = await lark.getStream(id, sid);
    } on SailException catch (e) {
      if (e.code == StreamErrors.notFound || e.status == 404) {
        _dropStream(id, sid);
        return;
      }
      if (rethrowErrors) rethrow;
      return; // The next delta with a gap tries again.
    }
    await _applyStream(s);
  }

  Future<void> _applyStream(LarkStream s) async {
    final id = s.conversationId, sid = s.streamId;
    switch (s.state) {
      case StreamState.STREAM_STATE_ACTIVE:
        if (_ended.contains(sid)) return;
        final cur = _live[id]?[sid];
        if (cur == null || s.nextIndex >= cur.nextIndex) {
          final next = LiveStream.of(s);
          // A notice carries no text: keep what the deltas brought.
          _putStream(s.nextIndex == 0 && cur != null ? cur : next);
        }
      case StreamState.STREAM_STATE_FINISHED:
        // Its message came before, as a MessagePush or after a
        // ConversationNotice; make sure the store has it, then the
        // message takes the stream's place.
        _ended.add(sid);
        if (await store.conversation(id) != null && await store.syncedSeq(id) < s.seq) {
          try {
            if (await _catchUp(id, s.seq)) {
              await _updateMembership(id, (m) => m.hidden = false);
            }
            await _bumpConversation(id, s.seq, null);
          } on SailException {
            // Synced on the next notice or connect.
          }
        }
        _dropStream(id, sid);
      default:
        // Aborted, expired or rejected: no message holds it.
        _dropStream(id, sid);
    }
  }

  void _putStream(LiveStream s) {
    (_live[s.conversationId] ??= {})[s.streamId] = s;
    _events.add(StreamsChanged(s.conversationId, streams(s.conversationId)));
  }

  void _dropStream(Int64 id, Int64 sid) {
    _ended.add(sid);
    if (_ended.length > 1024) _ended.remove(_ended.first);
    final m = _live[id];
    if (m == null || m.remove(sid) == null) return;
    if (m.isEmpty) _live.remove(id);
    _events.add(StreamsChanged(id, streams(id)));
  }

  /// Returns up to [limit] messages before [beforeSeq], or the newest,
  /// from the store, fetching older ones from lark when the store has
  /// fewer or a gap.
  Future<List<Message>> history(Int64 conversationId, {Int64? beforeSeq, int limit = 50}) async {
    var local = await store.messages(conversationId, beforeSeq: beforeSeq, limit: limit);
    final top = beforeSeq != null ? beforeSeq - 1 : await store.syncedSeq(conversationId);
    final complete = local.length == limit || (local.isNotEmpty && local.first.seq <= Int64.ONE);
    final contiguous =
        local.isEmpty ||
        (local.last.seq == top && local.last.seq - local.first.seq == local.length - 1);
    if ((complete && contiguous) || top <= Int64.ZERO) return local;
    try {
      final page = await lark.pullMessages(
        conversationId,
        fromSeq: top,
        limit: limit,
        direction: Direction.DIRECTION_BACKWARD,
      );
      await store.putMessages(page.messages);
      local = await store.messages(conversationId, beforeSeq: beforeSeq, limit: limit);
    } on SailException {
      // Offline: what the store has.
    }
    return local;
  }

  /// Queues a message and sends it as soon as lark is reachable. Fill the
  /// request's conversation or peer and content; sail sets its
  /// `clientMsgId` unless given. Returns the queued entry.
  Future<PendingMessage> send(SendMessageRequest request) async {
    if (!request.hasClientMsgId() || request.clientMsgId.isEmpty) {
      request.clientMsgId = newClientMsgId(_random);
    }
    final p = PendingMessage(request: request, created: DateTime.now().toUtc());
    await store.putPending(p);
    _events.add(OutboxChanged(await store.outbox()));
    unawaited(flush());
    return p;
  }

  /// Sends a text message; see [send].
  Future<PendingMessage> sendText(
    Int64 conversationId,
    String text, {
    List<String> mentions = const [],
    Int64? replyToSeq,
  }) => send(
    SendMessageRequest(
      conversationId: conversationId,
      kind: MessageKind.MESSAGE_KIND_TEXT,
      text: text,
      mentions: mentions,
      replyToSeq: replyToSeq,
    ),
  );

  /// Gives a failed message another try.
  Future<void> retry(String clientMsgId) async {
    for (final p in await store.outbox()) {
      if (p.clientMsgId == clientMsgId) {
        p.error = null;
        await store.putPending(p);
      }
    }
    await flush();
  }

  /// Drops a message from the outbox without sending it.
  Future<void> discard(String clientMsgId) async {
    await store.removePending(clientMsgId);
    _events.add(OutboxChanged(await store.outbox()));
  }

  /// Sends the outbox in order. A message that fails for a reason that may
  /// pass stops the flush until the next connect, or a timer; one that
  /// fails for good is marked and skipped.
  Future<void> flush() => _serial(_flush);

  Future<void> _flush() async {
    _retry?.cancel();
    for (final p in await store.outbox()) {
      if (p.failed) continue;
      try {
        final res = await lark.sendMessage(p.request);
        await store.removePending(p.clientMsgId);
        final m = res.message;
        final synced = await store.syncedSeq(m.conversationId);
        if (await store.conversation(m.conversationId) == null) {
          try {
            await store.putConversation(await lark.getConversation(m.conversationId));
          } on SailException {
            // Synced later.
          }
        }
        await _store(m.conversationId, [m]);
        if (m.seq == synced + 1) await store.setSyncedSeq(m.conversationId, m.seq);
        await _bumpConversation(m.conversationId, m.seq, m);
      } on SailException catch (e) {
        if (_transient(e)) {
          p.attempts++;
          await store.putPending(p);
          _events.add(OutboxChanged(await store.outbox()));
          final wait = Duration(seconds: min(60, 1 << min(p.attempts, 6)));
          _retry = Timer(wait, () => unawaited(flush()));
          return;
        }
        p.error = e.code;
        await store.putPending(p);
      } on Object {
        // The network failed under the HTTP client.
        p.attempts++;
        await store.putPending(p);
        _retry = Timer(
          Duration(seconds: min(60, 1 << min(p.attempts, 6))),
          () => unawaited(flush()),
        );
        _events.add(OutboxChanged(await store.outbox()));
        return;
      }
      _events.add(OutboxChanged(await store.outbox()));
    }
  }

  static bool _transient(SailException e) =>
      e is DisconnectedException ||
      e.isTransient ||
      e.code.startsWith('PIER_') ||
      (e.status != null && e.status! >= 500) ||
      e.status == 429;

  /// Marks a conversation read up to [seq], or to its newest with null.
  Future<void> markRead(Int64 conversationId, [Int64? seq]) async {
    final res = await lark.markRead(conversationId, seq ?? Int64.ZERO);
    await _serial(
      () => _updateMembership(conversationId, (m) {
        m
          ..readSeq = res.readSeq
          ..unreadCount = res.unreadCount;
      }),
    );
    _events.add(ConversationsChanged({conversationId}));
  }

  Future<T> _serial<T>(Future<T> Function() f) {
    final run = _tail.then((_) => f());
    _tail = run.then<void>((_) {}, onError: (Object _) {});
    return run;
  }
}

/// Returns a random client message ID: 32 hex digits.
String newClientMsgId([Random? random]) {
  final r = random ?? Random.secure();
  return List.generate(16, (_) => r.nextInt(256).toRadixString(16).padLeft(2, '0')).join();
}
