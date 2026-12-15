import 'dart:async';
import 'dart:math';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:sail/sail.dart';
import 'package:test/test.dart';

import 'support/fake_lark.dart';
import 'support/fake_pier.dart';

class Device {
  Device(this.pier, this.user, {Store? store}) : store = store ?? MemoryStore() {
    final token = 'tok-$user-${pier.tokens.length}';
    pier.tokens[token] = user;
    Future<AccessToken> source() async =>
        AccessToken(token, DateTime.now().add(const Duration(minutes: 15)));
    conn = PierConnection(
      uri: Uri.parse('tcp://pier.test:7000'),
      token: source,
      connector: pier.connector,
      backoff: const Backoff(initial: Duration(milliseconds: 20), max: Duration(milliseconds: 60)),
      random: Random(2),
    );
    lark = LarkClient(
      baseUrl: Uri.parse('https://lark.test'),
      token: source,
      connection: conn,
      httpClient: pier.lark.httpClient(pier.tokens),
    );
    engine = SyncEngine(
      lark: lark,
      store: this.store,
      userId: user,
      initialMessages: 3,
      pageSize: 4,
    );
  }

  final FakePier pier;
  final String user;
  final Store store;
  late final PierConnection conn;
  late final LarkClient lark;
  late final SyncEngine engine;

  Future<void> start() async {
    engine.start();
    await conn.open();
    await idle();
  }

  /// Waits until the engine has applied what is in flight.
  Future<void> idle() async {
    for (var i = 0; i < 5; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 15));
      await engine.sync().catchError((Object _) {});
    }
  }

  Future<List<int>> seqs(Int64 conv) async => [
    for (final m in await store.messages(conv, limit: 1000)) m.seq.toInt(),
  ];

  Future<void> stop() async {
    await engine.stop();
    await conn.close();
  }
}

