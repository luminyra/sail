import 'dart:async';
import 'dart:math';

import 'package:fixnum/fixnum.dart';
import 'package:protobuf/well_known_types/google/protobuf/timestamp.pb.dart';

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

/// A member of a group was silenced, or may speak again. The member and the
/// group's owner and admins hear of it.
final class MemberSilenced extends SyncEvent {
  /// Creates the event.
  const MemberSilenced(this.conversationId, this.userId, this.until);

  /// The group.
  final Int64 conversationId;

  /// The member, who may be this user.
  final String userId;

  /// Until when, or null when they may speak again.
  final DateTime? until;
}

/// The user cleared their history of a conversation, on some device.
final class HistoryCleared extends SyncEvent {
  /// Creates the event.
  const HistoryCleared(this.conversationId, this.throughSeq);

  /// The conversation.
  final Int64 conversationId;

  /// The last message cleared.
  final Int64 throughSeq;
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
  DateTime? _heldUntil;
  Timer? _syncRetry;
  int _syncFailures = 0;
  bool _stopped = false;
  final _live = <Int64, Map<Int64, LiveStream>>{};
  final _ended = <Int64>{};
  final _open = <Int64>{};

  /// What changed, as it changes.
  Stream<SyncEvent> get events => _events.stream;

  /// Starts following the connection: syncs and flushes the outbox each
  /// time it connects, and applies lark's pushes.
  void start() {
    _stopped = false;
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
    _stopped = true;
    _retry?.cancel();
    _syncRetry?.cancel();
    await _pushSub?.cancel();
    await _stateSub?.cancel();
  }

  /// Syncs, reads the streams being written in the open conversations and
  /// those this device follows, and sends the outbox, as on every connect.
  /// Errors are left for the next connect, except that a sync or an outbox
  /// send that failed for a reason that may pass is retried later.
  Future<void> resume() async {
    await _serial(_syncQuietly);
    for (final id in {..._open, ..._live.keys}) {
      try {
        await refreshStreams(id);
      } on Exception {
        // Read again on the next connect or open.
      }
    }
    await flush();
  }

  /// Syncs, and again later after a failure that may pass, such as a rate
  /// limit: when the server said, or after 2, 4, … up to 60 seconds. A lost
  /// connection syncs when it is back.
  Future<void> _syncQuietly() async {
    _syncRetry?.cancel();
    try {
      await _sync();
      _syncFailures = 0;
    } on Exception catch (e) {
      if (_stopped || e is DisconnectedException || e is SailException && !e.isTransient) return;
      _syncFailures++;
      _syncRetry = Timer(_backoff(_syncFailures, e), () => unawaited(_serial(_syncQuietly)));
    }
  }

  /// How long to wait after the failure [e], the [failures]th in a row.
  static Duration _backoff(int failures, Exception e) =>
      (e is SailException ? e.retryAfter : null) ??
      Duration(seconds: min(60, 1 << min(failures, 6)));

  /// Brings the store up to date with lark: the user's changes and the new
  /// messages of every active conversation.
  Future<void> sync() => _serial(_sync);

