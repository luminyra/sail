import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:sail/sail.dart';
import 'package:test/test.dart';

String jwt(String sub) {
  String b64(Object o) => base64Url.encode(utf8.encode(jsonEncode(o))).replaceAll('=', '');
  return '${b64({'alg': 'ES256'})}.${b64({'sub': sub, 'aud': 'app-1'})}.sig';
}

void main() {
  final requests = <http.Request>[];
  var refreshes = 0;
  var refreshFails = false;

  Map<String, Object?> tokens(String rt, {Duration ttl = const Duration(minutes: 15)}) => {
    'accessToken': jwt('ada'),
    'accessTokenExpireTime': DateTime.now().toUtc().add(ttl).toIso8601String(),
    'refreshToken': rt,
    'refreshTokenExpireTime': '2027-01-15T00:00:00Z',
  };

  final mock = MockClient((r) async {
    requests.add(r);
    final body = r.body.isEmpty ? <String, Object?>{} : jsonDecode(r.body) as Map<String, Object?>;
    http.Response json(Object o, [int status = 200]) => http.Response(jsonEncode(o), status);
    switch (r.url.path) {
      case '/v1/users:register':
        return json({});
      case '/v1/sessions:login':
        if (body['password'] != 'correct horse battery') {
          return json({
            'status': 401,
            'code': 'UNAUTHENTICATED',
            'detail': 'Wrong identifier or password.',
            'details': [
              {'@type': 'type.googleapis.com/google.rpc.ErrorInfo', 'reason': 'INVALID_LOGIN'},
            ],
          }, 401);
        }
        if (body['identifier'] == 'two-factor') {
          return json({
            'secondFactor': {
              'challengeId': 'ch-1',
              'methods': ['totp'],
              'expireTime': '2026-12-16T10:00:00Z',
            },
          });
        }
        return json(tokens('rt-0', ttl: const Duration(seconds: 30)));
      case '/v1/sessions:verifyFactor':
        return json(tokens('rt-f'));
      case '/v1/sessions:sendCode':
        return json({'challengeId': 'code-1', 'expireTime': '2026-12-16T10:00:00Z'});
      case '/v1/sessions:signInWithCode':
        return json(tokens('rt-c'));
      case '/v1/sessions:refresh':
        refreshes++;
        await Future<void>.delayed(const Duration(milliseconds: 20));
        if (refreshFails) {
          return json({
            'code': 'UNAUTHENTICATED',
            'details': [
              {'reason': 'INVALID_REFRESH_TOKEN'},
            ],
          }, 401);
        }
        return json(tokens('rt-$refreshes'));
      case '/v1/sessions:logout':
        return json({});
      case '/v1/me':
        return json({'userId': 'ada', 'email': 'ada@example.test', 'username': 'ada'});
      case '/v1/me:setPushToken':
        return json({});
    }
    return json({'code': 'NOT_FOUND'}, 404);
  });

  WardClient client() => WardClient(
    baseUrl: Uri.parse('https://ward.test'),
    appId: 'app-1',
    httpClient: mock,
    language: 'zh-CN',
  );

  setUp(() {
    requests.clear();
    refreshes = 0;
    refreshFails = false;
  });

  test('login sends the app, language and device', () async {
    final t = await client().login(
      'ada',
      'correct horse battery',
      device: const Device(deviceId: 'dev-1', platform: 'ios', name: "Ada's iPhone"),
    );
    expect(t.refreshToken, 'rt-0');
    expect(subjectOf(t.accessToken), 'ada');
    final r = requests.single;
    expect(r.headers['X-Ward-App'], 'app-1');
    expect(r.headers['Accept-Language'], 'zh-CN');
    expect(jsonDecode(r.body), {
      'identifier': 'ada',
      'password': 'correct horse battery',
      'device': {'deviceId': 'dev-1', 'platform': 'ios', 'name': "Ada's iPhone"},
    });
  });

  test('ward errors carry the ErrorInfo reason', () async {
    await expectLater(
      client().login('ada', 'nope'),
      throwsA(
        isA<SailException>()
            .having((e) => e.code, 'code', 'INVALID_LOGIN')
            .having((e) => e.status, 'status', 401)
            .having((e) => e.message, 'message', 'Wrong identifier or password.'),
      ),
    );
  });

  test('second factor', () async {
    final w = client();
    try {
      await w.login('two-factor', 'correct horse battery');
      fail('no challenge');
    } on SecondFactorRequired catch (c) {
      expect(c.methods, ['totp']);
      expect((await w.verifyFactor(c.challengeId, '123456')).refreshToken, 'rt-f');
    }
  });

  test('codes, profile, push token and register', () async {
    final w = client();
    final sent = await w.sendCode('+8613800138000');
    expect(sent.challengeId, 'code-1');
    expect((await w.signInWithCode(sent.challengeId, '042917')).refreshToken, 'rt-c');
    expect((await w.me('at')).email, 'ada@example.test');
    await w.setPushToken('at', PushProvider.apns, 'tok', environment: 'sandbox');
    expect(jsonDecode(requests.last.body), {
      'provider': 'apns',
      'token': 'tok',
      'environment': 'sandbox',
    });
    expect(requests.last.headers['Authorization'], 'Bearer at');
    await w.register(username: 'ada', password: 'correct horse battery');
    expect(jsonDecode(requests.last.body), {
      'username': 'ada',
      'password': 'correct horse battery',
    });
  });

  test('session refreshes once for concurrent callers and saves tokens', () async {
    final store = MemoryTokenStore();
    final s = Session(client(), store: store);
    await s.login('ada', 'correct horse battery'); // expires in 30 s
    final tokens = await Future.wait([for (var i = 0; i < 5; i++) s.accessToken()]);
    expect(refreshes, 1);
    expect(tokens.map((t) => t.value).toSet().length, 1);
    expect((await store.load())!.refreshToken, 'rt-1');
    // Fresh now: no refresh.
    await s.accessToken();
    expect(refreshes, 1);
    final restored = Session(client(), store: store);
    expect(await restored.restore(), isTrue);
    expect(restored.tokens!.refreshToken, 'rt-1');
  });

  test('a refused refresh signs out', () async {
    final s = Session(client());
    await s.login('ada', 'correct horse battery');
    refreshFails = true;
    final out = s.signedOut.first;
    await expectLater(s.accessToken(), throwsA(isA<SailException>()));
    expect((await out).code, 'INVALID_REFRESH_TOKEN');
    expect(s.isSignedIn, isFalse);
    expect(s.accessToken, throwsA(isA<SailException>()));
  });

  test('logout ends the session with ward', () async {
    final s = Session(client());
    await s.login('ada', 'correct horse battery');
    await s.logout();
    expect(requests.last.url.path, '/v1/sessions:logout');
    expect(jsonDecode(requests.last.body), {'refreshToken': 'rt-0'});
    expect(s.isSignedIn, isFalse);
  });

  test('an empty refresh token lets the browser cookie stand for it', () async {
    await client().refresh('');
    expect(requests.last.url.path, '/v1/sessions:refresh');
    expect(jsonDecode(requests.last.body), <String, Object?>{});
    await client().logout('');
    expect(jsonDecode(requests.last.body), <String, Object?>{});
    expect(requests.last.headers['X-Ward-App'], 'app-1');
  });

  test('resume outside a browser needs saved tokens', () async {
    final s = Session(client());
    expect(await s.resume(), isFalse);
    expect(requests, isEmpty);
  });

  test('tokens round-trip through JSON', () {
    final t = Tokens.fromJson(tokens('rt'));
    final again = Tokens.fromJson(t.toJson());
    expect(again.refreshToken, 'rt');
    expect(again.accessTokenExpires, t.accessTokenExpires);
  });

  test('subjectOf', () {
    expect(subjectOf(jwt('bob')), 'bob');
    expect(subjectOf('not.a'), isNull);
    expect(subjectOf('a.!!!.c'), isNull);
  });

  test('a native client finds the refresh token in ward\'s cookie, and names it', () async {
    // ward's HTTP API moves the token into a cookie for every client that
    // names an app, and takes one in the body before a cookie.
    const app = '01a2b3c4-0000-7000-8000-000000000001';
    var live = '', n = 0;
    final bodies = <String>[];
    final c = WardClient(
      baseUrl: Uri.parse('https://ward.test'),
      appId: app.toUpperCase(),
      httpClient: MockClient((r) async {
        bodies.add('${r.url.path} ${r.body}');
        final named = (jsonDecode(r.body) as Map<String, Object?>)['refreshToken'];
        if (r.url.path.endsWith(':refresh') && named != live) {
          return http.Response('{"code":"UNAUTHENTICATED"}', 401);
        }
        if (r.url.path.endsWith(':logout')) return http.Response('{}', 200);
        live = 'rt-${++n}_x.y';
        return http.Response(
          jsonEncode({
            'accessToken': jwt('ada'),
            'accessTokenExpireTime': DateTime.now()
                .toUtc()
                .add(const Duration(minutes: 15))
                .toIso8601String(),
          }),
          200,
          headers: {
            'set-cookie':
                'other=1; Expires=Thu, 24 Dec 2026 10:00:00 GMT,'
                '__Host-ward_rt_$app=$live; Path=/; Max-Age=60; HttpOnly; Secure; SameSite=Strict',
          },
        );
      }),
    );
    final s = Session(c);
    await s.login('ada', 'pw');
    expect(s.tokens!.refreshToken, 'rt-1_x.y');
    await s.refresh();
    await s.refresh();
    expect(s.tokens!.refreshToken, 'rt-3_x.y');
    await s.logout();
    expect(bodies.last, '/v1/sessions:logout {"refreshToken":"rt-3_x.y"}');
  });
}