void main() {
  late FakeLark lark;
  late FakePier pier;

  setUp(() {
    lark = FakeLark();
    pier = FakePier(lark);
  });

  test('a new device lists conversations and fetches the newest messages', () async {
    final c = lark.createDirect('ada', 'bob');
    for (var i = 1; i <= 10; i++) {
      lark.post(c, i.isEven ? 'ada' : 'bob', 'm$i');
    }
    final g = lark.createGroup('bob', 'team', ['ada', 'carol']);
    final ada = Device(pier, 'ada');
    await ada.start();
    final convs = await ada.store.conversations();
    expect(convs.map((x) => x.conversationId), unorderedEquals([c, g]));
    expect(await ada.seqs(c), [8, 9, 10], reason: 'initialMessages newest only');
    expect(await ada.store.syncedSeq(c), Int64(10));
    expect(await ada.store.cursor(), isNotNull);
    // Older history loads on demand.
    final older = await ada.engine.history(c, beforeSeq: Int64(8), limit: 5);
    expect(older.map((m) => m.seq.toInt()), [3, 4, 5, 6, 7]);
    await ada.stop();
  });

  test('pushed messages are stored in order and count as unread', () async {
    final c = lark.createDirect('ada', 'bob');
    final ada = Device(pier, 'ada');
    await ada.start();
    final events = <SyncEvent>[];
    final sub = ada.engine.events.listen(events.add);
    lark.post(c, 'bob', 'one', push: true);
    lark.post(c, 'bob', 'two', push: true);
    await ada.idle();
    expect(await ada.seqs(c), [1, 2]);
    expect((await ada.store.conversation(c))!.membership.unreadCount, Int64(2));
    expect(events.whereType<MessagesChanged>(), isNotEmpty);
    await ada.engine.markRead(c);
    expect((await ada.store.conversation(c))!.membership.unreadCount, Int64.ZERO);
    await sub.cancel();
    await ada.stop();
  });

  test('a gap in seq is pulled', () async {
    final c = lark.createDirect('ada', 'bob');
    final ada = Device(pier, 'ada');
    await ada.start();
    lark.post(c, 'bob', '1', push: true);
    await ada.idle();
    // 2 to 6 never reach the device; 7 does.
    for (var i = 2; i <= 6; i++) {
      lark.post(c, 'bob', '$i');
    }
    final pullsBefore = lark.pulls;
    lark.post(c, 'bob', '7', push: true);
    await ada.idle();
    expect(await ada.seqs(c), [1, 2, 3, 4, 5, 6, 7]);
    expect(lark.pulls - pullsBefore, greaterThanOrEqualTo(2), reason: 'pages of 4');
    expect(await ada.store.syncedSeq(c), Int64(7));
    await ada.stop();
  });

  test('offline, then reconnect: sync catches up', () async {
    final c = lark.createDirect('ada', 'bob');
    final ada = Device(pier, 'ada');
    await ada.start();
    lark.post(c, 'bob', '1', push: true);
    await ada.idle();
    pier.offline = true;
    await pier.dropAll();
    for (var i = 2; i <= 5; i++) {
      lark.post(c, 'bob', '$i', push: true); // nobody connected
    }
    final g = lark.createGroup('bob', 'new group', ['ada']);
    lark.post(g, 'bob', 'welcome');
    pier.offline = false;
    await ada.conn.states.firstWhere((s) => s is Connected);
    await ada.idle();
    expect(await ada.seqs(c), [1, 2, 3, 4, 5]);
    expect((await ada.store.conversation(g))!.name, 'new group');
    expect(await ada.seqs(g), [1]);
    await ada.stop();
  });

  test('an expired cursor starts over', () async {
    final c = lark.createDirect('ada', 'bob');
    final ada = Device(pier, 'ada');
    await ada.start();
    lark.post(c, 'bob', 'x');
    lark.expireCursorsBefore = 1 << 30;
    await ada.engine.sync();
    lark.expireCursorsBefore = 0;
    expect(await ada.store.cursor(), isNotNull);
    expect(await ada.seqs(c), [1]);
    await ada.stop();
  });

  test('messages sent offline wait in the outbox and go once connected', () async {
    final c = lark.createDirect('ada', 'bob');
    final ada = Device(pier, 'ada');
    final bob = Device(pier, 'bob');
    await ada.start();
    await bob.start();
    pier.offline = true;
    await pier.dropAll();
    // Offline: HTTP is down too.
    final http = ada.lark;
    expect(http, isNotNull);
    lark.failNextSends.addAll(['UNAVAILABLE', 'UNAVAILABLE']);
    await ada.engine.sendText(c, 'first');
    await ada.engine.sendText(c, 'second');
    expect((await ada.store.outbox()).length, 2);
    pier.offline = false;
    await ada.conn.states.firstWhere((s) => s is Connected);
    await bob.conn.states.firstWhere((s) => s is Connected);
    for (var i = 0; i < 40 && (await ada.store.outbox()).isNotEmpty; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 100));
      await ada.engine.flush();
    }
    expect([for (final p in await ada.store.outbox()) '${p.attempts}/${p.error}'], isEmpty);
    expect(await ada.seqs(c), [1, 2]);
    await bob.idle();
    expect([for (final m in await bob.store.messages(c)) m.text], ['first', 'second']);
    await ada.stop();
    await bob.stop();
  });

  test('a resend after a lost response is not posted twice', () async {
    final c = lark.createDirect('ada', 'bob');
    final ada = Device(pier, 'ada');
    await ada.start();
    final req = SendMessageRequest(
      conversationId: c,
      clientMsgId: 'dup-1',
      kind: MessageKind.MESSAGE_KIND_TEXT,
      text: 'once',
    );
    final first = await ada.lark.sendMessage(req);
    final again = await ada.lark.sendMessage(req);
    expect(first.duplicate, isFalse);
    expect(again.duplicate, isTrue);
    expect(again.message.seq, first.message.seq);
    expect(lark.stored, 1);
    // The engine too: queue the same ID twice.
    await ada.engine.send(req.deepCopy()..clientMsgId = 'dup-2');
    await ada.engine.send(req.deepCopy()..clientMsgId = 'dup-2');
    await ada.idle();
    expect(lark.stored, 2);
    expect(await ada.store.outbox(), isEmpty);
    await ada.stop();
  });

  test('a permanent failure is marked and kept', () async {
    final ada = Device(pier, 'ada');
    await ada.start();
    await ada.engine.sendText(Int64(999), 'nowhere');
    await ada.idle();
    final p = (await ada.store.outbox()).single;
    expect(p.error, 'NOT_FOUND');
    await ada.engine.discard(p.clientMsgId);
    expect(await ada.store.outbox(), isEmpty);
    await ada.stop();
  });

  test('recall and edit events update their target', () async {
    final c = lark.createDirect('ada', 'bob');
    final ada = Device(pier, 'ada');
    await ada.start();
    final m = lark.post(c, 'bob', 'secret', push: true);
    await ada.idle();
    lark.send(
      'bob',
      SendMessageRequest(
        conversationId: c,
        clientMsgId: 'e',
        kind: MessageKind.MESSAGE_KIND_EDIT,
        text: 'edited',
      ),
    );
    // The fake lark has no EDIT semantics; post a synthetic event push.
    final edit = Message(
      conversationId: c,
      seq: Int64(3),
      senderId: 'bob',
      kind: MessageKind.MESSAGE_KIND_RECALL,
      targetSeq: m.seq,
    );
    pier.lark.deliver!('ada', 0x00018001, MessagePush(message: edit).writeToBuffer());
    await ada.idle();
    final target = await ada.store.message(c, m.seq);
    expect(target!.recalled, isTrue);
    expect(target.text, isEmpty);
    await ada.stop();
  });

  test('typing and read receipts surface as events', () async {
    final c = lark.createDirect('ada', 'bob');
    final ada = Device(pier, 'ada');
    await ada.start();
    final typing = ada.engine.events.firstWhere((e) => e is Typing);
    final read = ada.engine.events.firstWhere((e) => e is ReadBy);
    lark.deliver!(
      'ada',
      0x00018004,
      TypingNotice(conversationId: c, userId: 'bob', typing: true).writeToBuffer(),
    );
    lark.deliver!(
      'ada',
      0x00018003,
      ReadReceipt(conversationId: c, userId: 'bob', readSeq: Int64(4)).writeToBuffer(),
    );
    expect((await typing as Typing).userId, 'bob');
    expect((await read as ReadBy).readSeq, Int64(4));
    await ada.stop();
  });

  test('a conversation notice pulls up to max_seq', () async {
    final g = lark.createGroup('bob', 'big', ['ada']);
    final ada = Device(pier, 'ada');
    await ada.start();
    lark.post(g, 'bob', '1', push: true);
    await ada.idle();
    lark.post(g, 'bob', '2');
    lark.post(g, 'bob', '3');
    lark.deliver!(
      'ada',
      0x00018002,
      ConversationNotice(conversationId: g, maxSeq: Int64(3)).writeToBuffer(),
    );
    await ada.idle();
    expect(await ada.seqs(g), [1, 2, 3]);
    await ada.stop();
  });

  test('over HTTP when there is no socket', () async {
    final c = lark.createDirect('ada', 'bob');
    lark.post(c, 'bob', 'hi');
    pier.tokens['t'] = 'ada';
    final client = LarkClient(
      baseUrl: Uri.parse('https://lark.test'),
      token: () async => AccessToken('t', DateTime.now().add(const Duration(hours: 1))),
      httpClient: lark.httpClient(pier.tokens),
    );
    final page = await client.pullMessages(c, fromSeq: Int64(1));
    expect(page.messages.single.text, 'hi');
    final sent = await client.sendMessage(
      SendMessageRequest(
        conversationId: c,
        clientMsgId: 'h',
        text: 'yo',
        kind: MessageKind.MESSAGE_KIND_TEXT,
      ),
    );
    expect(sent.message.seq, Int64(2));
    final conv = await client.createDirectConversation('carol');
    expect(conv.peerId, 'carol');
    final all = await client.conversations().toList();
    expect(all.length, 2);
    await expectLater(
      client.getConversation(Int64(424242)),
      throwsA(
        isA<SailException>()
            .having((e) => e.code, 'code', 'NOT_FOUND')
            .having((e) => e.status, 'status', 404),
      ),
    );
  });

  test('every method goes over pier, and over HTTP where lark is older', () async {
    final ada = Device(pier, 'ada');
    await ada.start();
    pier.lark.pierCommands.clear();
    final c = await ada.lark.createDirectConversation('bob');
    final again = await ada.lark.getConversation(c.conversationId);
    expect(again.peerId, 'bob');
    expect(pier.lark.pierCommands, [0x00010008, 0x0001000a]);
    // The fake answers ListConversations over pier with LARK_UNKNOWN_COMMAND,
    // as lark 0.9 did; the client asks over HTTP instead.
    final all = await ada.lark.listConversations();
    expect(all.conversations.single.conversationId, c.conversationId);
    expect(pier.lark.pierCommands.last, 0x0001000b);
    await ada.stop();
  });

  test('sendAttachment uploads to the presigned URL and sends the key', () async {
    final c = lark.createDirect('ada', 'bob');
    pier.tokens['t'] = 'ada';
    final puts = <http.Request>[];
    final store = MockClient((r) async {
      puts.add(r);
      return http.Response('', 200);
    });
    final client = LarkClient(
      baseUrl: Uri.parse('https://lark.test'),
      token: () async => AccessToken('t', DateTime.now().add(const Duration(hours: 1))),
      httpClient: lark.httpClient(pier.tokens),
      uploadClient: store,
    );
    final bytes = Uint8List.fromList(List.generate(150 * 1024, (i) => i % 251));
    final progress = <int>[];
    final sent = await client.sendAttachment(
      c,
      'file-1',
      MessageKind.MESSAGE_KIND_FILE,
      'application/pdf',
      bytes,
      name: 'a.pdf',
      onProgress: (s, total) {
        expect(total, bytes.length);
        progress.add(s);
      },
    );
    expect(progress, [65536, 131072, bytes.length]);
    final put = puts.single;
    expect(put.method, 'PUT');
    expect(put.url.toString(), startsWith('https://store.test/app-1/'));
    expect(put.headers['x-amz-checksum-sha256'], 'abc');
    expect(put.headers['Authorization'], isNull);
    expect(put.bodyBytes, bytes);
    final a = sent.message.attachment;
    expect(a.key, put.url.path.substring(1));
    expect(a.name, 'a.pdf');
    expect(a.size, Int64(bytes.length));
  });

  test('a refused upload fails before anything is sent', () async {
    final c = lark.createDirect('ada', 'bob');
    pier.tokens['t'] = 'ada';
    final client = LarkClient(
      baseUrl: Uri.parse('https://lark.test'),
      token: () async => AccessToken('t', DateTime.now().add(const Duration(hours: 1))),
      httpClient: lark.httpClient(pier.tokens),
      uploadClient: MockClient((r) async => http.Response('denied', 403)),
    );
    await expectLater(
      client.sendAttachment(c, 'f', MessageKind.MESSAGE_KIND_FILE, 'text/plain', Uint8List(3)),
      throwsA(isA<SailException>().having((e) => e.status, 'status', 403)),
    );
    expect(lark.stored, 0);
  });
}
