import 'package:fixnum/fixnum.dart';

import '../proto/lark/chat/v1/resources.pb.dart';
import 'store.dart';

/// A [Store] in memory, for tests and for apps that keep nothing offline.
class MemoryStore implements Store {
  String? _cursor;
  final _conversations = <Int64, Conversation>{};
  final _messages = <Int64, Map<Int64, Message>>{};
  final _synced = <Int64, Int64>{};
  final _outbox = <String, PendingMessage>{};

  @override
  Future<String?> cursor() async => _cursor;

  @override
  Future<void> setCursor(String? cursor) async => _cursor = cursor;

  @override
  Future<void> putConversation(Conversation conversation) async =>
      _conversations[conversation.conversationId] = conversation.deepCopy();

  @override
  Future<Conversation?> conversation(Int64 id) async => _conversations[id]?.deepCopy();

  @override
  Future<List<Conversation>> conversations() async {
    final list = [for (final c in _conversations.values) c.deepCopy()];
    list.sort(compareConversations);
    return list;
  }

  @override
  Future<List<Conversation>> conversationsWithAttribute(String key, String value) async {
    final list = [
      for (final c in _conversations.values)
        if (c.attributes[key] == value) c.deepCopy(),
    ];
    list.sort(compareConversations);
    return list;
  }

  @override
  Future<List<Conversation>> chatList({bool includeHidden = false}) async => [
    for (final c in _conversations.values)
      if (includeHidden || !c.membership.hidden) c.deepCopy(),
  ]..sort(compareChatList);

  @override
  Future<void> deleteMessages(Int64 conversationId, Int64 throughSeq) async =>
      _messages[conversationId]?.removeWhere((seq, _) => seq <= throughSeq);

  @override
  Future<void> deleteConversation(Int64 id) async {
    _conversations.remove(id);
    _messages.remove(id);
    _synced.remove(id);
  }

  @override
  Future<void> putMessages(List<Message> messages) async {
    for (final m in messages) {
      (_messages[m.conversationId] ??= {})[m.seq] = m.deepCopy();
    }
  }

  @override
  Future<Message?> message(Int64 conversationId, Int64 seq) async =>
      _messages[conversationId]?[seq]?.deepCopy();

  @override
  Future<List<Message>> messages(Int64 conversationId, {Int64? beforeSeq, int limit = 50}) async {
    final all = [
      for (final m in (_messages[conversationId] ?? const <Int64, Message>{}).values)
        if (beforeSeq == null || m.seq < beforeSeq) m.deepCopy(),
    ]..sort((a, b) => a.seq.compareTo(b.seq));
    return all.length > limit ? all.sublist(all.length - limit) : all;
  }

  @override
  Future<Int64> syncedSeq(Int64 conversationId) async => _synced[conversationId] ?? Int64.ZERO;

  @override
  Future<void> setSyncedSeq(Int64 conversationId, Int64 seq) async => _synced[conversationId] = seq;

  @override
  Future<void> putPending(PendingMessage pending) async => _outbox[pending.clientMsgId] = pending;

  @override
  Future<List<PendingMessage>> outbox() async =>
      _outbox.values.toList()..sort((a, b) => a.created.compareTo(b.created));

  @override
  Future<void> removePending(String clientMsgId) async => _outbox.remove(clientMsgId);

  @override
  Future<void> clear() async {
    _cursor = null;
    _conversations.clear();
    _messages.clear();
    _synced.clear();
    _outbox.clear();
  }
}
