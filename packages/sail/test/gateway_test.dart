import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:sail/sail.dart';
import 'package:sail/src/service_http.dart';
import 'package:test/test.dart';

import 'support/fake_lark.dart';
import 'support/fake_pier.dart';

String jwt(String sub) =>
    'h.${base64Url.encode(utf8.encode(jsonEncode({'sub': sub}))).replaceAll('=', '')}.s';

AccessToken token([String sub = 'ada']) =>
    AccessToken(jwt(sub), DateTime.now().add(const Duration(minutes: 15)));

/// The answer of quay to an app that is too old, word for word.
http.Response outdated({String reason = 'CLIENT_OUTDATED', Map<String, String>? metadata}) =>
    http.Response(
      jsonEncode({
        'type': 'https://quay.luminyra.dev/problems/client-outdated',
        'title': 'Upgrade Required',
        'status': 426,
        'detail': 'this version is no longer supported; update to continue',
        'code': 'FAILED_PRECONDITION',
        'details': [
          {
            '@type': 'type.googleapis.com/google.rpc.ErrorInfo',
            'reason': reason,
            'domain': 'quay.luminyra.dev',
            'metadata':
                metadata ??
                {
                  'platform': 'ios',
                  'minimumVersion': '2.3.0',
                  'recommendedVersion': '2.6.0',
                  'upgradeUrl': 'https://apps.example.com/app',
                },
          },
        ],
      }),
      426,
      headers: {'content-type': 'application/problem+json', 'upgrade': 'HTTP/1.1'},
    );

/// quay's answer to what it refuses otherwise: a code, but no reason.
http.Response refused(int status, String code, {Map<String, String> headers = const {}}) =>
    http.Response(
      jsonEncode({'title': 'x', 'status': status, 'detail': 'no', 'code': code}),
      status,
      headers: headers,
    );

