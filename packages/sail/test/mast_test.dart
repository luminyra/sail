import 'dart:async';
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

  late final http.Client client = MockClient(handle);

  Future<http.Response> handle(http.Request r) async {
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
  }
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

    test('a timer that is a little early does not put them off for long', () async {
      failure = const SailException('UNAVAILABLE', '', 503);
      late List<MastClient> many;
      // As on Linux, though by more. How early one is decides whether the
      // time is up between two looks at the clock, so there are many.
      await runZoned(
        () async {
          many = [for (var i = 0; i < 300; i++) failing(user: () => 'ada')];
          for (final c in many) {
            await c.track('hers');
            await expectLater(c.flush(), throwsA(anything));
          }
        },
        zoneSpecification: ZoneSpecification(
          createTimer: (_, parent, zone, d, f) => parent.createTimer(zone, d * 0.9, f),
        ),
      );
      failure = null;
      await Future<void>.delayed(const Duration(milliseconds: 400));
      expect(many.where((c) => c.queued > 0), isEmpty);
      for (final c in many) {
        await c.close();
      }
    });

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

  Future<void> wait(int milliseconds) => Future<void>.delayed(Duration(milliseconds: milliseconds));

  test('what waits for another user does not hold up this one\'s', () async {
    final c = client(flush: const Duration(milliseconds: 30));
    user = 'ada';
    await c.track('hers');
    user = 'bob';
    await c.flush(); // From here on it looks for ada every five minutes.
    await c.track('his');
    expect(sent('his'), isNull);
    await wait(80);
    expect((by('his'), sent('hers'), c.queued), (ofUser('bob'), null, 1));
    user = null;
    await c.track('nobody\'s');
    await wait(80);
    expect((by('nobody\'s'), c.queued), ((null, null), 1));
    await c.close();
  });

  test('what cannot be encoded is refused at once and holds up nothing', () async {
    final c = client();
    final list = <Object?>[1];
    await c.track('before', properties: {'list': list});
    list.add(DateTime.now()); // Too late to matter.
    final cyclic = <String, Object?>{};
    cyclic['self'] = cyclic;
    for (final properties in <Map<String, Object?>>[
      {'at': DateTime.now()},
      {
        'deep': [
          {'at': double.nan},
        ],
      },
      cyclic,
    ]) {
      await expectLater(c.track('bad', properties: properties), throwsArgumentError);
    }
    await expectLater(c.track('bad', value: double.infinity), throwsArgumentError);
    expect(c.queued, 1);
    await c.track('after');
    await c.flush();
    expect(sent('before')?['properties'], {
      'list': [1],
    });
    expect((sent('bad'), sent('after') != null, c.queued), (null, true, 0));
    await c.close();
  });

  test('close closes the HTTP client whatever fails', () async {
    for (final failure in <Object>[
      StateError('no session'),
      const SailException('UNAVAILABLE', '', 503),
    ]) {
      final http = _Closing(fake.client);
      final c = MastClient(
        baseUrl: Uri.parse('https://api.test/mast'),
        appId: 'app-1',
        user: () => 'ada',
        token: () async => throw failure,
        httpClient: http,
      );
      await c.track('hers');
      await c.close();
      expect(http.closed, isTrue, reason: '$failure');
    }
  });

  test('nothing is sent or waits after close', () async {
    final http = _Closing(fake.client);
    final c = MastClient(
      baseUrl: Uri.parse('https://api.test/mast'),
      appId: 'app-1',
      anonymousId: 'install-1',
      flushInterval: const Duration(milliseconds: 10),
      flushSize: 2,
      httpClient: http,
    );
    await c.track('before');
    final during = c.track('during');
    await c.close();
    await during;
    final sent = fake.sent;
    expect(sent, greaterThanOrEqualTo(1));
    for (var i = 0; i < 3; i++) {
      await c.track('after $i');
    }
    c.refetch();
    expect((await c.flush()).accepted, 0);
    await wait(50);
    expect((fake.sent, http.late), (sent, 0));
    await c.close();
  });

  test('what could not go before close does not go after it', () async {
    final http = _Closing(fake.client);
    var down = true;
    final c = MastClient(
      baseUrl: Uri.parse('https://api.test/mast'),
      appId: 'app-1',
      user: () => 'ada',
      token: () async =>
          down ? throw StateError('no session') : AccessToken(jwt('ada'), DateTime.now()),
      httpClient: http,
    );
    await c.track('hers');
    await c.close();
    expect(c.queued, 1);
    down = false;
    var timers = 0;
    await runZoned(
      () async {
        expect((await c.flush()).accepted, 0);
        c.refetch();
        await c.track('more');
        await c.flush();
      },
      zoneSpecification: ZoneSpecification(
        createTimer: (self, parent, zone, duration, f) {
          timers++;
          return parent.createTimer(zone, duration, f);
        },
      ),
    );
    expect((fake.sent, http.late, timers), (0, 0, 0));
    expect(c.queued, 1, reason: 'what comes after close is not kept');
  });

  group('a user\'s failure is not nobody\'s:', () {
    late int refused, down;
    late Set<String> bad;
    // Answers to users, or to nobody, wait for it.
    Completer<void>? hold;
    var holdNobody = false;
    MastClient lanes({
      Duration flush = const Duration(milliseconds: 20),
      int size = 50,
      bool known = true,
    }) => MastClient(
      baseUrl: Uri.parse('https://api.test/mast'),
      appId: 'app-1',
      user: known ? () => user : null,
      token: () async => user == null ? null : AccessToken(jwt(user!), DateTime.now()),
      reauthenticate: () async => null,
      anonymousId: 'install-1',
      flushInterval: flush,
      flushSize: size,
      httpClient: MockClient((r) async {
        final token = r.headers['Authorization'];
        if ((token == null) == holdNobody) await hold?.future;
        if (token == null && down > 0) {
          down--;
          return http.Response('{"error":"down"}', 503);
        }
        if (token != null && bad.any((u) => token == 'Bearer ${jwt(u)}')) {
          refused++;
          return http.Response('{"error":"invalid access token"}', 401);
        }
        return fake.handle(r);
      }),
    );
    setUp(() {
      refused = down = 0;
      bad = {'ada'};
      hold = null;
      holdNobody = false;
    });

    for (final known in [true, false]) {
      test('a token that never holds, ${known ? 'known' : 'unknown'}', () async {
        final c = lanes(known: known);
        await c.track('before');
        user = 'ada';
        await c.track('hers');
        await expectLater(
          c.flush(),
          throwsA(isA<SailException>().having((e) => e.kind, 'kind', ErrorKind.unauthenticated)),
        );
        expect((by('before'), sent('hers'), c.queued), ((null, null), null, 1));
        expect(refused, 2, reason: 'with the token and with a new one');
        // While hers are left alone for longer and longer, nobody's go.
        user = null;
        for (var i = 0; i < 3; i++) {
          await c.track('after $i');
          await wait(50);
          expect(by('after $i'), (null, null));
        }
        expect(c.queued, 1);
        bad = {};
        user = 'ada';
        await c.flush();
        expect((by('hers'), c.queued), (ofUser('ada'), 0));
        await c.close();
      });
    }

    test('it is not asked more often for the others that go', () async {
      final c = lanes(size: 1);
      user = 'ada';
      await c.track('hers');
      await wait(10);
      expect(refused, 2);
      user = null;
      for (var i = 0; i < 5; i++) {
        await c.track('nobody\'s $i');
      }
      user = 'ada';
      await wait(15);
      expect((refused, c.queued), (2, 1), reason: 'the next try is after 40 ms');
      await wait(60);
      expect(refused, 4);
      await c.close();
    });

    test('nor the other way round', () async {
      final c = lanes(flush: const Duration(minutes: 1));
      bad = {};
      down = 1;
      await c.track('before');
      user = 'ada';
      await c.track('hers');
      await expectLater(c.flush(), throwsA(isA<SailException>()));
      expect((by('hers'), sent('before'), c.queued), (ofUser('ada'), null, 1));
      await c.flush();
      expect((by('before'), c.queued), ((null, null), 0));
      await c.close();
    });

    test('the next user does not wait for it', () async {
      final c = lanes();
      user = 'ada';
      await c.track('hers');
      for (var i = 0; i < 4; i++) {
        await expectLater(c.flush(), throwsA(isA<SailException>()));
      }
      await c.reset();
      user = 'bob';
      await c.track('his');
      await wait(60);
      expect((by('his'), c.queued), (ofUser('bob'), 1));
      await c.close();
    });

    for (final known in [true, false]) {
      test('nor when nobody signs out, ${known ? 'known' : 'unknown'}', () async {
        final c = lanes(known: known);
        user = 'ada';
        await c.track('hers');
        for (var i = 0; i < 4; i++) {
          await expectLater(c.flush(), throwsA(isA<SailException>()));
        }
        user = 'bob';
        await c.track('his');
        await wait(60);
        expect((by('his'), c.queued), (ofUser('bob'), 1));
        await c.close();
      });
    }

    test('who comes back does not wait for the one before, though nothing new came', () async {
      final c = lanes();
      user = 'bob';
      await c.track('his');
      user = 'ada';
      await c.track('hers');
      for (var i = 0; i < 4; i++) {
        await expectLater(c.flush(), throwsA(isA<SailException>()));
      }
      user = null;
      await c.track('nobody\'s'); // Goes in 20 ms, hers in 320.
      user = 'bob';
      await wait(120);
      expect((by('his'), c.queued), (ofUser('bob'), 1));
      await c.close();
    });

    test('nor is their first failure counted with those of the one before', () async {
      final c = lanes(known: false);
      user = 'bob';
      await c.track('his');
      user = 'ada';
      await c.track('hers');
      for (var i = 0; i < 4; i++) {
        await expectLater(c.flush(), throwsA(isA<SailException>()));
      }
      user = 'bob'; // Whom only the token tells.
      bad = {'ada', 'bob'};
      await expectLater(c.flush(), throwsA(isA<SailException>()));
      bad = {};
      await wait(200); // It is tried again after 40 ms, a fifth time after 640.
      expect((by('his'), c.queued), (ofUser('bob'), 1));
      await c.close();
    });

    test('nor are failures from before one that went', () async {
      final c = lanes();
      down = 4;
      await c.track('first');
      for (var i = 0; i < 4; i++) {
        await expectLater(c.flush(), throwsA(isA<SailException>()));
      }
      await c.flush();
      down = 1;
      await c.track('second');
      await expectLater(c.flush(), throwsA(isA<SailException>()));
      await wait(200); // As above.
      expect((by('second'), c.queued), ((null, null), 0));
      await c.close();
    });

    test('a failure from before signing out is not held against the same user', () async {
      final c = lanes(flush: const Duration(milliseconds: 200));
      hold = Completer();
      user = 'ada';
      await c.track('hers');
      final failing = expectLater(c.flush(), throwsA(isA<SailException>()));
      await wait(10);
      await c.reset();
      hold!.complete();
      await failing;
      bad = {}; // Signed in again, with a token that holds.
      await wait(100);
      expect((by('hers'), c.queued), (ofUser('ada'), 0));
      await c.close();
    });

    test('a failure is not the next user\'s when it ends after they signed in', () async {
      final c = lanes(flush: const Duration(milliseconds: 200));
      hold = Completer();
      user = 'ada';
      await c.track('hers');
      final failing = expectLater(c.flush(), throwsA(isA<SailException>()));
      await wait(10);
      user = 'bob';
      await c.track('his');
      hold!.complete();
      await failing;
      await wait(100);
      expect((by('his'), c.queued), (ofUser('bob'), 1));
      await c.close();
    });

    test('a flush that joins another tries again what failed in it', () async {
      final c = lanes(flush: const Duration(minutes: 1));
      await c.track('before');
      user = 'ada';
      await c.track('hers');
      hold = Completer();
      holdNobody = true;
      final first = c.flush();
      await wait(10);
      expect(refused, 2, reason: 'hers failed, and nobody\'s is on its way');
      bad = {};
      final joined = c.flush();
      hold!.complete();
      expect((await joined).accepted, 2);
      await first;
      expect((by('before'), by('hers'), c.queued), ((null, null), ofUser('ada'), 0));
      await c.close();
    });

    test('what comes during a flush goes with it', () async {
      final c = lanes(flush: const Duration(minutes: 1));
      bad = {};
      await c.track('before');
      final first = c.flush();
      user = 'ada';
      await c.track('hers');
      await c.flush();
      await first;
      expect((by('before'), by('hers'), c.queued), ((null, null), ofUser('ada'), 0));
      await c.close();
    });
  });
}

/// Tells whether it was closed.
class _Closing extends http.BaseClient {
  _Closing(this._inner);

  final http.Client _inner;
  bool closed = false;

  /// How many requests came after that.
  int late = 0;

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) {
    if (closed) late++;
    return _inner.send(request);
  }

  @override
  void close() => closed = true;
}
