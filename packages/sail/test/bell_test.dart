import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:sail/bell.dart' as bell;
import 'package:sail/sail.dart';
import 'package:test/test.dart';

import 'support/fake_lark.dart';
import 'support/fake_pier.dart';

/// What bell would do for one user, answering with its JSON.
class FakeBell {
  final items = <Map<String, Object?>>[]; // newest first
  Map<String, Object?> preferences = {};
  final requests = <http.Request>[];
  int? failNext;
  int _n = 0;

  int get unread => items.where((i) => i['readTime'] == null).length;

  void deliver(String title) => items.insert(0, {
    'id': 'n-${++_n}',
    'title': title,
    'category': 'orders',
    'data': {'order': '$_n'},
    'createTime': DateTime.utc(2026, 12, 24, 8, _n).toIso8601String(),
  });

  late final http.Client client = MockClient((r) async {
    requests.add(r);
    if (failNext case final s?) {
      failNext = null;
      return http.Response('{"code":"UNAVAILABLE"}', s);
    }
    final q = r.url.queryParameters;
    final Object res;
    switch ('${r.method} ${r.url.path}') {
      case 'GET /bell/v1/inbox':
        final all = [
          for (final i in items)
            if (q['unreadOnly'] != 'true' || i['readTime'] == null) i,
        ];
        final from = int.parse(q['pageToken'] ?? '0'), size = int.parse(q['pageSize'] ?? '20');
        res = {
          'items': all.skip(from).take(size).toList(),
          if (all.length > from + size) 'nextPageToken': '${from + size}',
          'unreadCount': '$unread',
        };
      case 'GET /bell/v1/inbox:unreadCount':
        res = {'unreadCount': '$unread'};
      case 'POST /bell/v1/inbox:markRead':
        final ids = (jsonDecode(r.body) as Map)['ids'] as List;
        for (final i in items.where((i) => ids.contains(i['id']))) {
          i['readTime'] = '2026-12-24T09:00:00Z';
        }
        res = {'unreadCount': '$unread'};
      case 'POST /bell/v1/inbox:markAllRead':
        final before = (jsonDecode(r.body) as Map)['before'] as String?;
        for (final i in items) {
          final at = DateTime.parse(i['createTime']! as String);
          if (before == null || !at.isAfter(DateTime.parse(before))) {
            i['readTime'] = '2026-12-24T09:00:00Z';
          }
        }
        res = {'unreadCount': '$unread'};
      case 'GET /bell/v1/preferences':
        res = preferences;
      case 'PUT /bell/v1/preferences':
        res = preferences = jsonDecode(r.body) as Map<String, Object?>;
      default:
        return http.Response('{"code":"NOT_FOUND"}', 404);
    }
    return http.Response(jsonEncode(res), 200);
  });
}