void main() {
  group('addresses keep the prefix', () {
    for (final (base, want) in [
      ('https://api.example.com', 'https://api.example.com/v1/x'),
      ('https://api.example.com/', 'https://api.example.com/v1/x'),
      ('https://api.example.com/lark', 'https://api.example.com/lark/v1/x'),
      ('https://api.example.com/lark/', 'https://api.example.com/lark/v1/x'),
      ('https://api.example.com/a/b//', 'https://api.example.com/a/b/v1/x'),
      ('http://localhost:8080/lark', 'http://localhost:8080/lark/v1/x'),
      ('https://api.example.com/a%20b/caf%C3%A9', 'https://api.example.com/a%20b/caf%C3%A9/v1/x'),
      ('https://api.example.com/a%2Fb', 'https://api.example.com/a%2Fb/v1/x'),
      ('https://api.example.com/lark?tenant=7', 'https://api.example.com/lark/v1/x?tenant=7'),
    ]) {
      test(base, () => expect(endpoint(Uri.parse(base), '/v1/x').toString(), want));
    }

    test('and encode IDs once', () {
      final base = Uri.parse('https://api.example.com/lark/');
      for (final id in ['agent:helper', 'a/b', 'a b', 'ü', '50%', 'a?b#c', '%2F']) {
        final url = endpoint(base, '/v1/members/${segment(id)}:remove', {'q': 'ü &='});
        expect(url.pathSegments, ['lark', 'v1', 'members', '$id:remove']);
        expect(url.queryParameters, {'q': 'ü &='});
      }
      for (final id in ['', '.', '..']) {
        expect(() => segment(id), throwsArgumentError);
      }
    });
  });

  test('every client keeps the prefix', () async {
    final urls = <String>[];
    final client = MockClient((r) async {
      urls.add('${r.method} ${r.url}');
      return http.Response('{}', 200);
    });
    final sail = Sail(
      SailConfig.gateway(
        Uri.parse('https://api.example.com/platform/'),
        ward: Uri(path: 'ward'),
        appId: 'app-1',
        device: const Device(deviceId: 'dev-1'),
      ),
      httpClient: client,
    );
    await sail.ward.verifyEmail('t');
    await sail.session.start(
      Tokens(
        accessToken: jwt('ada'),
        accessTokenExpires: DateTime.now().add(const Duration(hours: 1)),
        refreshToken: 'r',
      ),
    );
    await sail.account.revokeSession('s/1');
    await sail.lark.removeMember(Int64(7), 'agent:x/y');
    await sail.till.getBalance('usd');
    await sail.bell.getUnreadCount();
    await sail.mast.getFlags();
    await sail.crate.deleteFile('ada/x');
    await sail.murmur.unsubscribe('agent:x');
    expect(sail.connection.uri.toString(), 'wss://api.example.com/platform/pier');
    const base = 'https://api.example.com/platform';
    expect(urls, [
      'POST $base/ward/v1/users:verifyEmail',
      'POST $base/ward/v1/me/sessions/s%2F1:revoke',
      'POST $base/lark/v1/conversations/7/members/agent%3Ax%2Fy:remove',
      'GET $base/till/v1/customers/ada/balances/USD',
      'GET $base/bell/v1/inbox:unreadCount',
      'GET $base/mast/v1/edge/apps/app-1/envs/prod/snapshot',
      'DELETE $base/crate/v1/files/ada/x',
      'DELETE $base/murmur/v1/feed/subscriptions/agent%3Ax',
    ]);
  });

  group('SailConfig.gateway', () {
    final ward = Uri.parse('https://auth.example.com');

    test('has default prefixes, and ward on a host of its own', () {
      final c = SailConfig.gateway(
        Uri.parse('https://api.example.com'),
        ward: ward,
        appId: 'app-1',
      );
      expect([c.ward, c.pier, c.lark, c.till, c.bell, c.mast, c.crate, c.murmur].map((u) => '$u'), [
        'https://auth.example.com',
        'wss://api.example.com/pier',
        'https://api.example.com/lark',
        'https://api.example.com/till',
        'https://api.example.com/bell',
        'https://api.example.com/mast',
        'https://api.example.com/crate',
        'https://api.example.com/murmur',
      ]);
    });

    test('takes another prefix or another address for each', () {
      final c = SailConfig.gateway(
        Uri.parse('http://localhost:8080/v'),
        ward: ward,
        appId: 'app-1',
        pier: Uri.parse('tls://pier.example.com:7000'),
        lark: Uri(path: 'chat'),
        till: Uri.parse('/pay/'),
        bell: Uri.parse('https://bell.example.com'),
      );
      expect([c.pier, c.lark, c.till, c.bell, c.mast].map((u) => '$u'), [
        'tls://pier.example.com:7000',
        'http://localhost:8080/v/chat',
        'http://localhost:8080/v/pay/',
        'https://bell.example.com',
        'http://localhost:8080/v/mast',
      ]);
      final plain = SailConfig.gateway(
        Uri.parse('http://localhost:8080'),
        ward: ward,
        appId: 'app-1',
      );
      expect('${plain.pier}', 'ws://localhost:8080/pier');
    });

    test('an app configures only the services it uses', () async {
      final sail = Sail(SailConfig(ward: ward, appId: 'app-1'));
      expect(() => sail.lark, throwsStateError);
      expect(() => sail.connection, throwsStateError);
      expect(() => sail.bell, throwsStateError);
      expect(() => sail.crate, throwsStateError);
      expect(() => sail.murmur, throwsStateError);
      await sail.session.start(
        Tokens(
          accessToken: jwt('ada'),
          accessTokenExpires: DateTime.now().add(const Duration(hours: 1)),
          refreshToken: '',
        ),
      );
      await sail.start();
      await sail.signOut();
    });
  });

  group('errors', () {
    Future<SailException> failing(http.Response res) async {
      final c = BellClient(
        baseUrl: Uri.parse('https://api.test/bell'),
        token: () async => token(),
        httpClient: MockClient((_) async => res),
      );
      try {
        await c.getUnreadCount();
      } on SailException catch (e) {
        return e;
      }
      fail('no error');
    }

    for (final (status, code, kind, transient) in [
      (401, 'UNAUTHENTICATED', ErrorKind.unauthenticated, false),
      (403, 'PERMISSION_DENIED', ErrorKind.forbidden, false),
      (404, 'NOT_FOUND', ErrorKind.notFound, false),
      (429, 'RESOURCE_EXHAUSTED', ErrorKind.rateLimited, true),
      (503, 'UNAVAILABLE', ErrorKind.unavailable, true),
      (504, 'DEADLINE_EXCEEDED', ErrorKind.unavailable, true),
    ]) {
      test('the gateway\'s $status without a reason', () async {
        final e = await failing(refused(status, code));
        expect((e.code, e.status, e.domain, e.message), (code, status, '', 'no'));
        expect((e.kind, e.isTransient), (kind, transient));
      });
      test('$status of a proxy that speaks no JSON', () async {
        final e = await failing(http.Response('<html>no</html>', status));
        expect((e.kind, e.isTransient), (kind, transient));
      });
    }

    test('a service\'s own keep their reason and domain', () async {
      final e = await failing(
        http.Response(
          jsonEncode({
            'code': 'INVALID_ARGUMENT',
            'detail': 'Bad.',
            'details': [
              {
                '@type': 'type.googleapis.com/google.rpc.BadRequest',
                'fieldViolations': [
                  {'field': 'x'},
                ],
              },
              {
                '@type': 'type.googleapis.com/google.rpc.ErrorInfo',
                'reason': 'BELL_INVALID_ARGUMENT',
                'domain': 'bell.luminyra.dev',
              },
            ],
          }),
          400,
        ),
      );
      expect(
        (e.code, e.domain, e.kind),
        ('BELL_INVALID_ARGUMENT', 'bell.luminyra.dev', ErrorKind.refused),
      );
    });

    test('codes over pier have a kind too', () {
      for (final (code, kind) in [
        ('LARK_RATE_LIMITED', ErrorKind.rateLimited),
        ('PIER_UNAVAILABLE', ErrorKind.unavailable),
        ('LARK_NOT_MEMBER', ErrorKind.forbidden),
        ('LARK_GROUP_SILENCED', ErrorKind.forbidden),
        ('LARK_CONVERSATION_NOT_FOUND', ErrorKind.notFound),
        // Off, which waiting does not change.
        ('LARK_SEARCH_UNAVAILABLE', ErrorKind.refused),
        ('LARK_REACTIONS_UNAVAILABLE', ErrorKind.refused),
      ]) {
        expect(SailException(code).kind, kind, reason: code);
      }
    });

    test('Retry-After in seconds and as a date', () async {
      final e = await failing(refused(429, 'RESOURCE_EXHAUSTED', headers: {'retry-after': '7'}));
      expect(e.retryAfter, const Duration(seconds: 7));
      final now = DateTime.utc(2026, 12, 24, 8, 0, 0);
      expect(parseRetryAfter('Thu, 24 Dec 2026 08:01:30 GMT', now), const Duration(seconds: 90));
      expect(parseRetryAfter('Thu, 24 Dec 2026 07:00:00 GMT', now), Duration.zero);
      for (final bad in [null, '', '-1', 'soon', 'Thu, 24 Xyz 2026 08:01:30 GMT']) {
        expect(parseRetryAfter(bad, now), isNull);
      }
    });

    test('a 401 gets a new token once, for every service', () async {
      var good = false, refreshes = 0;
      final sent = <String>[];
      final c = LarkClient(
        baseUrl: Uri.parse('https://api.test/lark'),
        token: () async => token(good ? 'ada' : 'old'),
        reauthenticate: () async {
          refreshes++;
          good = true;
          return null;
        },
        httpClient: MockClient((r) async {
          sent.add(r.headers['Authorization']!);
          return good ? http.Response('{}', 200) : refused(401, 'UNAUTHENTICATED');
        }),
      );
      await c.getConversation(Int64.ONE);
      expect(refreshes, 1);
      expect(sent, ['Bearer ${jwt('old')}', 'Bearer ${jwt('ada')}']);
    });
  });

  group('the outbox behind a gateway', () {
    late FakeLark lark;
    late http.Response? answer;
    late int asked;
    late SyncEngine engine;
    late Int64 conv;

    setUp(() async {
      lark = FakeLark();
      asked = 0;
      final behind = lark.httpClient({jwt('ada'): 'ada'});
      engine = SyncEngine(
        lark: LarkClient(
          baseUrl: Uri.parse('https://lark.test'),
          token: () async => token(),
          httpClient: MockClient((r) async {
            asked++;
            if (answer case final a?) return a;
            return http.Response.fromStream(
              await behind.send(
                http.Request(r.method, r.url)
                  ..headers.addAll(r.headers)
                  ..body = r.body,
              ),
            );
          }),
        ),
        store: MemoryStore(),
        userId: 'ada',
      );
      conv = lark.createDirect('ada', 'bob');
    });
    tearDown(() => engine.stop());

    test('waits as long as Retry-After says', () async {
      answer = refused(429, 'RESOURCE_EXHAUSTED', headers: {'retry-after': '1'});
      await engine.sendText(conv, 'hi');
      await engine.flush();
      expect(asked, 1, reason: 'neither the second flush nor another send asks again');
      await engine.sendText(conv, 'there');
      await engine.flush();
      expect(asked, 1);
      expect((await engine.store.outbox()).where((p) => p.failed), isEmpty);
      answer = null;
      await Future<void>.delayed(const Duration(milliseconds: 1200));
      expect(await engine.store.outbox(), isEmpty);
      expect(lark.stored, 2);
    });

    test('keeps messages while the app is too old or signed out', () async {
      for (final a in [outdated(), refused(401, 'UNAUTHENTICATED')]) {
        answer = a;
        await engine.sendText(conv, 'hi');
        await engine.flush();
        expect((await engine.store.outbox()).where((p) => p.failed), isEmpty);
      }
      answer = null;
      await engine.flush();
      expect(lark.stored, 2);
    });
  });

  group('client versions', () {
    const info = ClientInfo(platform: 'ios', version: '2.5.0');

    test('go to the services that may hear of them', () async {
      final heard = <String, String?>{};
      Sail sail(Set<SailService> services) => Sail(
        SailConfig.gateway(
          Uri.parse('https://api.test'),
          ward: Uri.parse('https://auth.test'),
          appId: 'app-1',
          client: info,
          clientHeaders: services,
          device: const Device(deviceId: 'd'),
        ),
        httpClient: MockClient((r) async {
          heard['${r.url.host}/${r.url.pathSegments.first}'] =
              '${r.headers['X-Client-Platform']} ${r.headers['X-Client-Version']}';
          return http.Response('{}', 200);
        }),
      );
      for (final (services, ward, lark, mast) in [
        (ClientInfo.defaultServices, 'ios 2.5.0', 'ios 2.5.0', 'ios 2.5.0'),
        // As in a browser. mast evaluates flags by the version, and lists it.
        ({SailService.lark}, 'null null', 'ios 2.5.0', 'null 2.5.0'),
        (<SailService>{}, 'null null', 'null null', 'null 2.5.0'),
      ]) {
        final s = sail(services);
        await s.ward.requestPasswordReset('a@b.test');
        await s.session.start(
          Tokens(
            accessToken: jwt('ada'),
            accessTokenExpires: DateTime.now().add(const Duration(hours: 1)),
            refreshToken: '',
          ),
        );
        await s.lark.getConversation(Int64.ONE);
        await s.mast.getFlags();
        expect(heard, {'auth.test/v1': ward, 'api.test/lark': lark, 'api.test/mast': mast});
        expect(s.connection.client == null, !services.contains(SailService.pier));
      }
    });

    test('too old: a typed error, and one notice', () async {
      final upgrades = Upgrades();
      final notices = <Upgrade>[];
      upgrades.notices.listen(notices.add);
      final c = BellClient(
        baseUrl: Uri.parse('https://api.test/bell'),
        token: () async => token(),
        httpClient: MockClient((_) async => outdated()),
        client: info,
        upgrades: upgrades,
      );
      for (var i = 0; i < 3; i++) {
        await expectLater(
          c.getUnreadCount(),
          throwsA(
            isA<UpgradeRequiredException>()
                .having((e) => e.kind, 'kind', ErrorKind.upgradeRequired)
                .having((e) => e.isTransient, 'isTransient', isFalse)
                .having((e) => e.domain, 'domain', 'quay.luminyra.dev')
                .having((e) => e.upgrade.minimumVersion, 'minimum', '2.3.0'),
          ),
        );
      }
      final u = notices.single as UpgradeRequired;
      expect(
        (u.reason, u.platform, u.recommendedVersion, '${u.url}'),
        ('CLIENT_OUTDATED', 'ios', '2.6.0', 'https://apps.example.com/app'),
      );
      expect(u.message, startsWith('this version'));
      expect(upgrades.required!.reason, u.reason);
    });

    test('no version and an unlisted platform, with little said', () async {
      for (final reason in ['CLIENT_VERSION_REQUIRED', 'CLIENT_PLATFORM_UNSUPPORTED']) {
        final e = problemException(426, jsonDecode(outdated(reason: reason, metadata: {}).body));
        final u = UpgradeRequired.of(e)!;
        expect((u.reason, u.platform, u.minimumVersion, u.url), (reason, '', '', null));
      }
      // Another 426 is no word about the app.
      expect(UpgradeRequired.of(problemException(426, null)), isNull);
      // The app opens the address: only the web's.
      final e = problemException(
        426,
        jsonDecode(outdated(metadata: {'upgradeUrl': 'javascript:alert(1)'}).body),
      );
      expect(UpgradeRequired.of(e)!.url, isNull);
    });

    test('a client of the app\'s own that loses the body of a 426', () async {
      final c = BellClient(
        baseUrl: Uri.parse('https://api.test/bell'),
        token: () async => token(),
        httpClient: MockClient(
          (_) async => http.Response('', 426, headers: {'upgrade': 'HTTP/1.1'}),
        ),
      );
      await expectLater(c.getUnreadCount(), throwsA(isA<UpgradeRequiredException>()));
    });

    test('an update there is: told once, the call goes through', () async {
      final upgrades = Upgrades();
      final notices = <Upgrade>[];
      upgrades.notices.listen(notices.add);
      var version = '2.6.0';
      final c = BellClient(
        baseUrl: Uri.parse('https://api.test/bell'),
        token: () async => token(),
        httpClient: MockClient(
          (_) async => http.Response(
            '{"unreadCount":"3"}',
            200,
            headers: {
              'x-client-update-available': version,
              'x-client-upgrade-url': 'https://apps.example.com/app',
            },
          ),
        ),
        upgrades: upgrades,
      );
      expect(await c.getUnreadCount(), 3);
      expect(await c.getUnreadCount(), 3);
      expect((notices.single as UpgradeRecommended).recommendedVersion, '2.6.0');
      version = '2.7.0';
      await c.getUnreadCount();
      await Future<void>.delayed(Duration.zero);
      expect(notices.length, 2);
      expect(upgrades.recommended!.recommendedVersion, '2.7.0');
      expect(upgrades.required, isNull);
    });
  });

  group('pier behind a gateway', () {
    const info = ClientInfo(platform: 'web', version: '7.1.0+3');
    late FakePier pier;
    late List<Uri> dialed;
    late List<http.Request> asked;

    PierConnection connection(
      http.Response? Function() gateway, {
      int? status,
      ClientInfo? client = info,
      Upgrades? upgrades,
      String uri = 'wss://api.test/pier',
      Duration backoff = const Duration(milliseconds: 20),
    }) => PierConnection(
      uri: Uri.parse(uri),
      token: () async => AccessToken('tok', DateTime.now().add(const Duration(minutes: 15))),
      connector: (uri) async {
        dialed.add(uri);
        if (gateway() != null) throw HandshakeRefused(uri, status);
        return pier.connector(uri);
      },
      client: client,
      upgrades: upgrades,
      httpClient: MockClient((r) async {
        asked.add(r);
        // pier's own answer to a request that is no handshake.
        return gateway() ?? http.Response('expected handshake', 426);
      }),
      backoff: Backoff(initial: backoff, max: backoff),
    );

    setUp(() {
      pier = FakePier(FakeLark())..tokens['tok'] = 'ada';
      dialed = [];
      asked = [];
    });

    test('the handshake names the client in the query, and TCP does not', () async {
      final c = connection(() => null);
      await c.open();
      expect(dialed.single.toString(), startsWith('wss://api.test/pier?'));
      expect(dialed.single.queryParameters, {
        'client_platform': 'web',
        'client_version': '7.1.0+3',
      });
      await c.close();
      dialed.clear();
      final tcp = connection(() => null, uri: 'tls://pier.test:7000');
      await tcp.open();
      expect(dialed.single.toString(), 'tls://pier.test:7000');
      await tcp.close();
    });

    for (final status in [426, null]) {
      test('too old: stops, says so, and does not dial again (status $status)', () async {
        final upgrades = Upgrades();
        final notice = upgrades.notices.first;
        final c = connection(outdated, status: status, upgrades: upgrades);
        await expectLater(
          c.open(),
          throwsA(
            isA<UpgradeRequiredException>().having(
              (e) => e.upgrade.minimumVersion,
              'minimum',
              '2.3.0',
            ),
          ),
        );
        expect(await notice, isA<UpgradeRequired>());
        final s = c.state as Outdated;
        expect((s.reason, s.reason.needsSignIn), (CloseReason.upgradeRequired, false));
        expect(s.reason.shouldReconnect, isFalse);
        final r = asked.single;
        expect('${r.method} ${r.url}', 'GET https://api.test/pier');
        expect(r.headers['X-Client-Version'], '7.1.0+3');
        expect(r.headers.keys.map((k) => k.toLowerCase()), isNot(contains('authorization')));
        await Future<void>.delayed(const Duration(milliseconds: 60));
        expect(dialed.length, 1);
      });
    }

    test('limited: waits as long as the gateway says', () async {
      http.Response? answer = refused(429, 'RESOURCE_EXHAUSTED', headers: {'retry-after': '1'});
      final c = connection(() => answer, status: 429);
      final waiting = c.states.firstWhere((s) => s is Waiting);
      final open = c.open();
      final w = await waiting as Waiting;
      expect(w.delay, const Duration(seconds: 1));
      expect((w.error! as SailException).kind, ErrorKind.rateLimited);
      answer = null;
      await open;
      expect(dialed.length, 2);
      await c.close();
    });

    test('an update there is: found once per opening', () async {
      final upgrades = Upgrades();
      final notice = upgrades.notices.first;
      final c = PierConnection(
        uri: Uri.parse('wss://api.test/pier'),
        token: () async => AccessToken('tok', DateTime.now().add(const Duration(minutes: 15))),
        connector: pier.connector,
        client: info,
        upgrades: upgrades,
        httpClient: MockClient((r) async {
          asked.add(r);
          return http.Response('', 426, headers: {'x-client-update-available': '7.2.0'});
        }),
        backoff: const Backoff(initial: Duration(milliseconds: 10)),
      );
      await c.open();
      expect((await notice).recommendedVersion, '7.2.0');
      await pier.dropAll();
      await c.states.firstWhere((s) => s is Connected);
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(asked.length, 1);
      await c.close();
    });

    test('too old for ward behind the gateway: stops as well', () async {
      final e = problemException(426, jsonDecode(outdated().body));
      final c = PierConnection(
        uri: Uri.parse('tls://pier.test:7000'),
        token: () async => throw UpgradeRequiredException(UpgradeRequired.of(e)!, e),
        connector: pier.connector,
      );
      await expectLater(c.open(), throwsA(isA<UpgradeRequiredException>()));
      expect(c.state, isA<Outdated>());
    });

    test('without a client it asks nothing and just tries again', () async {
      http.Response? answer = outdated();
      final c = connection(() => answer, status: 426, client: null);
      final open = c.open();
      await c.states.firstWhere((s) => s is Waiting);
      expect(asked, isEmpty);
      answer = null;
      await open;
      expect(dialed.last.hasQuery, isFalse);
      await c.close();
    });
  });

  test('files go straight to the store, without token or client headers', () async {
    final calls = <http.Request>[];
    final sail = Sail(
      SailConfig.gateway(
        Uri.parse('https://api.test'),
        ward: Uri.parse('https://auth.test'),
        appId: 'app-1',
        client: const ClientInfo(platform: 'ios', version: '1.0.0'),
      ),
      httpClient: MockClient((r) async {
        calls.add(r);
        return r.url.host == 'store.test'
            ? http.Response('', 200)
            : http.Response(
                jsonEncode({
                  'key': 'k',
                  'method': 'PUT',
                  'url': 'https://store.test/bucket/k?X-Amz-Signature=a%2Fb',
                  'headers': {'x-amz-meta-a': 'b'},
                }),
                200,
              );
      }),
    );
    await sail.session.start(
      Tokens(
        accessToken: jwt('ada'),
        accessTokenExpires: DateTime.now().add(const Duration(hours: 1)),
        refreshToken: '',
      ),
    );
    await sail.lark.upload(
      Int64.ONE,
      MessageKind.MESSAGE_KIND_FILE,
      'text/plain',
      Stream.value(Uint8List(3)),
      3,
    );
    final [ask, put] = calls;
    expect(ask.url.toString(), 'https://api.test/lark/v1/conversations/1/uploads');
    expect(put.url.toString(), 'https://store.test/bucket/k?X-Amz-Signature=a%2Fb');
    expect({for (final k in put.headers.keys) k.toLowerCase()}, {'x-amz-meta-a', 'content-type'});
  });
}
