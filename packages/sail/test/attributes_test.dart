import 'package:sail/sail.dart' hide Device;
import 'package:test/test.dart';

import 'support/device.dart';
import 'support/fake_lark.dart';
import 'support/fake_pier.dart';

void main() {
  late FakeLark lark;
  late FakePier pier;

  setUp(() {
    lark = FakeLark();
    pier = FakePier(lark);
  });

  test('a new device reads the attributes of its conversations', () async {
    final g = lark.createGroup('bob', 'help', ['ada']);
    lark.setAttributes(g, {'agent': 'helper'});
    final ada = Device(pier, 'ada');
    await ada.start();
    expect((await ada.store.conversation(g))!.attributes, {'agent': 'helper'});
    await ada.stop();
  });

  test('a pushed ATTRIBUTES_CHANGED replaces the attributes, unread and hidden alone', () async {
    final g = lark.createGroup('bob', 'help', ['ada']);
    final ada = Device(pier, 'ada');
    await ada.start();
    await ada.store.putConversation((await ada.store.conversation(g))!..membership.hidden = true);
    lark.setAttributes(g, {'agent': 'helper', 'topic': 'billing'});
    await ada.idle();
    var c = (await ada.store.conversation(g))!;
    expect(c.attributes, {'agent': 'helper', 'topic': 'billing'});
    expect(c.membership.unreadCount, Int64.ZERO);
    expect(c.membership.hidden, isTrue, reason: 'metadata is no news');
    final m = (await ada.store.messages(g)).single;
    expect(m.isAttributesChange, isTrue);
    expect(m.isShown, isFalse);

    lark.setAttributes(g, {});
    await ada.idle();
    c = (await ada.store.conversation(g))!;
    expect(c.attributes, isEmpty);
    expect(c.membership.hidden, isTrue);

    lark.post(g, 'bob', 'hello', push: true);
    await ada.idle();
    c = (await ada.store.conversation(g))!;
    expect(c.membership.unreadCount, Int64.ONE);
    expect(c.membership.hidden, isFalse);
    await ada.stop();
  });

  test('pulled attribute changes apply in order, and a repeat does not undo a newer one', () async {
    final g = lark.createGroup('bob', 'help', ['ada']);
    final ada = Device(pier, 'ada');
    await ada.start();
    lark.post(g, 'bob', 'one', push: true);
    await ada.idle();
    pier.offline = true;
    await pier.dropAll();
    final first = lark.setAttributes(g, {'agent': 'a'});
    lark.setAttributes(g, {'agent': 'b'});
    pier.offline = false;
    await ada.conn.states.firstWhere((s) => s is Connected);
    await ada.idle();
    expect((await ada.store.conversation(g))!.attributes, {'agent': 'b'});
    // The older change pushed again changes nothing.
    pier.lark.deliver!('ada', 0x00018001, MessagePush(message: first).writeToBuffer());
    await ada.idle();
    expect((await ada.store.conversation(g))!.attributes, {'agent': 'b'});
    await ada.stop();
  });

  test('ListConversations filters by attribute, and the stores do too', () async {
    final a = lark.createGroup('bob', 'a', ['ada']);
    final b = lark.createGroup('bob', 'b', ['ada']);
    lark.setAttributes(a, {'agent': 'helper'});
    lark.setAttributes(b, {'agent': 'other'});
    final ada = Device(pier, 'ada');
    await ada.start();
    final page = await ada.lark.listConversations(attributeKey: 'agent', attributeValue: 'helper');
    expect(page.conversations.map((c) => c.conversationId), [a]);
    final all = await ada.lark
        .conversations(attributeKey: 'agent', attributeValue: 'other')
        .toList();
    expect(all.map((c) => c.conversationId), [b]);
    expect(() => ada.lark.listConversations(attributeKey: 'agent'), throwsArgumentError);
    final local = await ada.store.conversationsWithAttribute('agent', 'helper');
    expect(local.map((c) => c.conversationId), [a]);
    await ada.stop();
  });

  test('machine IDs by prefix', () {
    expect(const MachineIds().isMachine('machine_0193'), isTrue);
    expect(const MachineIds().isMachine('agent:helper'), isFalse);
    const both = MachineIds(['machine_', 'agent:']);
    expect(both.isMachine('agent:helper'), isTrue);
    expect(both.isMachine('ada'), isFalse);
    final sail = Sail(
      SailConfig(
        ward: Uri.parse('https://ward.test'),
        appId: 'app',
        pier: Uri.parse('tcp://pier.test:1'),
        lark: Uri.parse('https://lark.test'),
        machinePrefixes: const ['bot-'],
      ),
    );
    expect(sail.isMachine('bot-1'), isTrue);
    expect(sail.isMachine('machine_1'), isFalse);
  });
}
