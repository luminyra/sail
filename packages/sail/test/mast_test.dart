import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:sail/sail.dart';
import 'package:test/test.dart';

String jwt(String sub) =>
    'h.${base64Url.encode(utf8.encode(jsonEncode({'sub': sub}))).replaceAll('=', '')}.s';

/// mast's edge endpoints, answering with its JSON.
class FakeMast {
  Map<String, Object?> flags = {
    'new-editor': {'value': true, 'variant': 'on'},
    'limit': {'value': 5, 'variant': 'five'},
    'theme': {'value': 'dark', 'variant': 'b'},
  };
  final requests = <http.Request>[];
  final events = <String, Map<String, Object?>>{};
  http.Response? answer;
  int sent = 0, notModified = 0;

  String get etag => '"${flags.toString().hashCode}"';

  late final http.Client client = MockClient((r) async {
    requests.add(r);
    if (answer case final a?) return a;
    if (r.url.path == '/mast/v1/edge/apps/app-1/envs/prod/snapshot') {
      if (r.headers['If-None-Match'] == etag) {
        notModified++;
        return http.Response('', 304, headers: {'etag': etag});
      }
      return http.Response(
        jsonEncode({'release_version': 3, 'etag': etag, 'flags': flags}),
        200,
        headers: {'etag': etag},
      );
    }
    expect(r.url.path, '/mast/v1/edge/apps/app-1/events');
    final body = jsonDecode(r.body) as Map<String, Object?>;
    expect(DateTime.tryParse(body['sent_at']! as String), isNotNull);
    final batch = (body['events']! as List).cast<Map<String, Object?>>();
    expect(batch.length, lessThanOrEqualTo(500));
    var accepted = 0;
    for (final e in batch) {
      sent++;
      if (events[e['event_id']] == null) accepted++;
      events[e['event_id']! as String] = {...e, 'token': r.headers['Authorization']};
    }
    return http.Response(
      jsonEncode({
        'accepted': accepted,
        'deduplicated': batch.length - accepted,
        'rejected': 0,
        'errors': null,
      }),
      202,
    );
  });
}

