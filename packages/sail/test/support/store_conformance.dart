import 'package:protobuf/well_known_types/google/protobuf/timestamp.pb.dart';
import 'package:sail/sail.dart';
import 'package:test/test.dart';

/// The behavior every [Store] must have. [open] returns an empty store;
/// [reopen], when given, returns the same store as a new instance, as after
/// a restart.
void storeConformance(Future<Store> Function() open, {Future<Store> Function(Store)? reopen}) {
  late Store store;
  setUp(() async => store = await open());

  Message msg(int conv, int seq, [String text = '']) => Message(
    conversationId: Int64(conv),
    seq: Int64(seq),
    senderId: 'ada',
    kind: MessageKind.MESSAGE_KIND_TEXT,
    text: text.isEmpty ? 'm$seq' : text,
  );

  Conversation conv(int id, int updatedSeconds) => Conversation(
    conversationId: Int64(id),
    type: ConversationType.CONVERSATION_TYPE_GROUP,
    name: 'c$id',
    updateTime: Timestamp(seconds: Int64(updatedSeconds)),
    membership: Membership(readSeq: Int64(1), unreadCount: Int64(2)),
  );

  test('cursor', () async {
    expect(await store.cursor(), isNull);
    await store.setCursor('c1');
    expect(await store.cursor(), 'c1');
    await store.setCursor(null);
    expect(await store.cursor(), isNull);
  });

  test('conversations are upserted and listed newest first', () async {
    await store.putConversation(conv(1, 10));
    await store.putConversation(conv(2, 30));
    await store.putConversation(conv(3, 20));
    await store.putConversation(conv(1, 40)..name = 'renamed');
    final list = await store.conversations();
    expect(list.map((c) => c.conversationId.toInt()), [1, 2, 3]);
    expect(list.first.name, 'renamed');
    expect((await store.conversation(Int64(3)))!.membership.unreadCount, Int64(2));
    expect(await store.conversation(Int64(9)), isNull);
  });

  test('attributes are kept and looked up', () async {
    await store.putConversation(conv(1, 10)..attributes.addAll({'agent': 'helper', 'topic': 'x'}));
    await store.putConversation(conv(2, 30)..attributes['agent'] = 'helper');
    await store.putConversation(conv(3, 20)..attributes['agent'] = 'other');
    expect((await store.conversation(Int64(1)))!.attributes, {'agent': 'helper', 'topic': 'x'});
    expect(
      (await store.conversationsWithAttribute(
        'agent',
        'helper',
      )).map((c) => c.conversationId.toInt()),
      [2, 1],
    );
    // Replacing the conversation replaces its attributes.
    await store.putConversation(conv(2, 30));
    expect(
      (await store.conversationsWithAttribute(
        'agent',
        'helper',
      )).map((c) => c.conversationId.toInt()),
      [1],
    );
    expect(await store.conversationsWithAttribute('topic', 'y'), isEmpty);
    await store.deleteConversation(Int64(1));
    expect(await store.conversationsWithAttribute('agent', 'helper'), isEmpty);
    await store.clear();
    expect(await store.conversationsWithAttribute('agent', 'other'), isEmpty);
  });

  test('the chat list has the pinned first and leaves out the hidden', () async {
    await store.putConversation(conv(1, 10)..membership.pinTime = Timestamp(seconds: Int64(5)));
    await store.putConversation(
      conv(2, 30)..membership.pinTime = Timestamp(seconds: Int64(5), nanos: 1000),
    );
    await store.putConversation(conv(3, 20));
    await store.putConversation(conv(4, 40)..membership.hidden = true);
    await store.putConversation(conv(5, 50));
    Future<List<int>> ids({bool hidden = false}) async => [
      for (final c in await store.chatList(includeHidden: hidden)) c.conversationId.toInt(),
    ];
    expect(await ids(), [2, 1, 5, 3]);
    expect(await ids(hidden: true), [2, 1, 5, 4, 3]);
    // Unpinned and shown again.
    await store.putConversation(conv(2, 30));
    await store.putConversation(conv(4, 40));
    expect(await ids(), [1, 5, 4, 2, 3]);
  });

  test('messages go up to a seq, of one conversation', () async {
    await store.putMessages([for (var i = 1; i <= 5; i++) msg(1, i)]);
    await store.putMessages([msg(2, 1)]);
    await store.setSyncedSeq(Int64(1), Int64(5));
    await store.deleteMessages(Int64(1), Int64(3));
    await store.deleteMessages(Int64(9), Int64(3));
    expect((await store.messages(Int64(1))).map((m) => m.seq.toInt()), [4, 5]);
    expect((await store.messages(Int64(2))).length, 1);
    expect(await store.syncedSeq(Int64(1)), Int64(5));
  });

  test('returned objects are copies', () async {
    await store.putConversation(conv(1, 10));
    (await store.conversation(Int64(1)))!.name = 'changed';
    expect((await store.conversation(Int64(1)))!.name, 'c1');
  });

  test('messages by seq, before a seq and limited', () async {
    await store.putMessages([for (var i = 1; i <= 10; i++) msg(1, i)]);
    await store.putMessages([msg(2, 1)]);
    await store.putMessages([msg(1, 5, 'edited')]);
    expect((await store.message(Int64(1), Int64(5)))!.text, 'edited');
    expect(await store.message(Int64(1), Int64(11)), isNull);
    final newest = await store.messages(Int64(1), limit: 3);
    expect(newest.map((m) => m.seq.toInt()), [8, 9, 10]);
    final before = await store.messages(Int64(1), beforeSeq: Int64(5), limit: 10);
    expect(before.map((m) => m.seq.toInt()), [1, 2, 3, 4]);
    expect(await store.messages(Int64(3)), isEmpty);
  });

  test('synced seq', () async {
    expect(await store.syncedSeq(Int64(1)), Int64.ZERO);
    await store.setSyncedSeq(Int64(1), Int64(42));
    expect(await store.syncedSeq(Int64(1)), Int64(42));
  });

  test('deleting a conversation removes its messages', () async {
    await store.putConversation(conv(1, 10));
    await store.putMessages([msg(1, 1)]);
    await store.setSyncedSeq(Int64(1), Int64(1));
    await store.deleteConversation(Int64(1));
    expect(await store.conversation(Int64(1)), isNull);
    expect(await store.messages(Int64(1)), isEmpty);
    expect(await store.syncedSeq(Int64(1)), Int64.ZERO);
  });

  test('outbox keeps order, attempts and errors', () async {
    final t0 = DateTime.utc(2026, 12, 16, 9);
    PendingMessage p(String id, int minutes) => PendingMessage(
      request: SendMessageRequest(conversationId: Int64(1), clientMsgId: id, text: id),
      created: t0.add(Duration(minutes: minutes)),
    );
    await store.putPending(p('b', 2));
    await store.putPending(p('a', 1));
    final b = p('b', 2)
      ..attempts = 3
      ..error = 'PERMISSION_DENIED';
    await store.putPending(b);
    final list = await store.outbox();
    expect(list.map((e) => e.clientMsgId), ['a', 'b']);
    expect(list.last.attempts, 3);
    expect(list.last.error, 'PERMISSION_DENIED');
    expect(list.last.request.text, 'b');
    expect(list.first.created, t0.add(const Duration(minutes: 1)));
    await store.removePending('a');
    expect((await store.outbox()).map((e) => e.clientMsgId), ['b']);
  });

  test('clear forgets everything', () async {
    await store.setCursor('c');
    await store.putConversation(conv(1, 1));
    await store.putMessages([msg(1, 1)]);
    await store.putPending(
      PendingMessage(
        request: SendMessageRequest(clientMsgId: 'x'),
        created: DateTime.now(),
      ),
    );
    await store.clear();
    expect(await store.cursor(), isNull);
    expect(await store.conversations(), isEmpty);
    expect(await store.messages(Int64(1)), isEmpty);
    expect(await store.outbox(), isEmpty);
  });

  if (reopen != null) {
    test('survives a restart', () async {
      await store.setCursor('c9');
      await store.putConversation(conv(1, 1)..attributes['agent'] = 'helper');
      await store.putMessages([msg(1, 1)]);
      await store.setSyncedSeq(Int64(1), Int64(1));
      await store.putPending(
        PendingMessage(
          request: SendMessageRequest(clientMsgId: 'x', text: 'queued'),
          created: DateTime.utc(2026),
        ),
      );
      final again = await reopen(store);
      expect(await again.cursor(), 'c9');
      expect((await again.conversation(Int64(1)))!.name, 'c1');
      expect((await again.conversationsWithAttribute('agent', 'helper')).single.name, 'c1');
      expect((await again.message(Int64(1), Int64(1)))!.text, 'm1');
      expect(await again.syncedSeq(Int64(1)), Int64(1));
      expect((await again.outbox()).single.request.text, 'queued');
    });
  }
}
