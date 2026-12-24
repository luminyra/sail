@Tags(['e2e'])
@TestOn('vm')
library;

import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

import 'package:sail/sail.dart';
import 'package:test/test.dart';

/// Runs against real ward, pier and lark behind a real quay; see
/// tool/e2e.sh.
void main() {
  final env = Platform.environment;
  String need(String k) => env[k] ?? (throw StateError('$k is not set; run tool/e2e.sh'));
  final run = Random().nextInt(1 << 30).toRadixString(36);
  const password = 'correct horse battery staple';

  // Over TCP, or as a WebSocket through the gateway.
  Sail client(String user, {bool ws = false, Store? store, Uri? lark}) => Sail(
    SailConfig.gateway(
      Uri.parse(need('SAIL_E2E_GATEWAY')),
      ward: Uri.parse(need('SAIL_E2E_WARD')),
      appId: need('SAIL_E2E_APP'),
      pier: ws ? null : Uri.parse(need('SAIL_E2E_PIER_TCP')),
      lark: lark,
      device: Device(deviceId: '$user-$ws', platform: 'macos', name: 'e2e'),
    ),
    store: store,
    backoff: const Backoff(initial: Duration(milliseconds: 100), max: Duration(milliseconds: 500)),
  );

  Future<Sail> signUp(String name, {bool ws = false, Uri? lark}) async {
    final s = client(name, ws: ws, lark: lark);
    await s.ward.register(username: name, password: password);
    await s.signIn(name, password);
    return s;
  }

  Future<void> eventually(Future<bool> Function() ok, String what) async {
    for (var i = 0; i < 100; i++) {
      if (await ok()) return;
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }
    fail('timed out waiting for $what');
  }

  Future<List<String>> texts(Sail s, Int64 conv) async => [
    for (final m in await s.store.messages(conv, limit: 500))
      if (m.kind == MessageKind.MESSAGE_KIND_TEXT) m.text,
  ];

  test('two users chat, one goes offline, comes back and catches up', () async {
    final ada = await signUp('ada$run');
    final bob = await signUp('bob$run', ws: true);
    await ada.start();
    await bob.start();
    expect(ada.connection.state, isA<Connected>());
    expect(bob.connection.state, isA<Connected>());

    final conv = await ada.lark.createDirectConversation(bob.userId!);
    await ada.sync.sendText(conv.conversationId, 'hello bob');
    await eventually(
      () async => (await texts(bob, conv.conversationId)).contains('hello bob'),
      'bob gets the push',
    );
    final convAtBob = await bob.store.conversation(conv.conversationId);
    expect(convAtBob!.membership.unreadCount, Int64.ONE);

    // A resend with the same client ID is not posted twice.
    final req = SendMessageRequest(
      conversationId: conv.conversationId,
      clientMsgId: 'e2e-$run',
      kind: MessageKind.MESSAGE_KIND_TEXT,
      text: 'once',
    );
    final first = await bob.lark.sendMessage(req);
    final again = await bob.lark.sendMessage(req);
    expect(again.duplicate, isTrue);
    expect(again.message.seq, first.message.seq);

    // bob goes offline; ada sends more.
    await bob.connection.close();
    for (var i = 1; i <= 5; i++) {
      await ada.sync.sendText(conv.conversationId, 'while away $i');
    }
    await eventually(() async => (await ada.store.outbox()).isEmpty, 'ada outbox drains');

    // bob comes back: sync fills the gap.
    await bob.connection.open();
    await eventually(
      () async => (await texts(bob, conv.conversationId)).contains('while away 5'),
      'bob catches up',
    );
    final seqs = [
      for (final m in await bob.store.messages(conv.conversationId, limit: 100)) m.seq.toInt(),
    ];
    expect(seqs, [for (var i = 1; i <= seqs.length; i++) i], reason: 'no gaps');
    expect(await texts(bob, conv.conversationId), [
      'hello bob',
      'once',
      for (var i = 1; i <= 5; i++) 'while away $i',
    ]);

    // A message pushed after a missed one: the gap is pulled.
    await ada.lark.sendMessage(
      SendMessageRequest(
        conversationId: conv.conversationId,
        clientMsgId: 'gap-$run',
        kind: MessageKind.MESSAGE_KIND_TEXT,
        text: 'sent over HTTP',
      ),
    );
    await ada.sync.sendText(conv.conversationId, 'last');
    await eventually(
      () async => (await texts(bob, conv.conversationId)).last == 'last',
      'bob gets the last',
    );

    await bob.sync.markRead(conv.conversationId);
    expect((await bob.store.conversation(conv.conversationId))!.membership.unreadCount, Int64.ZERO);

    // ada queues while pier is unreachable, then it flushes.
    await ada.connection.close();
    final pending = await ada.sync.sendText(conv.conversationId, 'queued');
    await eventually(
      () async => (await ada.store.outbox()).isEmpty,
      'queued message is sent over HTTP',
    );
    expect((await ada.store.outbox()).where((p) => p.clientMsgId == pending.clientMsgId), isEmpty);

    // A new device of bob bootstraps from lark.
    final bob2 = client(bob.userId!.isEmpty ? 'x' : 'bob$run');
    await bob2.signIn('bob$run', password);
    await bob2.start();
    await eventually(() async => (await bob2.store.conversations()).isNotEmpty, 'bob2 lists');
    expect((await bob2.store.conversations()).single.conversationId, conv.conversationId);

    await ada.signOut();
    await bob.signOut();
    await bob2.signOut();
  });

  test('a wrong password and a bad token are refused', () async {
    final s = client('nobody');
    await expectLater(
      s.signIn('nobody$run', 'wrong password here'),
      throwsA(isA<SailException>().having((e) => e.code, 'code', 'INVALID_LOGIN')),
    );
    final conn = PierConnection(
      uri: Uri.parse(need('SAIL_E2E_PIER_TCP')),
      token: () async => AccessToken('not-a-token', DateTime.now().add(const Duration(minutes: 1))),
    );
    await expectLater(
      conn.open(),
      throwsA(
        isA<DisconnectedException>().having((e) => e.reason, 'reason', CloseReason.unauthorized),
      ),
    );
  });

  test('pier refreshes the token in band', () async {
    final s = await signUp('carol$run');
    await s.start();
    await s.connection.refreshToken();
    expect(s.connection.isConnected, isTrue);
    await s.signOut();
  });

  test('every lark method and uploads work over pier alone', () async {
    // lark's HTTP address leads nowhere: only pier can answer.
    final nowhere = Uri.parse('http://127.0.0.1:9');
    final ada = await signUp('dora$run', lark: nowhere);
    final bob = await signUp('eli$run', ws: true, lark: nowhere);
    final cy = await signUp('fay$run');
    await ada.start();
    await bob.start();
    final l = ada.lark;

    final direct = await l.createDirectConversation(bob.userId!);
    final g = await l.createGroup('crew', [bob.userId!]);
    final id = g.conversationId;
    expect((await l.updateGroup(id, name: 'deck')).name, 'deck');
    expect((await bob.lark.getConversation(id)).name, 'deck');
    expect((await l.listConversations()).conversations.length, 2);
    expect(await bob.lark.addMembers(id, [cy.userId!]), [cy.userId!]);
    expect((await l.listMembers(id)).members.length, 3);
    await l.setMemberRole(id, bob.userId!, Role.ROLE_ADMIN);
    await bob.lark.setMuted(id, true);
    await bob.lark.removeMember(id, cy.userId!);
    await l.transferOwnership(id, bob.userId!);
    expect((await l.getConversation(id)).ownerId, bob.userId);
    await l.leaveConversation(id);
    await l.hideConversation(direct.conversationId);
    await bob.lark.disbandGroup(id);

    // An attachment: presigned over pier, bytes straight to the store.
    final bytes = Uint8List.fromList(List.generate(200 * 1024, (i) => i * 7 % 256));
    var reported = 0;
    final sent = await l.sendAttachment(
      direct.conversationId,
      'pdf-$run',
      MessageKind.MESSAGE_KIND_FILE,
      'application/pdf',
      bytes,
      name: 'report.pdf',
      onProgress: (s, _) => reported = s,
    );
    expect(reported, bytes.length);
    final link = await bob.lark.getDownloadUrl(direct.conversationId, sent.message.attachment.key);
    final got = await http.get(Uri.parse(link.url));
    expect(got.statusCode, 200);
    expect(got.bodyBytes, bytes);

    await ada.signOut();
    await bob.signOut();
    await cy.signOut();
  });

  test('a stream grows on the other device and its message replaces it', () async {
    final ada = await signUp('gus$run');
    final bob = await signUp('hal$run', ws: true);
    await ada.start();
    await bob.start();
    final conv = await ada.lark.createDirectConversation(bob.userId!);
    final id = conv.conversationId;
    await ada.sync.sendText(id, 'question');
    await eventually(() async => (await texts(bob, id)).contains('question'), 'bob syncs');
    await bob.sync.openConversation(id);

    final w = await StreamWriter.start(ada.lark, id, clientMsgId: 'stream-$run');
    await w.append('Hello');
    await w.append(', bob');
    await eventually(
      () async => bob.sync.streams(id).singleOrNull?.text == 'Hello, bob',
      'bob watches it grow',
    );
    expect(bob.sync.streams(id).single.senderId, ada.userId);
    expect(bob.isMachine(ada.userId!), isFalse);

    // A retried piece lands once.
    await ada.lark.appendStream(id, w.streamId, 1, ', bob');
    expect((await ada.lark.getStream(id, w.streamId)).text, 'Hello, bob');
    await expectLater(
      ada.lark.appendStream(id, w.streamId, 5, 'skip'),
      throwsA(isA<SailException>().having((e) => e.code, 'code', StreamErrors.outOfOrder)),
    );

    final m = await w.finish();
    expect(m.streamId, w.streamId);
    await eventually(
      () async => bob.sync.streams(id).isEmpty && (await texts(bob, id)).last == 'Hello, bob',
      'the message replaces the stream',
    );
    final stored = (await bob.store.messages(id)).last;
    expect(stored.streamId, w.streamId);

    // An aborted stream leaves nothing behind.
    final w2 = await StreamWriter.start(ada.lark, id);
    await w2.append('never mind');
    await eventually(() async => bob.sync.streams(id).isNotEmpty, 'bob sees the second');
    await w2.abort();
    await eventually(() async => bob.sync.streams(id).isEmpty, 'the aborted one goes');
    expect((await ada.lark.listStreams(id)), isEmpty);

    await ada.signOut();
    await bob.signOut();
  });
}
