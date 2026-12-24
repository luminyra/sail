import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:sail/sail.dart';
import 'package:test/test.dart';

/// ward's account API, answering with the JSON of its gateway.
void main() {
  final calls = <(String, Object?)>[];
  late Object? Function(String call, Map<String, Object?> body) ward;

  final client = MockClient((r) async {
    expect(r.headers['X-Ward-App'], 'app-1');
    final body = r.body.isEmpty ? null : jsonDecode(r.body) as Map<String, Object?>;
    final path = r.url.hasQuery ? '${r.url.path}?${r.url.query}' : r.url.path;
    calls.add(('${r.method} $path', body));
    final res = ward('${r.method} $path', body ?? const {});
    return res is http.Response ? res : http.Response(jsonEncode(res), 200);
  });

  final account = AccountClient(
    baseUrl: Uri.parse('https://auth.test'),
    appId: 'app-1',
    token: () async => AccessToken('at', DateTime.now()),
    httpClient: client,
  );
  final open = WardClient(
    baseUrl: Uri.parse('https://auth.test'),
    appId: 'app-1',
    httpClient: client,
  );

  http.Response problem(int status, String reason) => http.Response(
    jsonEncode({
      'status': status,
      'code': 'INVALID_ARGUMENT',
      'detail': 'No.',
      'details': [
        {
          '@type': 'type.googleapis.com/google.rpc.ErrorInfo',
          'reason': reason,
          'domain': 'ward.luminyra.dev',
        },
      ],
    }),
    status,
  );

  setUp(calls.clear);

  test('profile, username, password, email and phone', () async {
    const user = {
      'userId': 'u-1',
      'email': 'ada@example.test',
      'emailVerified': true,
      'phone': '+8613800138000',
      'phoneVerified': false,
      'username': 'ada',
      'displayName': 'Ada',
      'createTime': '2026-12-16T10:00:00.123456Z',
      'later': {'x': 1},
    };
    ward = (call, _) => call.endsWith(':changePhone')
        ? {'challengeId': 'ch-1', 'expireTime': '2026-12-24T10:00:00Z'}
        : call.endsWith(':changePassword') || call.endsWith(':changeEmail')
        ? <String, Object?>{}
        : user;
    final u = await account.getProfile();
    expect(
      (u.userId, u.emailVerified, u.phoneVerified, u.displayName),
      ('u-1', true, false, 'Ada'),
    );
    expect(u.createTime, DateTime.utc(2026, 12, 16, 10, 0, 0, 123, 456));
    await account.updateProfile(displayName: '');
    await account.setUsername('ada2', password: 'pw');
    await account.changePassword('pw', 'better');
    await account.changeEmail('new@example.test', password: 'pw');
    final sent = await account.changePhone('+8613800138001');
    await account.confirmPhoneChange(sent.challengeId, '042917');
    expect(
      calls,
      [
        ('GET /v1/me', null),
        ('POST /v1/me:update', {'displayName': ''}),
        ('POST /v1/me:setUsername', {'username': 'ada2', 'password': 'pw'}),
        ('POST /v1/me:changePassword', {'currentPassword': 'pw', 'newPassword': 'better'}),
        ('POST /v1/me:changeEmail', {'newEmail': 'new@example.test', 'password': 'pw'}),
        ('POST /v1/me:changePhone', {'phone': '+8613800138001', 'password': ''}),
        ('POST /v1/me:confirmPhoneChange', {'challengeId': 'ch-1', 'code': '042917'}),
      ].map(_equalsCall),
    );
  });

  test('a wrong password is no signed-out session', () async {
    var refreshes = 0;
    final c = AccountClient(
      baseUrl: Uri.parse('https://auth.test'),
      appId: 'app-1',
      token: () async => AccessToken('at', DateTime.now()),
      reauthenticate: () async => refreshes++,
      httpClient: client,
    );
    ward = (_, _) => problem(400, 'INVALID_PASSWORD');
    await expectLater(
      c.deleteAccount(password: 'nope'),
      throwsA(
        isA<SailException>()
            .having((e) => e.code, 'code', 'INVALID_PASSWORD')
            .having((e) => e.domain, 'domain', 'ward.luminyra.dev')
            .having((e) => e.kind, 'kind', ErrorKind.refused),
      ),
    );
    expect((refreshes, calls.length), (0, 1), reason: 'each try counts against the user');
  });

  test('second factor', () async {
    ward = (call, _) => switch (call) {
      'GET /v1/me/factors' => {'totp': true, 'recoveryCodesLeft': 9},
      'POST /v1/me:enrollTotp' => {'secret': 'JBSW', 'uri': 'otpauth://totp/x'},
      'POST /v1/me:confirmTotp' || 'POST /v1/me:regenerateRecoveryCodes' => {
        'codes': ['a-b', 'c-d'],
      },
      _ => <String, Object?>{},
    };
    final f = await account.getFactors();
    expect((f.totp, f.recoveryCodesLeft), (true, 9));
    final e = await account.enrollTotp(password: 'pw');
    expect((e.secret, e.uri), ('JBSW', 'otpauth://totp/x'));
    expect(await account.confirmTotp('123456'), ['a-b', 'c-d']);
    expect(await account.regenerateRecoveryCodes(), ['a-b', 'c-d']);
    await account.disableTotp(password: 'pw');
    ward = (_, _) => <String, Object?>{};
    expect((await account.getFactors()).totp, isFalse, reason: 'false is left out');
  });

  test('passkeys: options out, credential back, as they are', () async {
    const options = {
      'challenge': 'abc',
      'rp': {'id': 'example.test'},
      'timeout': 300000,
    };
    const credential = {
      'id': 'cred',
      'type': 'public-key',
      'response': {'clientDataJSON': 'x', 'attestationObject': 'y'},
    };
    ward = (call, _) => switch (call) {
      'POST /v1/me:beginPasskeyRegistration' || 'POST /v1/sessions:beginPasskey' => {
        'challengeId': 'ch-1',
        'options': options,
        'expireTime': '2026-12-24T10:00:00Z',
      },
      'POST /v1/me/passkeys' => {'passkeyId': 'pk/1', 'name': 'Phone', 'rpId': 'example.test'},
      'GET /v1/me/passkeys' => {
        'passkeys': [
          {'passkeyId': 'pk/1', 'credentialId': 'cred', 'lastUsedTime': '2026-12-24T09:00:00Z'},
        ],
      },
      'POST /v1/sessions:signInWithPasskey' => {
        'accessToken': 'at',
        'accessTokenExpireTime': '2026-12-24T10:00:00Z',
        'refreshToken': 'rt',
      },
      _ => <String, Object?>{},
    };
    final ask = await account.beginPasskeyRegistration(password: 'pw');
    expect(ask.options, options);
    final made = await account.createPasskey(ask.challengeId, credential, name: 'Phone');
    expect((made.name, made.rpId, made.lastUsedTime), ('Phone', 'example.test', null));
    final listed = (await account.listPasskeys()).single;
    expect((listed.credentialId, listed.lastUsedTime), ('cred', DateTime.utc(2026, 12, 24, 9)));
    await account.deletePasskey(listed.passkeyId);
    expect(calls.last.$1, 'POST /v1/me/passkeys/pk%2F1:delete');
    expect((calls[1].$2! as Map)['credential'], credential);

    final signIn = await open.beginPasskey();
    final t = await open.signInWithPasskey(
      signIn.challengeId,
      credential,
      device: const Device(deviceId: 'd'),
    );
    expect(t.refreshToken, 'rt');
    expect(calls.last.$2, {
      'challengeId': 'ch-1',
      'credential': credential,
      'device': {'deviceId': 'd'},
    });
  });

  test('identities, sessions and events', () async {
    ward = (call, _) => switch (call) {
      'GET /v1/me/identities' => {
        'identities': [
          {
            'identityId': 'id-1',
            'provider': 'wechat',
            'unionId': 'un',
            'openIds': {'wx1': 'o1'},
          },
        ],
      },
      'GET /v1/me/sessions' => {
        'sessions': [
          {
            'sessionId': 's-1',
            'current': true,
            'device': {'deviceId': 'd', 'platform': 'ios', 'name': 'Phone'},
            'pushProviders': ['apns'],
            'expireTime': '2027-01-24T10:00:00Z',
          },
          {'sessionId': 's-2', 'singleSignOn': true, 'ipAddress': '192.0.2.1'},
        ],
      },
      'GET /v1/me/events?pageSize=2' => {
        'events': [
          {'type': 'signed_in', 'time': '2026-12-24T09:00:00Z', 'ipAddress': '192.0.2.1'},
          {'type': 'something_new'},
        ],
        'nextPageToken': 'p 2',
      },
      'GET /v1/me/events?pageSize=2&pageToken=p+2' => {
        'events': [
          {'type': 'registered'},
        ],
      },
      _ => <String, Object?>{},
    };
    final i = (await account.listIdentities()).single;
    expect(
      [i.provider, i.unionId, i.openIds],
      [
        'wechat',
        'un',
        {'wx1': 'o1'},
      ],
    );
    await account.deleteIdentity(i.identityId, password: 'pw');
    final [here, sso] = await account.listSessions();
    expect(
      [here.current, here.device.platform, here.pushProviders],
      [
        true,
        'ios',
        ['apns'],
      ],
    );
    expect((sso.current, sso.singleSignOn, sso.device.name), (false, true, ''));
    await account.revokeSession(sso.sessionId);
    await account.revokeAllSessions();
    expect((await account.events(pageSize: 2).toList()).map((e) => e.type), [
      'signed_in',
      'something_new',
      'registered',
    ]);
    await account.setPushToken(PushProvider.fcm, 'tok');
    expect(
      calls.map((c) => c.$1),
      containsAll([
        'POST /v1/me/identities/id-1:delete',
        'POST /v1/me/sessions/s-2:revoke',
        'POST /v1/me/sessions:revokeAll',
        'POST /v1/me:setPushToken',
      ]),
    );
  });

  test('organizations and machines', () async {
    const machine = {
      'machineId': 'machine_1',
      'kind': 'agent',
      'displayName': 'Helper',
      'scopes': ['a.read'],
      'keys': [
        {'keyId': 'k/1', 'algorithm': 'EdDSA', 'name': 'laptop'},
      ],
    };
    ward = (call, _) => switch (call) {
      'GET /v1/me/organizations' => {
        'organizations': [
          {
            'organization': {'organizationId': 'o-1', 'name': 'Acme'},
            'roles': ['owner'],
          },
        ],
      },
      'GET /v1/me/machines?pageSize=50' => {
        'machines': [machine],
      },
      'POST /v1/me/machines/machine_1:disable' => {...machine, 'disabled': true},
      _ => <String, Object?>{},
    };
    final o = (await account.listOrganizations()).single;
    expect(
      [o.organizationId, o.name, o.roles],
      [
        'o-1',
        'Acme',
        ['owner'],
      ],
    );
    final m = (await account.machines().toList()).single;
    expect(
      [m.kind, m.scopes, m.disabled, m.keys.single.algorithm],
      [
        'agent',
        ['a.read'],
        false,
        'EdDSA',
      ],
    );
    expect((await account.disableMachine(m.machineId)).disabled, isTrue);
    await account.deleteMachineKey(m.machineId, m.keys.single.keyId);
    await account.deleteMachine(m.machineId);
    expect(calls.reversed.take(2).map((c) => c.$1), [
      'POST /v1/me/machines/machine_1:delete',
      'POST /v1/me/machines/machine_1/keys/k%2F1:delete',
    ]);
  });

  test('the links that ward mails', () async {
    ward = (_, _) => <String, Object?>{};
    await open.verifyEmail('t1');
    await open.resendVerificationEmail('a@example.test');
    await open.requestPasswordReset('a@example.test');
    await open.resetPassword('t2', 'better');
    await open.confirmEmailChange('t3');
    expect(
      calls,
      [
        ('POST /v1/users:verifyEmail', {'token': 't1'}),
        ('POST /v1/users:resendVerificationEmail', {'email': 'a@example.test'}),
        ('POST /v1/users:requestPasswordReset', {'email': 'a@example.test'}),
        ('POST /v1/users:resetPassword', {'token': 't2', 'password': 'better'}),
        ('POST /v1/users:confirmEmailChange', {'token': 't3'}),
      ].map(_equalsCall),
    );
  });

  test('switching organizations waits for a refresh and keeps the session on refusal', () async {
    var n = 0;
    final bodies = <Object?>[];
    final s = Session(
      WardClient(
        baseUrl: Uri.parse('https://auth.test'),
        appId: 'app-1',
        httpClient: MockClient((r) async {
          final body = jsonDecode(r.body) as Map<String, Object?>;
          bodies.add(body);
          await Future<void>.delayed(const Duration(milliseconds: 10));
          if (body['organizationId'] == 'other') return problem(403, 'NOT_A_MEMBER');
          return http.Response(
            jsonEncode({
              'accessToken': 'at-${++n}',
              'accessTokenExpireTime': DateTime.now()
                  .toUtc()
                  .add(const Duration(hours: 1))
                  .toIso8601String(),
              'refreshToken': 'rt-$n',
            }),
            200,
          );
        }),
      ),
    );
    await s.start(
      Tokens(accessToken: 'at-0', accessTokenExpires: DateTime.now(), refreshToken: 'rt-0'),
    );
    final both = await Future.wait([s.refresh(), s.switchOrganization('o-1')]);
    expect(both.map((t) => t.refreshToken), ['rt-1', 'rt-2']);
    await expectLater(s.switchOrganization('other'), throwsA(isA<SailException>()));
    expect(s.tokens!.refreshToken, 'rt-2');
    await s.switchOrganization('');
    expect(bodies, [
      {'refreshToken': 'rt-0'},
      {'refreshToken': 'rt-1', 'organizationId': 'o-1'},
      {'refreshToken': 'rt-2', 'organizationId': 'other'},
      {'refreshToken': 'rt-2', 'organizationId': ''},
    ]);
  });
}

Matcher _equalsCall((String, Object?) c) =>
    isA<(String, Object?)>().having((x) => x.$1, 'call', c.$1).having((x) => x.$2, 'body', c.$2);
