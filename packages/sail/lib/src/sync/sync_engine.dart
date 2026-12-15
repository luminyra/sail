import 'dart:async';
import 'dart:math';

import 'package:fixnum/fixnum.dart';

import '../connection.dart';
import '../errors.dart';
import '../lark/lark_client.dart';
import '../proto/lark/chat/v1/chat.pb.dart';
import '../proto/lark/chat/v1/resources.pb.dart';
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

  /// Syncs and sends the outbox, as on every connect. Errors are left for
  /// the next connect, except that a failed outbox send is retried later.
  Future<void> resume() async {
    try {
      await sync();
    } on SailException {
      // The next connect or notice syncs again.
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
        ..updateTime = a.updateTime;
    }
    c.membership.hidden = false;
    await store.putConversation(c);
    await _catchUp(a.conversationId, a.maxSeq);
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
    if (maxSeq == Int64.ZERO) return;
    if (initialMessages > 0) {
      final page = await lark.pullMessages(
        id,
        fromSeq: maxSeq,
        limit: initialMessages,
        direction: Direction.DIRECTION_BACKWARD,
      );
      await _store(id, page.messages.reversed.toList());
    }
    await store.setSyncedSeq(id, maxSeq);
  }

  Future<void> _store(Int64 id, List<Message> messages) async {
    if (messages.isEmpty) return;
    await store.putMessages(messages);
    final changed = [...messages];
    for (final m in messages) {
      final target = await _applyEvent(m);
      if (target != null) changed.add(target);
    }
    _events.add(MessagesChanged(id, changed));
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
        await _catchUp(notice.conversationId, notice.maxSeq);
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
      c.membership.hidden = false;
    }
    await store.putConversation(c);
    _events.add(ConversationsChanged({id}));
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