void main() {
  late FakeBell fake;
  BellClient client({PierConnection? connection, Duration poll = const Duration(minutes: 1)}) =>
      BellClient(
        baseUrl: Uri.parse('https://api.test/bell'),
        token: () async => AccessToken('at', DateTime.now()),
        connection: connection,
        pollInterval: poll,
        httpClient: fake.client,
      );

  setUp(() => fake = FakeBell());

  test('pages, unread count and read marks', () async {
    for (var i = 1; i <= 5; i++) {
      fake.deliver('order $i');
    }
    final c = client();
    final page = await c.listInbox(pageSize: 2);
    expect(page.items.map((i) => i.title), ['order 5', 'order 4']);
    expect((page.unreadCount, page.nextPageToken), (Int64(5), '2'));
    expect(page.items.first.data, {'order': '5'});
    expect(page.items.first.hasReadTime(), isFalse);
    expect(await c.markRead(['n-5', 'nobody\'s']), 4);
    expect((await c.inbox(pageSize: 2).toList()).length, 5);
    expect((await c.inbox(unreadOnly: true).toList()).map((i) => i.title), [
      'order 4',
      'order 3',
      'order 2',
      'order 1',
    ]);
    // Up to what the user has seen; a newer one stays unread.
    final seen = page.items[1].createTime.toDateTime();
    fake.deliver('order 6');
    expect(await c.markAllRead(before: seen), 1);
    expect(await c.getUnreadCount(), 1);
    expect(await c.markAllRead(), 0);
    await c.close();
  });

  test('what asks for something: until when, and what came of it', () async {
    fake
      ..deliver('plain')
      ..deliver('asks')
      ..deliver('settled');
    fake.items[1]['expireTime'] = '2026-12-24T10:00:00Z';
    fake.items[0].addAll({
      'expireTime': '2026-12-24T10:00:00Z',
      'closeTime': '2026-12-24T09:30:00Z',
      'outcome': 'approved',
    });
    final c = client();
    final [settled, asks, plain] = (await c.listInbox()).items;
    final before = DateTime.utc(2026, 12, 24, 9), due = DateTime.utc(2026, 12, 24, 10);
    expect(
      [
        for (final i in [plain, asks, settled]) i.todoState(before),
      ],
      [TodoState.open, TodoState.open, TodoState.closed],
    );
    expect((asks.todoState(due), plain.todoState(due)), (TodoState.expired, TodoState.open));
    expect((asks.isDone(before), asks.isDone(due), asks.isDone()), (false, true, true));
    expect(asks.expireTime.toDateTime(), due);
    expect((settled.outcome, settled.closeTime.toDateTime().minute), ('approved', 30));
    // Settled is what it stays, also after its time.
    expect(settled.todoState(due), TodoState.closed);
    await c.close();
  });

  test('a watch tells of an item that was settled', () async {
    fake.deliver('asks');
    final c = client();
    final seen = <TodoState>[];
    final sub = c.watchInbox().listen((r) => seen.add(r.items.single.todoState()));
    await Future<void>.delayed(const Duration(milliseconds: 20));
    fake.items.single.addAll({'closeTime': '2026-12-24T09:30:00Z', 'outcome': 'denied'});
    c.refetch();
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(seen, [TodoState.open, TodoState.closed]);
    await sub.cancel();
    await c.close();
  });

  test('preferences round-trip', () async {
    final c = client();
    final p = await c.getPreferences();
    expect(p.optOuts, isEmpty);
    p
      ..locale = 'zh-CN'
      ..timeZone = 'Asia/Shanghai'
      ..quietHours = QuietHours(start: '22:00', end: '07:00')
      ..optOuts.add(OptOut(category: 'offers', channel: Channel.CHANNEL_EMAIL));
    expect(await c.updatePreferences(p), p);
    expect(jsonDecode(fake.requests.last.body), {
      'locale': 'zh-CN',
      'timeZone': 'Asia/Shanghai',
      'quietHours': {'start': '22:00', 'end': '07:00'},
      'optOuts': [
        {'category': 'offers', 'channel': 'CHANNEL_EMAIL'},
      ],
    });
    expect((await c.getPreferences()).quietHours.end, '07:00');
    // The whole of bell's types is in a library of its own.
    expect(bell.Notification().deliveries, isEmpty);
    await c.close();
  });

  test('watches ask on connect, on refetch, after marking and by polling', () async {
    final pier = FakePier(FakeLark())..tokens['tok'] = 'ada';
    final conn = PierConnection(
      uri: Uri.parse('tcp://pier.test:1'),
      token: () async => AccessToken('tok', DateTime.now().add(const Duration(minutes: 15))),
      connector: pier.connector,
      backoff: const Backoff(initial: Duration(milliseconds: 10)),
    );
    await conn.open();
    final c = client(connection: conn);
    final counts = <int>[], inboxes = <int>[];
    final a = c.watchUnreadCount().listen(counts.add);
    final b = c.watchInbox(pageSize: 2).listen((r) => inboxes.add(r.items.length));
    Future<void> settle() => Future<void>.delayed(const Duration(milliseconds: 40));
    await settle();
    expect(
      [counts, inboxes],
      [
        [0],
        [0],
      ],
    );
    fake.deliver('one');
    await pier.dropAll();
    await settle();
    expect(
      [counts, inboxes],
      [
        [0, 1],
        [0, 1],
      ],
      reason: 'on reconnect',
    );
    fake.deliver('two');
    c.refetch();
    await settle();
    expect(counts, [0, 1, 2]);
    await c.markRead(['n-1']);
    await settle();
    expect(counts, [0, 1, 2, 1], reason: 'after marking read here');
    await a.cancel();
    await b.cancel();
    await c.close();
    await conn.close();

    // Even while pier is connected: bell pushes nothing.
    final polling = client(poll: const Duration(milliseconds: 20));
    final seen = <int>[];
    final done = polling.watchUnreadCount().forEach(seen.add);
    await settle();
    fake.deliver('three');
    await settle();
    expect(seen, [1, 2]);
    // Signing out ends it.
    await polling.stopWatching();
    await done;
    await polling.close();
  });

  test('a watch survives a failure that passes', () async {
    fake.failNext = 503;
    final c = client(poll: const Duration(milliseconds: 20));
    final errors = <Object>[];
    final first = await c
        .watchUnreadCount()
        .handleError(errors.add)
        .first
        .timeout(const Duration(seconds: 2));
    expect(first, 0);
    expect((errors.single as SailException).kind, ErrorKind.unavailable);
    await c.close();
  });
}
