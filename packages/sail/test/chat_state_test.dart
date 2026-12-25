import 'dart:async';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:sail/sail.dart' hide Device;
import 'package:test/test.dart';

import 'support/device.dart';
import 'support/fake_lark.dart';
import 'support/fake_pier.dart';

/// The user's own state of conversations and the reactions to messages, on
/// two devices of one user, over pier.
void main() {
  late FakeLark lark;
  late FakePier pier;
  late Device phone, laptop;

  setUp(() async {
    lark = FakeLark();
    pier = FakePier(lark);
    phone = Device(pier, 'ada');
    laptop = Device(pier, 'ada');
  });

  tearDown(() async {
    await phone.stop();
    await laptop.stop();
  });

  Future<void> start() async {
    await phone.start();
    await laptop.start();
  }

  Future<Membership> on(Device d, Int64 c) async => (await d.store.conversation(c))!.membership;

  Future<void> bothIdle() async {
    await phone.idle();
    await laptop.idle();
  }

  test('pins order the list on both devices, and unpinning ends it', () async {
    final a = lark.createDirect('ada', 'bob');
    final b = lark.createDirect('ada', 'carol');
    final c = lark.createDirect('ada', 'dave');
    lark.post(a, 'bob', '1');
    lark.post(b, 'carol', '2');
    lark.post(c, 'dave', '3');
    await start();
    await phone.engine.setPinned(a, true);
    await Future<void>.delayed(const Duration(milliseconds: 2));
    await phone.engine.setPinned(b, true);
    await bothIdle();
    for (final d in [phone, laptop]) {
      final list = await d.store.chatList();
      expect(list.map((x) => x.conversationId), [b, a, c]);
    }
    await laptop.engine.setPinned(b, false);
    await laptop.engine.hideConversation(c);
    await bothIdle();
    for (final d in [phone, laptop]) {
      expect((await d.store.chatList()).map((x) => x.conversationId), [a, b]);
      expect((await d.store.chatList(includeHidden: true)).length, 3);
    }
    // News shows a hidden conversation again.
    lark.post(c, 'dave', 'still there?', push: true);
    await bothIdle();
    expect((await laptop.store.chatList()).length, 3);
  });

  test('a hidden conversation is put back, also where it was not known', () async {
    final c = lark.createDirect('ada', 'bob');
    final d = lark.createDirect('ada', 'carol');
    lark.post(c, 'bob', 'hi');
    lark.post(d, 'carol', 'hey');
    await phone.start();
    await phone.engine.hideConversation(c);
    // lark's list leaves it out, so this device starts without it.
    await laptop.start();
    expect(await laptop.store.conversation(c), isNull);
    await phone.engine.unhideConversation(c);
    await bothIdle();
    for (final x in [phone, laptop]) {
      expect((await x.store.chatList()).map((e) => e.conversationId), [d, c]);
      expect(await x.seqs(c), [1]);
      expect((await on(x, c)).unreadCount, Int64.ONE);
    }
    // One that is not hidden stays as it is, over HTTP too.
    await phone.conn.close();
    await phone.engine.unhideConversation(c);
    expect((await phone.store.chatList()).length, 2);
    // Hidden and shown again while the device was away.
    await laptop.engine.hideConversation(c);
    lark.unhide('ada', UnhideConversationRequest(conversationId: c));
    await phone.conn.open();
    await phone.idle();
    expect((await on(phone, c)).hidden, isFalse);
  });

  test('marked unread until read or answered, on both devices', () async {
    final c = lark.createDirect('ada', 'bob');
    lark.post(c, 'bob', 'hi');
    await start();
    await phone.engine.markRead(c);
    await phone.engine.markUnread(c);
    await bothIdle();
    for (final d in [phone, laptop]) {
      expect((await on(d, c)).markedUnread, isTrue);
      expect((await on(d, c)).unreadCount, Int64.ZERO);
    }
    await laptop.engine.markRead(c);
    await bothIdle();
    expect((await on(phone, c)).markedUnread, isFalse);
    expect((await on(laptop, c)).markedUnread, isFalse);

    await phone.engine.markUnread(c);
    await phone.engine.sendText(c, 'answer');
    await phone.engine.flush();
    expect((await on(phone, c)).markedUnread, isFalse);
  });

  test('a lark without the newest methods still works', () async {
    lark.old = true;
    final c = lark.createDirect('ada', 'bob');
    await phone.start();
    await expectLater(
      phone.engine.markUnread(c),
      throwsA(
        isA<SailException>()
            .having((e) => e.code, 'code', unsupportedCode)
            .having((e) => e.kind, 'kind', ErrorKind.refused)
            .having((e) => e.isTransient, 'isTransient', isFalse),
      ),
    );
    expect((await on(phone, c)).markedUnread, isFalse);
    await phone.engine.hideConversation(c);
    await expectLater(
      phone.engine.unhideConversation(c),
      throwsA(isA<SailException>().having((e) => e.code, 'code', unsupportedCode)),
    );
    expect((await on(phone, c)).hidden, isTrue, reason: 'nothing changed');
    final g = await phone.engine.createGroup('crew', ['bob'], clientGroupId: 'g-1');
    expect(g.name, 'crew');
  });

  test('a group is made once per client ID, over pier and HTTP', () async {
    await phone.start();
    final g = await phone.engine.createGroup('crew', ['bob'], clientGroupId: 'g-1');
    expect((await phone.store.conversation(g.conversationId))!.name, 'crew');
    await phone.conn.close();
    final again = await phone.lark.createGroup('crew', ['bob'], clientGroupId: 'g-1');
    expect(again.conversationId, g.conversationId);
    // Without an ID each call makes a group, under IDs of sail's.
    await phone.lark.createGroup('one', []);
    await phone.lark.createGroup('one', []);
    expect(lark.clientGroups.length, 3);
    expect(lark.clientGroups.keys, everyElement(isNot(endsWith('/'))));
  });

  test('clearing history empties both devices and history stops there', () async {
    final c = lark.createDirect('ada', 'bob');
    await start();
    for (var i = 1; i <= 5; i++) {
      lark.post(c, 'bob', '$i', push: true);
    }
    await bothIdle();
    final cleared = laptop.engine.events.firstWhere((e) => e is HistoryCleared);
    await phone.engine.clearHistory(c, Int64(3));
    await bothIdle();
    expect((await cleared as HistoryCleared).throughSeq, Int64(3));
    for (final d in [phone, laptop]) {
      expect(await d.seqs(c), [4, 5]);
      expect((await on(d, c)).unreadCount, Int64(2));
      expect((await d.engine.history(c)).map((m) => m.seq.toInt()), [4, 5]);
    }
    final pulls = lark.pulls;
    expect(await phone.engine.history(c, beforeSeq: Int64(4)), isEmpty);
    expect(lark.pulls, pulls, reason: 'nothing readable is left to ask for');
    await phone.engine.clearHistory(c);
    expect(await phone.seqs(c), isEmpty);
    // A new device sees nothing cleared either.
    final fresh = Device(pier, 'ada');
    await fresh.start();
    expect(await fresh.seqs(c), isEmpty);
    await fresh.stop();
  });

  test('reactions add up on the message, and are no entries', () async {
    final c = lark.createDirect('ada', 'bob');
    lark.post(c, 'bob', 'hi');
    await start();
    await phone.engine.addReaction(c, Int64.ONE, '👍');
    lark.react('bob', c, Int64.ONE, '👍');
    lark.react('bob', c, Int64.ONE, '🎉');
    await bothIdle();
    for (final d in [phone, laptop]) {
      final m = (await d.store.message(c, Int64.ONE))!;
      expect(m.reactions.map((r) => (r.emoji, r.count, r.mine)), [
        ('👍', 2, true),
        ('🎉', 1, false),
      ]);
      final all = await d.store.messages(c);
      expect(all.where((m) => m.isShown).length, 1);
      expect(all.length, 4);
    }
    // Adding again changes nothing; an event that comes twice neither.
    await phone.engine.addReaction(c, Int64.ONE, '👍');
    await laptop.engine.removeReaction(c, Int64.ONE, '👍');
    await bothIdle();
    lark.react('bob', c, Int64.ONE, '🎉', remove: true);
    await bothIdle();
    for (final d in [phone, laptop]) {
      final m = (await d.store.message(c, Int64.ONE))!;
      expect(m.reactions.map((r) => (r.emoji, r.count, r.mine)), [('👍', 1, false)]);
    }
    expect((await phone.lark.reactions(c, Int64.ONE).toList()).map((r) => r.userId), ['bob']);
  });

  test('a device that was away gets the reactions of messages it has', () async {
    final c = lark.createDirect('ada', 'bob');
    lark.post(c, 'bob', 'hi');
    await phone.start();
    await phone.conn.close();
    for (final u in ['ada', 'bob']) {
      lark.react(u, c, Int64.ONE, '👍', push: false);
    }
    lark.react('ada', c, Int64.ONE, '👍', remove: true, push: false);
    await phone.conn.open();
    await phone.idle();
    final m = (await phone.store.message(c, Int64.ONE))!;
    expect(m.reactions.map((r) => (r.emoji, r.count, r.mine)), [('👍', 1, false)]);
    expect((await on(phone, c)).unreadCount, Int64.ONE, reason: 'reactions do not count');
  });

  test('a reaction does not show a hidden conversation again', () async {
    final c = lark.createDirect('ada', 'bob');
    lark.post(c, 'bob', 'hi');
    await start();
    await phone.engine.hideConversation(c);
    lark.react('bob', c, Int64.ONE, '👍');
    await bothIdle();
    expect((await on(phone, c)).hidden, isTrue);
    expect((await on(laptop, c)).hidden, isTrue);
  });

  test('silence of a member and of a group, and a new name', () async {
    final g = lark.createGroup('bob', 'crew', ['ada', 'carol']);
    await start();
    final bob = Device(pier, 'bob');
    await bob.start();
    final told = phone.engine.events.firstWhere((e) => e is MemberSilenced);
    final until = DateTime.now().toUtc().add(const Duration(hours: 1));
    await bob.lark.setMemberSilence(g, 'ada', until);
    expect((await told as MemberSilenced).until, until);
    await bothIdle();
    expect((await on(laptop, g)).silenceUntil.toDateTime(), until);
    await bob.lark.setMemberSilence(g, 'ada', null);
    await bothIdle();
    expect((await on(laptop, g)).hasSilenceUntil(), isFalse);

    await bob.engine.setGroupSilence(g, true);
    await bob.engine.updateGroup(g, name: 'deck');
    await Future<void>.delayed(const Duration(milliseconds: 30));
    for (final d in [bob, phone]) {
      final c = (await d.store.conversation(g))!;
      expect((c.silenceAll, c.name), (true, 'deck'), reason: 'from the pushed events alone');
      expect(await d.seqs(g), [1, 2]);
    }
    await bob.stop();
  });

  group('unread counts', () {
    test('include what came while the device was away', () async {
      final c = lark.createDirect('ada', 'bob');
      lark.post(c, 'bob', '1');
      await phone.start();
      expect((await on(phone, c)).unreadCount, Int64.ONE);
      await phone.conn.close();
      for (var i = 2; i <= 4; i++) {
        lark.post(c, 'bob', '$i');
      }
      lark.post(c, 'ada', 'from elsewhere');
      await phone.conn.open();
      await phone.idle();
      expect((await on(phone, c)).unreadCount, Int64(4));
      expect(await phone.seqs(c), [1, 2, 3, 4, 5]);
    });

    test('agree with lark after reading elsewhere between messages', () async {
      final c = lark.createDirect('ada', 'bob');
      lark.post(c, 'bob', '1');
      await phone.start();
      await phone.conn.close();
      lark.post(c, 'bob', '2');
      lark.post(c, 'bob', '3');
      lark.markRead('ada', MarkReadRequest(conversationId: c, seq: Int64(2)));
      lark.post(c, 'bob', '4');
      await phone.conn.open();
      await phone.idle();
      final m = await on(phone, c);
      expect((m.readSeq, m.unreadCount), (Int64(2), Int64(2)));
    });

    test('count a message once, however often it is pushed', () async {
      final c = lark.createDirect('ada', 'bob');
      await phone.start();
      final m = lark.post(c, 'bob', '1', push: true);
      await phone.idle();
      pier.push('ada', 0x00018001, MessagePush(message: m).writeToBuffer());
      await phone.idle();
      expect((await on(phone, c)).unreadCount, Int64.ONE);
    });

    test('of a conversation first heard of by a push', () async {
      await phone.start();
      final c = lark.createDirect('ada', 'bob');
      lark.post(c, 'bob', '1', push: true);
      await phone.idle();
      expect((await on(phone, c)).unreadCount, Int64.ONE);
    });

    test('are exact after a gap too long to fetch', () async {
      final c = lark.createDirect('ada', 'bob');
      lark.post(c, 'bob', '0');
      await phone.start();
      await phone.conn.close();
      for (var i = 0; i < 1005; i++) {
        lark.post(c, 'bob', '$i');
      }
      await phone.conn.open();
      await phone.idle();
      expect((await on(phone, c)).unreadCount, Int64(1006));
      expect((await phone.seqs(c)).last, 1006);
    });
  });

  test('kinds, changes and pushes of tomorrow do not break sync', () async {
    final c = lark.createDirect('ada', 'bob');
    await phone.start();
    final errors = <Object>[];
    await runZonedGuarded(() async {
      // As the wire has them: numbers that sail's enums lack.
      final kind = Message(targetSeq: Int64.ONE)..mergeFromBuffer([0x28, 99]);
      expect(kind.isUnknownKind, isTrue);
      lark.event(c, 'bob', kind);
      lark.change('ada', Change(conversationId: c)..mergeFromBuffer([0x10, 99]));
      pier
        ..push('ada', 0x000180ff, MessagePush().writeToBuffer())
        ..push('ada', 0x00018001, Uint8List.fromList([0x0a, 0x7f, 0x01]));
      lark.post(c, 'bob', 'after', push: true);
      await phone.idle();
    }, (e, _) => errors.add(e));
    expect(errors, isEmpty);
    final all = await phone.store.messages(c);
    expect(all.map((m) => m.isShown), [false, true]);
    expect(all.last.text, 'after');
    expect((await on(phone, c)).unreadCount, Int64.ONE);

    // A new kind of content, with a text for those that do not know it.
    final poll = Message(text: 'A poll: lunch?')..mergeFromBuffer([0x28, 98]);
    expect(poll.isShown, isTrue);
  });

  test('and over JSON, where they are names', () async {
    final client = LarkClient(
      baseUrl: Uri.parse('https://lark.test'),
      token: () async => AccessToken('t', DateTime.now().add(const Duration(hours: 1))),
      httpClient: MockClient(
        (r) async => http.Response(
          '{"messages":[{"seq":"1","kind":"MESSAGE_KIND_POLL","text":"lunch?","poll":{"x":1}},'
          '{"seq":"2","kind":"MESSAGE_KIND_TEXT","text":"hi"}],"maxSeq":"2"}',
          200,
        ),
      ),
    );
    final page = await client.pullMessages(Int64(7));
    expect(page.messages.map((m) => (m.isUnknownKind, m.text)), [(true, 'lunch?'), (false, 'hi')]);
  });

  test('search pages through hits, in one conversation or all', () async {
    final a = lark.createDirect('ada', 'bob');
    final b = lark.createDirect('ada', 'carol');
    lark.post(a, 'bob', 'the boat');
    lark.post(a, 'ada', 'a boat?');
    lark.post(b, 'carol', 'boat!');
    for (final open in [true, false]) {
      if (open) await phone.start();
      if (!open) await phone.conn.close();
      final all = await phone.lark.search('boat', pageSize: 2).toList();
      expect(all.map((h) => h.message.text), ['the boat', 'a boat?', 'boat!']);
      expect(all.first.highlights.single.start, 4);
      final one = await phone.lark
          .search(
            'boat',
            conversationId: a,
            senderId: 'bob',
            kinds: [MessageKind.MESSAGE_KIND_TEXT],
          )
          .toList();
      expect(one.map((h) => h.message.text), ['the boat']);
    }
  });

  test('messages of others are reported, over pier and HTTP', () async {
    final c = lark.createDirect('ada', 'bob');
    lark.post(c, 'bob', 'buy this');
    lark.post(c, 'ada', 'no');
    lark.post(c, 'bob', 'BUY');
    await phone.start();
    final messages = await phone.engine.history(c);
    expect([for (final m in messages) m.canReport('ada')], [true, false, true]);
    expect((messages.first.deepCopy()..recalled = true).canReport('ada'), isFalse);

    final r = await phone.lark.reportMessages(c, [Int64(1), Int64(3)], kind: 'spam', note: 'ads');
    expect((r.reportId, r.duplicate), (Int64.ONE, false));
    expect(lark.pierCommands.last, 0x00010028);
    await phone.conn.close();
    final again = await phone.lark.reportMessages(c, [Int64(3), Int64(1)], kind: 'other');
    expect((again.reportId, again.duplicate), (Int64.ONE, true));
    final (who, report) = lark.reports.single;
    expect((who, report.kind, report.note), ('ada', 'spam', 'ads'));

    Matcher fails(String code) => throwsA(isA<SailException>().having((e) => e.code, 'code', code));
    Future<void> own() => phone.lark.reportMessages(c, [Int64(2)], kind: 'spam');
    await expectLater(own(), fails('LARK_NOT_REPORTABLE'));
    lark.takesReports = false;
    await expectLater(own(), fails('LARK_REPORTS_UNAVAILABLE'));
    lark.old = true;
    await expectLater(own(), fails(unsupportedCode));
  });

  test('conversations left while the store stood still go on a new start', () async {
    final kept = lark.createDirect('ada', 'bob');
    final left = lark.createGroup('bob', 'crew', ['ada']);
    await phone.start();
    expect((await phone.store.conversations()).length, 2);
    await phone.conn.close();
    lark
      ..delete(left)
      ..expireCursorsBefore = 1 << 30;
    await phone.conn.open();
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect((await phone.store.conversations()).single.conversationId, kept);
  });
}
