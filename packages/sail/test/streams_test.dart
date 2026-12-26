import 'dart:async';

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

  Future<StreamWriter> writer(Device d, Int64 conv, {String? id}) => StreamWriter.start(
    d.lark,
    conv,
    clientMsgId: id,
    retryDelay: const Duration(milliseconds: 5),
  );

  test('a stream grows on the other devices and its message replaces it', () async {
    final c = lark.createDirect('ada', 'bob');
    final ada = Device(pier, 'ada');
    final bob = Device(pier, 'bob');
    await ada.start();
    await bob.start();
    final seen = <String>[];
    final sub = ada.engine.watchStreams(c).listen((l) => seen.add(l.map((s) => s.text).join('|')));

    final w = await writer(bob, c);
    await w.append('Hel');
    await w.append('lo, ');
    await w.append('ada');
    await ada.idle();
    final live = ada.engine.streams(c).single;
    expect(live.text, 'Hello, ada');
    expect(live.senderId, 'bob');
    expect(live.nextIndex, 3);
    expect(await ada.seqs(c), isEmpty, reason: 'a stream takes no seq');
    expect((await ada.store.conversation(c))!.membership.unreadCount, Int64.ZERO);

    final m = await w.finish();
    expect(m.streamId, w.streamId);
    await ada.idle();
    expect(ada.engine.streams(c), isEmpty);
    final stored = (await ada.store.messages(c)).single;
    expect(stored.text, 'Hello, ada');
    expect(stored.streamId, w.streamId);
    expect((await ada.store.conversation(c))!.membership.unreadCount, Int64.ONE);
    expect(seen, ['', '', 'Hel', 'Hello, ', 'Hello, ada', '']);

    // A late delta of the finished stream does not bring it back.
    lark.deliver!(
      'ada',
      0x00018006,
      StreamDelta(
        conversationId: c,
        streamId: w.streamId,
        senderId: 'bob',
        index: 3,
        text: '!',
      ).writeToBuffer(),
    );
    await ada.idle();
    expect(ada.engine.streams(c), isEmpty);
    // Finishing again returns the message.
    expect((await w.finish()).seq, m.seq);
    await sub.cancel();
    await ada.stop();
    await bob.stop();
  });

  test('a missed delta reads the stream again', () async {
    final c = lark.createDirect('ada', 'bob');
    final ada = Device(pier, 'ada');
    final bob = Device(pier, 'bob');
    await ada.start();
    await bob.start();
    final w = await writer(bob, c);
    await w.append('a');
    lark.dropDeltas = 1;
    await w.append('b');
    await w.append('c');
    await ada.idle();
    expect(ada.engine.streams(c).single.text, 'abc');
    expect(ada.engine.streams(c).single.nextIndex, 3);
    await ada.stop();
    await bob.stop();
  });

  test('a replace delta replaces the text', () async {
    final c = lark.createDirect('ada', 'bob');
    final ada = Device(pier, 'ada');
    await ada.start();
    void delta(int index, String text, {bool replace = false}) => lark.deliver!(
      'ada',
      0x00018006,
      StreamDelta(
        conversationId: c,
        streamId: Int64(77),
        senderId: 'bob',
        index: index,
        text: text,
        replace: replace,
      ).writeToBuffer(),
    );
    delta(0, 'one ');
    delta(1, 'darn');
    delta(1, 'one ****', replace: true);
    delta(2, '!');
    delta(2, '!'); // A repeat.
    await ada.idle();
    expect(ada.engine.streams(c).single.text, 'one ****!');
    await ada.stop();
  });

  test('aborted and expired streams are dropped', () async {
    final c = lark.createDirect('ada', 'bob');
    final ada = Device(pier, 'ada');
    final bob = Device(pier, 'bob');
    await ada.start();
    await bob.start();
    final w1 = await writer(bob, c);
    await w1.append('x');
    final w2 = await writer(bob, c);
    await w2.append('y');
    await ada.idle();
    expect(ada.engine.streams(c).map((s) => s.text), ['x', 'y']);
    await w1.abort();
    lark.expire(w2.streamId);
    await ada.idle();
    expect(ada.engine.streams(c), isEmpty);
    await expectLater(
      w2.append('z'),
      throwsA(isA<SailException>().having((e) => e.code, 'code', StreamErrors.ended)),
    );
    await ada.stop();
    await bob.stop();
  });

  test('ListStreams on open and on reconnect', () async {
    final c = lark.createDirect('ada', 'bob');
    final bob = Device(pier, 'bob');
    await bob.start();
    final w = await writer(bob, c);
    await w.append('started ');
    await w.append('before ada');
    final ada = Device(pier, 'ada');
    await ada.start();
    expect(ada.engine.streams(c), isEmpty);
    final listed = await ada.engine.openConversation(c);
    expect(listed.single.text, 'started before ada');
    expect(lark.listedStreams, contains(c));

    // ada drops; bob writes more and starts another, aborts nothing.
    pier.offline = true;
    await pier.dropAll();
    await w.append('; more').catchError((Object _) {});
    pier.offline = false;
    await bob.conn.states.firstWhere((s) => s is Connected);
    await ada.conn.states.firstWhere((s) => s is Connected);
    await ada.idle();
    lark.listedStreams.clear();
    await ada.engine.resume();
    expect(lark.listedStreams, [c]);
    expect(ada.engine.streams(c).single.text, 'started before ada; more');

    // It ended while ada was away: the next read forgets it.
    pier.offline = true;
    await pier.dropAll();
    await w.finish().catchError((Object _) => Message());
    pier.offline = false;
    await ada.conn.states.firstWhere((s) => s is Connected);
    await ada.idle();
    await ada.engine.resume();
    expect(ada.engine.streams(c), isEmpty);
    expect((await ada.store.messages(c)).last.streamId, w.streamId);
    await ada.stop();
    await bob.stop();
  });

  test('large groups get no deltas: readStream reads the text', () async {
    final g = lark.createGroup('bob', 'big', ['ada', 'cy']);
    lark.fullPushLimit = 2;
    final ada = Device(pier, 'ada');
    final bob = Device(pier, 'bob');
    await ada.start();
    await bob.start();
    lark.post(g, 'bob', 'hi', push: true);
    await ada.idle();
    final w = await writer(bob, g);
    await w.append('quiet ');
    await w.append('text');
    await ada.idle();
    final placeholder = ada.engine.streams(g).single;
    expect(placeholder.text, isEmpty, reason: 'only the notice came');
    expect((await ada.engine.readStream(g, w.streamId))!.text, 'quiet text');
    await w.finish();
    await ada.idle();
    expect(ada.engine.streams(g), isEmpty);
    expect((await ada.store.messages(g)).last.text, 'quiet text');
    await ada.stop();
    await bob.stop();
  });

  test('the writer retries a lost append once, and resumes a stream', () async {
    final c = lark.createDirect('ada', 'bob');
    final bob = Device(pier, 'bob');
    await bob.start();
    final w = await writer(bob, c, id: 'answer-1');
    expect(w.duplicate, isFalse);
    lark.loseAppendAnswers = 1;
    await w.append('one ');
    await w.append('two');
    expect(w.nextIndex, 2);
    expect(lark.streams[w.streamId]!.text, 'one two');

    // Retries run out: the next call finds the piece landed.
    lark.loseAppendAnswers = 10;
    await expectLater(w.append(' three'), throwsA(isA<SailException>()));
    lark.loseAppendAnswers = 0;
    await w.append(' four');
    expect(lark.streams[w.streamId]!.text, 'one two three four');

    // A writer of the same client message ID carries on.
    final again = await writer(bob, c, id: 'answer-1');
    expect(again.duplicate, isTrue);
    expect(again.nextIndex, 4);
    await again.append('!');
    // The first writer is behind: its finish reads the stream again.
    final m = await w.finish();
    expect(m.text, 'one two three four!');
    await bob.stop();
  });

  test('the writer continues from next_index when out of order', () async {
    final c = lark.createDirect('ada', 'bob');
    final bob = Device(pier, 'bob');
    await bob.start();
    final w = await writer(bob, c, id: 'x');
    final other = await writer(bob, c, id: 'x');
    await other.append('a');
    await other.append('b');
    // w is behind: lark keeps the pieces it has, and w appends after them.
    await w.append('c');
    expect(lark.streams[w.streamId]!.text, 'abc');
    expect(w.nextIndex, 3);
    // w is ahead of lark: LARK_STREAM_OUT_OF_ORDER, then from next_index.
    lark.streams[w.streamId]!
      ..text = 'ab'
      ..nextIndex = 2;
    await w.append('d');
    expect(lark.streams[w.streamId]!.text, 'abd');
    expect(w.nextIndex, 3);
    await bob.stop();
  });

  test('stream commands go over HTTP without a socket', () async {
    final c = lark.createDirect('ada', 'bob');
    pier.tokens['t'] = 'bob';
    final client = LarkClient(
      baseUrl: Uri.parse('https://lark.test'),
      token: () async => AccessToken('t', DateTime.now().add(const Duration(hours: 1))),
      httpClient: lark.httpClient(pier.tokens),
    );
    final w = await StreamWriter.start(client, c, clientMsgId: 'h');
    await w.append('over ');
    await w.append('http');
    expect((await client.listStreams(c)).single.text, 'over http');
    lark.mostPerPage = 1; // as when their texts do not fit together
    await StreamWriter.start(client, c, clientMsgId: 'i');
    await StreamWriter.start(client, c, clientMsgId: 'j');
    expect(await client.listStreams(c), hasLength(3));
    expect((await client.getStream(c, w.streamId)).nextIndex, 2);
    final m = await w.finish();
    expect(m.text, 'over http');
    expect(m.streamId, w.streamId);
    await expectLater(
      client.appendStream(c, w.streamId, 2, 'late'),
      throwsA(isA<SailException>().having((e) => e.code, 'code', StreamErrors.ended)),
    );
  });
}