void main() {
  late FakeMast fake;
  String? user;
  MastClient client({
    Duration flush = const Duration(minutes: 1),
    int size = 50,
    int maxQueue = 1000,
    Duration poll = const Duration(minutes: 5),
  }) => MastClient(
    baseUrl: Uri.parse('https://api.test/mast'),
    appId: 'app-1',
    token: () async => user == null ? null : AccessToken(jwt(user!), DateTime.now()),
    anonymousId: 'install-1',
    client: const ClientInfo(platform: 'ios', version: '2.5.0'),
    httpClient: fake.client,
    flushInterval: flush,
    flushSize: size,
    maxQueue: maxQueue,
    pollInterval: poll,
  );

  setUp(() {
    fake = FakeMast();
    user = null;
  });

  test('a snapshot, read again only when it changed', () async {
    final c = client();
    expect(c.flags.isOn('new-editor'), isFalse);
    final f = await c.getFlags();
    expect(f.releaseVersion, 3);
    expect(f.isOn('new-editor'), isTrue);
    expect(f.value('limit', 1), 5);
    expect(f.value('limit', 0.5), 5.0);
    expect(f.value('theme', 'light'), 'dark');
    expect(f.value('theme', 7), 7, reason: 'of another type');
    expect(f.isOn('killed', fallback: true), isTrue);
    expect((f.variant('theme'), f.variant('killed')), ('b', ''));
    expect(await c.getFlags(), same(f));
    expect(fake.notModified, 1);
    fake.flags = {
      'theme': {'value': 'light', 'variant': 'a'},
    };
    expect((await c.getFlags()).value('theme', ''), 'light');

    final anonymous = fake.requests.last.headers;
    expect(anonymous['X-Anonymous-Id'], 'install-1');
    expect((anonymous['X-Platform'], anonymous['X-Client-Version']), ('ios', '2.5.0'));
    expect(anonymous.containsKey('Authorization'), isFalse);
    expect(anonymous.containsKey('X-Client-Platform'), isFalse);
    user = 'ada';
    await c.getFlags();
    expect(fake.requests.last.headers['Authorization'], 'Bearer ${jwt('ada')}');
    await c.close();
  });

  test('a snapshot survives a restart without a network', () async {
    final c = client();
    final kept = jsonEncode((await c.getFlags()).toJson());
    final again = client()..flags = FlagSnapshot.fromJson(jsonDecode(kept) as Map<String, Object?>);
    expect(again.flags.isOn('new-editor'), isTrue);
    await again.getFlags();
    expect(fake.notModified, 1);
    await c.close();
    await again.close();
  });

  test('watchFlags tells each change once', () async {
    final c = client(poll: const Duration(milliseconds: 15));
    final seen = <String>[];
    final sub = c.watchFlags().listen((f) => seen.add(f.value('theme', '')));
    await Future<void>.delayed(const Duration(milliseconds: 60));
    fake.flags = {
      'theme': {'value': 'light', 'variant': 'a'},
    };
    await Future<void>.delayed(const Duration(milliseconds: 60));
    expect(seen, ['dark', 'light']);
    await sub.cancel();
    await c.close();
  });

  test('events go in batches, by size and by time, with IDs of their own', () async {
    final c = client(size: 3, flush: const Duration(milliseconds: 40));
    await c.track('opened');
    await c.track('bought', value: 9.5, properties: {'sku': 'x'});
    expect(fake.sent, 0);
    await c.track('closed');
    await Future<void>.delayed(const Duration(milliseconds: 10));
    expect((fake.requests.length, fake.sent), (1, 3));
    final bought = fake.events.values.firstWhere((e) => e['name'] == 'bought');
    expect(
      [bought['value'], bought['properties'], bought['env']],
      [
        9.5,
        {'sku': 'x'},
        'prod',
      ],
    );
    expect((bought['anonymous_id'], bought['subject_id']), ('install-1', null));
    await c.track('later');
    await Future<void>.delayed(const Duration(milliseconds: 60));
    expect((fake.requests.length, fake.sent), (2, 4));
    await c.close();
  });

  test('a failure that passes sends the same events again', () async {
    final c = client(flush: const Duration(milliseconds: 10));
    fake.answer = http.Response('{"error":"rate limited"}', 429, headers: {'retry-after': '1'});
    await c.track('a');
    await expectLater(
      c.flush(),
      throwsA(
        isA<SailException>()
            .having((e) => e.kind, 'kind', ErrorKind.rateLimited)
            .having((e) => e.message, 'message', 'rate limited'),
      ),
    );
    final first = jsonDecode(fake.requests.last.body) as Map<String, Object?>;
    final id = ((first['events']! as List).single as Map)['event_id'];
    fake.answer = null;
    await c.track('b');
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(c.queued, 2, reason: 'mast asked for a second');
    await Future<void>.delayed(const Duration(milliseconds: 1100));
    expect(c.queued, 0);
    expect(fake.events.keys, contains(id));
    // What mast will never take does not come again.
    fake.answer = http.Response('{"error":"unknown app"}', 404);
    await c.track('c');
    await expectLater(c.flush(), throwsA(isA<SailException>()));
    expect(c.queued, 0);
    fake.answer = null;
    await c.close();
  });

  test('the queue is bounded, and a flood goes in calls that mast takes', () async {
    final c = client(size: 100000, maxQueue: 1200);
    for (var i = 0; i < 1300; i++) {
      await c.track('e$i');
    }
    expect(c.queued, 1200);
    final r = await c.flush();
    expect((r.accepted, fake.requests.length), (1200, 3));
    expect(fake.events.values.any((e) => e['name'] == 'e99'), isFalse);
    // By size too: mast reads 1 MiB.
    fake.requests.clear();
    for (var i = 0; i < 4; i++) {
      await c.track('big', properties: {'text': 'ü' * 200000});
    }
    await c.flush();
    expect(fake.requests.length, 2);
    for (final r in fake.requests) {
      expect(r.bodyBytes.length, lessThan(1 << 20));
    }
    await c.close();
  });

  Map<String, Object?>? sent(String name) =>
      fake.events.values.where((e) => e['name'] == name).firstOrNull;
  (Object?, Object?) by(String name) => (sent(name)?['token'], sent(name)?['subject_id']);
  (Object?, Object?) ofUser(String user) => ('Bearer ${jwt(user)}', user);

  test('events wait for their user when another signs in', () async {
    final c = client(size: 3);
    await c.track('before');
    user = 'ada';
    await c.track('hers');
    user = 'bob';
    await c.track('his');
    expect((await c.flush()).accepted, 2);
    expect(by('before'), (null, null));
    expect(by('his'), ofUser('bob'));
    expect((sent('hers'), c.queued), (null, 1), reason: 'neither his nor nobody\'s');
    // With hers waiting, his go in batches as before.
    await c.track('his 2');
    await c.track('his 3');
    await Future<void>.delayed(const Duration(milliseconds: 10));
    expect((sent('his 2'), c.queued), (null, 3));
    // Nobody signed in sends nobody's alone.
    user = null;
    await c.reset();
    await c.track('after');
    expect((await c.flush()).accepted, 1);
    expect((by('after'), sent('his 2'), c.queued), ((null, null), null, 3));
    user = 'ada';
    c.refetch();
    await Future<void>.delayed(const Duration(milliseconds: 10));
    expect((by('hers'), sent('his 2'), c.queued), (ofUser('ada'), null, 2));
    user = 'bob';
    await c.close();
    expect((by('his 2'), by('his 3'), c.queued), (ofUser('bob'), ofUser('bob'), 0));
    await expectLater(
      client().send([const MastEvent('hers', subjectId: 'ada')]),
      throwsArgumentError,
    );
  });

  test('events that wait are looked at again without a request', () async {
    final c = client(poll: const Duration(milliseconds: 20));
    user = 'ada';
    await c.track('hers');
    user = 'bob';
    await c.flush();
    await Future<void>.delayed(const Duration(milliseconds: 70));
    expect((fake.requests.length, c.queued), (0, 1));
    user = 'ada';
    await Future<void>.delayed(const Duration(milliseconds: 40));
    expect((fake.requests.length, by('hers')), (1, ofUser('ada')));
    await c.close();
  });

  group('without a token for now', () {
    Object? failure;
    MastClient failing({String? Function()? user, Reauthenticate? reauthenticate}) => MastClient(
      baseUrl: Uri.parse('https://api.test/mast'),
      appId: 'app-1',
      token: () async {
        if (failure case final e?) throw e;
        return AccessToken(jwt('ada'), DateTime.now());
      },
      user: user,
      reauthenticate: reauthenticate,
      anonymousId: 'install-1',
      httpClient: fake.client,
      flushInterval: const Duration(milliseconds: 10),
    );
    setUp(() => failure = null);

    for (final (name, e) in <(String, Object)>[
      ('a network', const SailException('UNAVAILABLE', '', 503)),
      ('a session', const SailException('UNAUTHENTICATED', 'Not signed in.')),
      ('a request that ward takes', const SailException('INVALID_ARGUMENT', '', 400)),
      ('sail\'s own errors', http.ClientException('connection closed')),
    ]) {
      for (final known in [true, false]) {
        test('without $name everything waits, ${known ? 'named' : 'unnamed'}', () async {
          final c = failing(user: known ? () => 'ada' : null);
          failure = e;
          await c.track('hers');
          await expectLater(c.flush(), throwsA(same(e)));
          expect((fake.requests.length, c.queued), (0, 1));
          failure = null;
          await Future<void>.delayed(const Duration(milliseconds: 60));
          expect((by('hers'), c.queued), (ofUser('ada'), 0), reason: 'it tries again by itself');
          expect(sent('hers')!['anonymous_id'], 'install-1');
          await c.close();
        });
      }
    }

    test('a 401 whose new token cannot be had keeps the events', () async {
      final c = failing(
        reauthenticate: () async => throw const SailException('INVALID_ARGUMENT', '', 400),
      );
      fake.answer = http.Response('{"error":"invalid access token"}', 401);
      await c.track('hers');
      await expectLater(c.flush(), throwsA(isA<SailException>()));
      expect((fake.requests.length, c.queued), (1, 1));
      fake.answer = null;
      await c.flush();
      expect((by('hers'), c.queued), (ofUser('ada'), 0));
      await c.close();
    });
  });

  test('events do not go with the token of another who signs in meanwhile', () async {
    var asked = 0;
    final c = MastClient(
      baseUrl: Uri.parse('https://api.test/mast'),
      appId: 'app-1',
      user: () => 'ada',
      token: () async => AccessToken(jwt(++asked == 1 ? 'ada' : 'bob'), DateTime.now()),
      httpClient: fake.client,
      flushInterval: const Duration(minutes: 1),
    );
    await c.track('hers');
    await expectLater(c.flush(), throwsA(isA<SailException>()));
    expect((fake.requests.length, c.queued), (0, 1));
    await c.close();
  });

  test('an exposure counts once per user and variant', () async {
    final c = client();
    await c.exposure('theme');
    expect(c.queued, 0, reason: 'nothing served yet');
    await c.getFlags();
    await c.exposure('theme');
    await c.exposure('theme');
    await c.exposure('killed');
    expect(c.queued, 1);
    await c.flush();
    final e = fake.events.values.single;
    expect(
      [e['name'], e['properties']],
      [
        r'$mast.exposure',
        {'flag': 'theme', 'variant': 'b'},
      ],
    );
    user = 'ada';
    await c.exposure('theme');
    expect(c.queued, 1);
    await c.close();
  });
}