  Future<void> _sync() async {
    var cursor = await store.cursor();
    if (cursor == null) {
      await _bootstrap();
      return;
    }
    // Changes of the user's own state come apart from the messages, so which
    // came first is not known: of a conversation with both, lark tells how
    // it stands.
    final own = <Int64>{}, active = <Int64>{};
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
        changed.add(ch.conversationId);
        await _unlessGone(ch.conversationId, () => _applyChange(ch));
        if (_isOwnState(ch.type)) own.add(ch.conversationId);
      }
      for (final a in res.conversations) {
        changed.add(a.conversationId);
        active.add(a.conversationId);
        await _unlessGone(a.conversationId, () => _applyActivity(a));
      }
      for (final id in changed) {
        if (own.contains(id) && active.contains(id)) await _unlessGone(id, () => _refresh(id));
      }
      cursor = res.cursor;
      await store.setCursor(cursor);
      if (changed.isNotEmpty) _events.add(ConversationsChanged(changed));
      if (!res.hasMore) break;
    }
  }

  /// Runs [apply], and forgets the conversation when lark says meanwhile
  /// that it is gone or no longer the user's: the rest of the sync goes on.
  Future<void> _unlessGone(Int64 id, Future<void> Function() apply) async {
    try {
      await apply();
    } on SailException catch (e) {
      if (!_isGone(e)) rethrow;
      await store.deleteConversation(id);
    }
  }

  static bool _isGone(SailException e) =>
      e.kind == ErrorKind.notFound || e.code == 'LARK_NOT_MEMBER';

  /// Whether a change is of what new messages change too: how much is
  /// unread, and whether the conversation is hidden or marked.
  static bool _isOwnState(ChangeType t) =>
      t == ChangeType.CHANGE_TYPE_READ ||
      t == ChangeType.CHANGE_TYPE_CLEARED ||
      t == ChangeType.CHANGE_TYPE_HIDDEN ||
      t == ChangeType.CHANGE_TYPE_UNHIDDEN ||
      t == ChangeType.CHANGE_TYPE_MARKED_UNREAD;

  Future<void> _bootstrap() async {
    // A cursor of the present first, so nothing between the listing and
    // the cursor is missed: changes after it come with the next sync.
    final cursor = (await lark.sync('')).cursor;
    final had = {for (final c in await store.conversations()) c.conversationId};
    final ids = <Int64>{};
    await for (final c in lark.conversations(pageSize: pageSize)) {
      final id = c.conversationId;
      await store.putConversation(c);
      ids.add(id);
      if (c.membership.clearedThrough > Int64.ZERO) {
        await store.deleteMessages(id, c.membership.clearedThrough);
      }
      await _unlessGone(id, () => _catchUp(id, c.maxSeq));
    }
    // Those the user left while the store was not kept in step. Ask first: a
    // conversation can slip from one page of the list to another.
    for (final id in had.difference(ids)) {
      ids.add(id);
      await _unlessGone(id, () => _refresh(id));
    }
    await store.setCursor(cursor);
    _events.add(ConversationsChanged(ids));
  }

  /// Asks lark how a conversation stands.
  Future<void> _refresh(Int64 id) async => store.putConversation(await lark.getConversation(id));

  Future<void> _applyChange(Change ch) async {
    final id = ch.conversationId;
    switch (ch.type) {
      case ChangeType.CHANGE_TYPE_JOINED:
      case ChangeType.CHANGE_TYPE_ROLE_CHANGED:
        if (ch.hasConversation()) {
          await store.putConversation(ch.conversation);
        } else {
          await _refresh(id);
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
          m
            ..unreadCount = ch.unreadCount
            ..markedUnread = false;
        });
      case ChangeType.CHANGE_TYPE_HIDDEN:
        await _updateMembership(id, (m) => m.hidden = true);
      case ChangeType.CHANGE_TYPE_UNHIDDEN:
        await _show(id);
      case ChangeType.CHANGE_TYPE_MARKED_UNREAD:
        await _updateMembership(id, (m) => m.markedUnread = true);
      case ChangeType.CHANGE_TYPE_PINNED:
        await _updateMembership(id, (m) => _pin(m, ch.pinned ? ch.pinTime : null));
      case ChangeType.CHANGE_TYPE_CLEARED:
        await _applyCleared(id, ch.clearedThrough, ch.readSeq, ch.unreadCount);
      case ChangeType.CHANGE_TYPE_SILENCED:
        final until = ch.hasSilenceUntil() ? ch.silenceUntil : null;
        if (ch.userId == userId) {
          await _updateMembership(
            id,
            (m) => until == null ? m.clearSilenceUntil() : m.silenceUntil = until,
          );
        }
        _events.add(MemberSilenced(id, ch.userId, until?.toDateTime()));
      default:
        // Of a newer lark: what sail does not know, it leaves.
        break;
    }
  }

  /// Shows a hidden conversation again. lark's list leaves hidden ones out,
  /// so a device that started since does not have it yet.
  Future<void> _show(Int64 id) async {
    if (await store.conversation(id) != null) {
      await _updateMembership(id, (m) => m.hidden = false);
      return;
    }
    await _refresh(id);
    await _catchUp(id, (await store.conversation(id))!.maxSeq);
  }

  static void _pin(Membership m, Timestamp? time) =>
      time == null ? m.clearPinTime() : m.pinTime = time;

  Future<void> _applyCleared(Int64 id, Int64 through, Int64 readSeq, Int64 unread) async {
    await store.deleteMessages(id, through);
    await _updateMembership(id, (m) {
      if (through > m.clearedThrough) m.clearedThrough = through;
      if (readSeq > m.readSeq) m.readSeq = readSeq;
      m.unreadCount = unread;
    });
    _events.add(HistoryCleared(id, through));
  }

  Future<void> _updateMembership(Int64 id, void Function(Membership) f) async {
    final c = await store.conversation(id);
    if (c == null) return;
    f(c.ensureMembership());
    await store.putConversation(c);
  }

  Future<void> _applyActivity(ConversationActivity a) async {
    final id = a.conversationId;
    final c = await store.conversation(id);
    if (c == null) {
      await _refresh(id);
    } else {
      c
        ..name = a.name
        ..avatarKey = a.avatarKey
        ..ownerId = a.ownerId
        ..memberCount = a.memberCount
        ..updateTime = a.updateTime
        ..silenceAll = a.silenceAll
        ..attributes.clear()
        ..attributes.addAll(a.attributes);
      await store.putConversation(c);
    }
    await _catchUp(id, a.maxSeq);
  }

  /// Fetches what the conversation has between what the store holds and
  /// [maxSeq].
  Future<void> _catchUp(Int64 id, Int64 maxSeq) async {
    final synced = await store.syncedSeq(id);
    if (synced >= maxSeq) return;
    if (synced == Int64.ZERO || maxSeq - synced > maxCatchUp) {
      await _fetchNewest(id, maxSeq);
      return;
    }
    var from = synced + 1;
    while (from <= maxSeq) {
      final page = await lark.pullMessages(id, fromSeq: from, limit: pageSize);
      if (page.messages.isEmpty) {
        await store.setSyncedSeq(id, page.maxSeq > maxSeq ? page.maxSeq : maxSeq);
        break;
      }
      await _store(id, page.messages);
      from = page.messages.last.seq + 1;
      await store.setSyncedSeq(id, page.messages.last.seq);
      if (!page.hasMore) break;
    }
  }

  Future<void> _fetchNewest(Int64 id, Int64 maxSeq) async {
    Int64? first;
    final known = (await store.conversation(id))?.maxSeq ?? Int64.ZERO;
    if (initialMessages > 0) {
      final newest = <Message>[];
      var from = maxSeq;
      while (newest.length < initialMessages) {
        final page = await lark.pullMessages(
          id,
          fromSeq: from,
          limit: initialMessages - newest.length,
          direction: Direction.DIRECTION_BACKWARD,
        );
        newest.addAll(page.messages);
        if (page.messages.isEmpty || !page.hasMore) break;
        from = newest.last.seq - 1;
      }
      if (newest.isNotEmpty) first = newest.last.seq;
      await _store(id, newest.reversed.toList());
    }
    await store.setSyncedSeq(id, maxSeq);
    // The messages skipped changed the conversation too: lark knows how.
    if (known < maxSeq && (first == null || first > known + 1)) await _refresh(id);
  }

  /// Stores new messages in seq order and applies what they tell: recalls,
  /// edits and reactions to their targets, finished streams, and to the
  /// conversation its name, owner, silence and attributes, how much is
  /// unread, and whether it is hidden or marked unread.
  ///
  /// The stored conversation is as of the message at its `maxSeq`, whether
  /// lark or this wrote it, so only messages after that one change it.
  Future<void> _store(Int64 id, List<Message> messages) async {
    if (messages.isEmpty) return;
    await store.putMessages(messages);
    final changed = [...messages];
    for (final m in messages) {
      final target = await _applyEvent(m);
      if (target != null) changed.add(target);
      if (m.streamId != Int64.ZERO) _dropStream(id, m.streamId);
    }
    final c = await store.conversation(id);
    if (c != null && messages.any((m) => m.seq > c.maxSeq)) {
      for (final m in messages) {
        if (m.seq > c.maxSeq) _applyToConversation(c, m);
      }
      await store.putConversation(c);
      _events.add(ConversationsChanged({id}));
    }
    _events.add(MessagesChanged(id, changed));
  }

  /// Changes [c] by a message that is new to it.
  void _applyToConversation(Conversation c, Message m) {
    final mine = c.ensureMembership();
    c.maxSeq = m.seq;
    if (m.hasCreateTime() && compareTimestamps(m.createTime, c.updateTime) > 0) {
      c.updateTime = m.createTime;
    }
    if (m.countsAsUnread) {
      if (m.senderId == userId) {
        mine.markedUnread = false;
      } else if (m.seq > mine.readSeq) {
        mine.unreadCount += 1;
      }
    }
    // As lark does: metadata and reactions are no news to show a hidden
    // conversation again for.
    if (!m.isAttributesChange && !m.isUnknownKind && m.kind != MessageKind.MESSAGE_KIND_REACTION) {
      mine.hidden = false;
    }
    if (m.kind != MessageKind.MESSAGE_KIND_SYSTEM) return;
    final e = m.system;
    switch (e.type) {
      case SystemEventType.SYSTEM_EVENT_TYPE_UPDATED:
        c
          ..name = e.name
          ..avatarKey = e.avatarKey;
      case SystemEventType.SYSTEM_EVENT_TYPE_OWNER_CHANGED when e.userIds.isNotEmpty:
        c.ownerId = e.userIds.first;
      case SystemEventType.SYSTEM_EVENT_TYPE_SILENCE_CHANGED:
        c.silenceAll = e.silenceAll;
      case SystemEventType.SYSTEM_EVENT_TYPE_ATTRIBUTES_CHANGED:
        c.attributes
          ..clear()
          ..addAll(e.attributes);
      default:
        break;
    }
  }

  /// Applies a RECALL, EDIT or REACTION event to its target message and
  /// returns the target.
  Future<Message?> _applyEvent(Message m) async {
    if (m.kind != MessageKind.MESSAGE_KIND_RECALL &&
        m.kind != MessageKind.MESSAGE_KIND_EDIT &&
        !(m.kind == MessageKind.MESSAGE_KIND_REACTION && m.hasReaction())) {
      return null;
    }
    final t = await store.message(m.conversationId, m.targetSeq);
    if (t == null) return null;
    switch (m.kind) {
      case MessageKind.MESSAGE_KIND_RECALL:
        t
          ..recalled = true
          ..text = ''
          ..clearAttachment()
          ..clearCustom()
          ..reactions.clear();
      case MessageKind.MESSAGE_KIND_EDIT:
        t
          ..text = m.text
          ..editTime = m.createTime
          ..mentions.clear()
          ..mentions.addAll(m.mentions)
          ..mentionAll = m.mentionAll;
      default:
        _react(t, m.senderId, m.reaction);
    }
    await store.putMessages([t]);
    return t;
  }

  /// Sets the count that a reaction event tells, which is the total, so
  /// that an event may come twice.
  void _react(Message t, String sender, ReactionChange r) {
    final i = t.reactions.indexWhere((e) => e.emoji == r.emoji);
    if (r.count <= 0) {
      if (i >= 0) t.reactions.removeAt(i);
      return;
    }
    final entry = i >= 0 ? t.reactions[i] : ReactionCount(emoji: r.emoji);
    if (i < 0) t.reactions.add(entry);
    entry.count = r.count;
    if (sender == userId) entry.mine = !r.removed;
  }

  Future<void> _onPush(LarkPush p) async {
    switch (p) {
      case MessagePushed(:final push):
        await _onMessage(push.message);
      case ConversationNoticed(:final notice):
        if (await store.conversation(notice.conversationId) != null) {
          await _catchUp(notice.conversationId, notice.maxSeq);
        }
      case ChangeNoticed():
        await _syncQuietly();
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
        await _refresh(id);
      } on SailException {
        return; // Synced later.
      }
      _events.add(ConversationsChanged({id}));
    }
    final synced = await store.syncedSeq(id);
    if (m.seq <= synced) return; // A repeat, which must not undo newer edits.
    if (m.seq == synced + 1) {
      await _store(id, [m]);
      await store.setSyncedSeq(id, m.seq);
    } else {
      await _catchUp(id, m.seq);
    }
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
            await _catchUp(id, s.seq);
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
  /// fewer or a gap. Nothing comes from before the user joined, or of what
  /// they cleared.
  Future<List<Message>> history(Int64 conversationId, {Int64? beforeSeq, int limit = 50}) async {
    var local = await store.messages(conversationId, beforeSeq: beforeSeq, limit: limit);
    final top = beforeSeq != null ? beforeSeq - 1 : await store.syncedSeq(conversationId);
    final mine = (await store.conversation(conversationId))?.membership;
    var floor = mine == null ? Int64.ONE : mine.clearedThrough + 1;
    if (mine != null && mine.joinSeq > floor) floor = mine.joinSeq;
    final complete = local.length == limit || (local.isNotEmpty && local.first.seq <= floor);
    final contiguous =
        local.isEmpty ||
        (local.last.seq == top && local.last.seq - local.first.seq == local.length - 1);
    if ((complete && contiguous) || top < floor) return local;
    try {
      // A page ends sooner than asked for when the messages are long. The next
      // goes on below it, so that what the store returns has no gap.
      var from = top;
      var missing = limit;
      while (missing > 0) {
        final page = await lark.pullMessages(
          conversationId,
          fromSeq: from,
          limit: missing,
          direction: Direction.DIRECTION_BACKWARD,
        );
        await store.putMessages(page.messages);
        if (page.messages.isEmpty || !page.hasMore) break;
        missing -= page.messages.length;
        from = page.messages.last.seq - 1;
      }
      local = await store.messages(conversationId, beforeSeq: beforeSeq, limit: limit);
    } on Exception {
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
  /// pass stops the flush until the next connect, or a timer, which waits as
  /// long as the server asked; so does one that needs the user to sign in
  /// again or to upgrade the app, without a timer. One that fails for good
  /// is marked and skipped.
  Future<void> flush() => _serial(_flush);

  Future<void> _flush() async {
    if (_heldUntil case final until? when DateTime.now().isBefore(until)) return;
    _heldUntil = null;
    _retry?.cancel();
    for (final p in await store.outbox()) {
      if (p.failed) continue;
      try {
        final m = (await lark.sendMessage(p.request)).message;
        await store.removePending(p.clientMsgId);
        // It is in lark; what fails now, the next sync brings.
        await _onMessage(m).onError<Exception>((_, _) {});
      } on Exception catch (e) {
        if (e is SailException && !_keeps(e)) {
          p.error = e.code;
          await store.putPending(p);
        } else {
          p.attempts++;
          await store.putPending(p);
          _events.add(OutboxChanged(await store.outbox()));
          if (!_stopped && (e is! SailException || _transient(e))) {
            final wait = _backoff(p.attempts, e);
            if (e is SailException && e.retryAfter != null) {
              _heldUntil = DateTime.now().add(wait);
            }
            _retry = Timer(wait, () {
              _heldUntil = null;
              unawaited(flush());
            });
          }
          return;
        }
      }
      _events.add(OutboxChanged(await store.outbox()));
    }
  }

  static bool _transient(SailException e) => e.isTransient || e.code.startsWith('PIER_');

  /// Whether a message waits after [e] rather than failing for good.
  static bool _keeps(SailException e) =>
      _transient(e) || e.kind == ErrorKind.unauthenticated || e.kind == ErrorKind.upgradeRequired;

  // What the user does to a conversation. lark tells the user's other
  // devices of it, not the one that did it, so these also change the store.

  Future<void> _own(Int64 id, void Function(Membership) change) async {
    await _serial(() => _updateMembership(id, change));
    _events.add(ConversationsChanged({id}));
  }

  /// Marks a conversation read up to [seq], or to its newest with null,
  /// and ends a mark of [markUnread].
  Future<void> markRead(Int64 conversationId, [Int64? seq]) async {
    final res = await lark.markRead(conversationId, seq ?? Int64.ZERO);
    await _own(
      conversationId,
      (m) => m
        ..readSeq = res.readSeq
        ..unreadCount = res.unreadCount
        ..markedUnread = false,
    );
    if (res.unreadCount > Int64.ZERO) await _recount(conversationId);
  }

  /// What is left unread may count messages that this device has yet to get:
  /// lark tells through which one it counts.
  Future<void> _recount(Int64 id) =>
      _serial(() => _unlessGone(id, () => _refresh(id)).onError<Exception>((_, _) {}));

  /// Marks a conversation unread until the user reads it or writes in it;
  /// show it by `membership.markedUnread`. A lark that does not have it yet
  /// fails with [unsupportedCode], and nothing changes.
  Future<void> markUnread(Int64 conversationId) async {
    await lark.markUnread(conversationId);
    await _own(conversationId, (m) => m.markedUnread = true);
  }

  /// Pins a conversation to the top of [Store.chatList], or unpins it.
  Future<void> setPinned(Int64 conversationId, bool pinned) async {
    final time = await lark.setPinned(conversationId, pinned);
    await _own(conversationId, (m) => _pin(m, time == null ? null : Timestamp.fromDateTime(time)));
  }

  /// Turns push notifications of a conversation off or on.
  Future<void> setMuted(Int64 conversationId, bool muted) async {
    await lark.setMuted(conversationId, muted);
    await _own(conversationId, (m) => m.muted = muted);
  }

  /// Puts a hidden conversation back on [Store.chatList]. A lark that does
  /// not have it yet fails with [unsupportedCode], and nothing changes.
  Future<void> unhideConversation(Int64 conversationId) async {
    await lark.unhideConversation(conversationId);
    await _own(conversationId, (m) => m.hidden = false);
  }

  /// Takes a conversation off [Store.chatList] until its next message, or
  /// until [unhideConversation].
  Future<void> hideConversation(Int64 conversationId) async {
    await lark.hideConversation(conversationId);
    await _own(conversationId, (m) => m.hidden = true);
  }

  /// Clears the user's own history of a conversation through [throughSeq],
  /// or through the newest message the store has.
  Future<void> clearHistory(Int64 conversationId, [Int64? throughSeq]) async {
    final through = throughSeq ?? (await store.conversation(conversationId))?.maxSeq ?? Int64.ZERO;
    if (through <= Int64.ZERO) return;
    final res = await lark.clearHistory(conversationId, through);
    await _serial(
      () => _applyCleared(conversationId, res.clearedThrough, res.readSeq, res.unreadCount),
    );
    if (res.unreadCount > Int64.ZERO) await _recount(conversationId);
    _events.add(ConversationsChanged({conversationId}));
  }

  /// Adds an emoji of the user's to a message.
  Future<void> addReaction(Int64 conversationId, Int64 seq, String emoji) async {
    final res = await lark.addReaction(conversationId, seq, emoji);
    await _reacted(conversationId, seq, res.hasEvent() ? res.event : null, res.reactions);
  }

  /// Takes the user's emoji back from a message.
  Future<void> removeReaction(Int64 conversationId, Int64 seq, String emoji) async {
    final res = await lark.removeReaction(conversationId, seq, emoji);
    await _reacted(conversationId, seq, res.hasEvent() ? res.event : null, res.reactions);
  }

  Future<void> _reacted(Int64 id, Int64 seq, Message? event, List<ReactionCount> now) =>
      _serial(() async {
        if (event != null) {
          await _onMessage(event);
          return;
        }
        final t = await store.message(id, seq);
        if (t == null) return;
        t.reactions
          ..clear()
          ..addAll(now);
        await store.putMessages([t]);
        _events.add(MessagesChanged(id, [t]));
      });

  /// Recalls a message.
  Future<void> recallMessage(Int64 conversationId, Int64 seq) async {
    final res = await lark.recallMessage(conversationId, seq);
    await _serial(() => _onMessage(res.event));
  }

  /// Edits a text message of the user's.
  Future<void> editMessage(EditMessageRequest request) async {
    final res = await lark.editMessage(request);
    await _serial(() => _onMessage(res.event));
  }

  /// Leaves speaking in a group to its owner and admins, or lets everyone
  /// speak again.
  Future<void> setGroupSilence(Int64 conversationId, bool silenceAll) =>
      _group(() => lark.setGroupSilence(conversationId, silenceAll));

  /// Renames a group or changes its picture.
  Future<void> updateGroup(Int64 conversationId, {String? name, String? avatarKey}) =>
      _group(() => lark.updateGroup(conversationId, name: name, avatarKey: avatarKey));

  /// Returns the direct conversation with [peerId], creating it if needed.
  Future<Conversation> createDirectConversation(String peerId) =>
      _group(() => lark.createDirectConversation(peerId));

  /// Creates a group owned by the user; see [LarkClient.createGroup].
  Future<Conversation> createGroup(
    String name,
    List<String> memberIds, {
    String avatarKey = '',
    String? clientGroupId,
  }) => _group(
    () => lark.createGroup(name, memberIds, avatarKey: avatarKey, clientGroupId: clientGroupId),
  );

  /// Stores the conversation that [call] returns, and the messages it told
  /// of itself with.
  Future<Conversation> _group(Future<Conversation> Function() call) async {
    final c = await call();
    await _serial(() async {
      await store.putConversation(c);
      await _catchUp(c.conversationId, c.maxSeq).onError<Exception>((_, _) {});
    });
    _events.add(ConversationsChanged({c.conversationId}));
    return c;
  }

  /// Leaves a group, which goes from the store.
  Future<void> leaveConversation(Int64 conversationId) =>
      _gone(conversationId, () => lark.leaveConversation(conversationId));

  /// Disbands a group the user owns, which goes from the store.
  Future<void> disbandGroup(Int64 conversationId) =>
      _gone(conversationId, () => lark.disbandGroup(conversationId));

  Future<void> _gone(Int64 id, Future<void> Function() call) async {
    await call();
    await _serial(() => store.deleteConversation(id));
    _events.add(ConversationsChanged({id}));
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
