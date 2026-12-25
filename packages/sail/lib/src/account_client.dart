import 'package:http/http.dart' as http;

import 'client_info.dart';
import 'connection.dart';
import 'http/client.dart';
import 'service_http.dart';
import 'upgrades.dart';
import 'ward.dart';
import 'watch.dart';

/// Whether an account asks for a second factor.
class Factors {
  /// Creates the description.
  const Factors({required this.totp, required this.recoveryCodesLeft});

  /// Whether signing in asks for an authenticator's code.
  final bool totp;

  /// How many recovery codes are unused.
  final int recoveryCodesLeft;
}

/// A secret for an authenticator app, which counts once
/// [AccountClient.confirmTotp] took a code made with it.
class TotpEnrollment {
  /// Creates the enrollment.
  const TotpEnrollment(this.secret, this.uri);

  /// To type into an authenticator app.
  final String secret;

  /// The `otpauth:` address, to show as a QR code.
  final String uri;
}

/// A passkey of an account.
class Passkey {
  /// Decodes ward's JSON.
  Passkey.fromJson(Map<String, Object?> j)
    : passkeyId = j['passkeyId'] as String? ?? '',
      name = j['name'] as String? ?? '',
      createTime = wardTime(j['createTime']),
      lastUsedTime = wardTime(j['lastUsedTime']),
      rpId = j['rpId'] as String? ?? '',
      credentialId = j['credentialId'] as String? ?? '';

  /// ward's ID of it.
  final String passkeyId;

  /// What the user called it.
  final String name;

  /// When it was added.
  final DateTime? createTime;

  /// When it last signed in; null before the first time.
  final DateTime? lastUsedTime;

  /// The domain it belongs to.
  final String rpId;

  /// The ID that the device knows it by, in unpadded base64url.
  final String credentialId;
}

/// An account at a provider, such as Google, that signs in to the user's.
class LinkedIdentity {
  /// Decodes ward's JSON.
  LinkedIdentity.fromJson(Map<String, Object?> j)
    : identityId = j['identityId'] as String? ?? '',
      provider = j['provider'] as String? ?? '',
      issuer = j['issuer'] as String? ?? '',
      email = j['email'] as String? ?? '',
      createTime = wardTime(j['createTime']),
      unionId = j['unionId'] as String? ?? '',
      openIds = {
        for (final e in (j['openIds'] as Map<String, Object?>? ?? const {}).entries)
          if (e.value case final String v) e.key: v,
      };

  /// ward's ID of it.
  final String identityId;

  /// The provider's ID in the app, such as `google`.
  final String provider;

  /// The provider's issuer.
  final String issuer;

  /// The address the provider gave, to tell it apart; may be empty.
  final String email;

  /// When it was connected.
  final DateTime? createTime;

  /// A WeChat user's unionid, if WeChat gave it.
  final String unionId;

  /// A WeChat user's openid in each WeChat app, by the app's ID.
  final Map<String, String> openIds;
}

/// An open session of the account: a device that is signed in.
class AccountSession {
  /// Decodes ward's JSON.
  AccountSession.fromJson(Map<String, Object?> j)
    : sessionId = j['sessionId'] as String? ?? '',
      current = j['current'] as bool? ?? false,
      createTime = wardTime(j['createTime']),
      lastUsedTime = wardTime(j['lastUsedTime']),
      expireTime = wardTime(j['expireTime']),
      ipAddress = j['ipAddress'] as String? ?? '',
      userAgent = j['userAgent'] as String? ?? '',
      device = _device(j['device']),
      pushProviders = _strings(j['pushProviders']),
      appId = j['appId'] as String? ?? '',
      singleSignOn = j['singleSignOn'] as bool? ?? false;

  /// The session's ID, for [AccountClient.revokeSession].
  final String sessionId;

  /// Whether it is this device's.
  final bool current;

  /// When the user signed in.
  final DateTime? createTime;

  /// When it was last refreshed.
  final DateTime? lastUsedTime;

  /// When it ends unless it is refreshed again.
  final DateTime? expireTime;

  /// Where it was last used from, if known.
  final String ipAddress;

  /// The browser it was last used with, if known.
  final String userAgent;

  /// The device, as its client described it; empty fields otherwise.
  final Device device;

  /// The push services it has a token of, such as `apns`.
  final List<String> pushProviders;

  /// The app it was started in.
  final String appId;

  /// Whether it is a browser's sign-on at ward's login page: ending it ends
  /// the sessions that apps started from it.
  final bool singleSignOn;

  static Device _device(Object? v) {
    final j = v is Map<String, Object?> ? v : const <String, Object?>{};
    return Device(
      deviceId: j['deviceId'] as String? ?? '',
      platform: j['platform'] as String? ?? '',
      name: j['name'] as String? ?? '',
      model: j['model'] as String? ?? '',
      appVersion: j['appVersion'] as String? ?? '',
    );
  }
}

/// Something that happened to the account.
class SecurityEvent {
  /// Decodes ward's JSON.
  SecurityEvent.fromJson(Map<String, Object?> j)
    : type = j['type'] as String? ?? '',
      time = wardTime(j['time']),
      ipAddress = j['ipAddress'] as String? ?? '',
      userAgent = j['userAgent'] as String? ?? '';

  /// What happened, such as `signed_in` or `password_changed`. ward may add
  /// types: show those you do not know by their name.
  final String type;

  /// When.
  final DateTime? time;

  /// From where, if known.
  final String ipAddress;

  /// With which browser, if known.
  final String userAgent;
}

/// An organization that the user belongs to.
class OrganizationMembership {
  /// Decodes ward's JSON.
  OrganizationMembership.fromJson(Map<String, Object?> j)
    : this._(j['organization'] as Map<String, Object?>? ?? const {}, _strings(j['roles']));

  OrganizationMembership._(Map<String, Object?> o, this.roles)
    : organizationId = o['organizationId'] as String? ?? '',
      name = o['name'] as String? ?? '',
      createTime = wardTime(o['createTime']);

  /// The organization's ID, for `Session.switchOrganization`.
  final String organizationId;

  /// Its name.
  final String name;

  /// When it was made.
  final DateTime? createTime;

  /// The user's roles in it.
  final List<String> roles;
}

/// A machine that the user owns: an agent, bot or executor that signs in as
/// itself.
class Machine {
  /// Decodes ward's JSON.
  Machine.fromJson(Map<String, Object?> j)
    : machineId = j['machineId'] as String? ?? '',
      kind = j['kind'] as String? ?? '',
      displayName = j['displayName'] as String? ?? '',
      organizationId = j['organizationId'] as String? ?? '',
      roles = _strings(j['roles']),
      organizationRoles = _strings(j['organizationRoles']),
      scopes = _strings(j['scopes']),
      disabled = j['disabled'] as bool? ?? false,
      keys = [for (final k in _objects(j['keys'])) MachineKey.fromJson(k)],
      createTime = wardTime(j['createTime']),
      updateTime = wardTime(j['updateTime']);

  /// Its ID: `machine_` and a UUID.
  final String machineId;

  /// What sort of machine it is, in the app's words, such as `agent`.
  final String kind;

  /// Its name.
  final String displayName;

  /// The organization it acts in, or empty.
  final String organizationId;

  /// Its roles in the app.
  final List<String> roles;

  /// Its roles in its organization.
  final List<String> organizationRoles;

  /// The scopes its tokens may carry.
  final List<String> scopes;

  /// Whether it gets no more tokens.
  final bool disabled;

  /// The keys it signs in with.
  final List<MachineKey> keys;

  /// When it was made.
  final DateTime? createTime;

  /// When it last changed.
  final DateTime? updateTime;
}

/// A public key of a [Machine].
class MachineKey {
  /// Decodes ward's JSON.
  MachineKey.fromJson(Map<String, Object?> j)
    : keyId = j['keyId'] as String? ?? '',
      algorithm = j['algorithm'] as String? ?? '',
      name = j['name'] as String? ?? '',
      createTime = wardTime(j['createTime']),
      expireTime = wardTime(j['expireTime']),
      lastUseTime = wardTime(j['lastUseTime']);

  /// The key's ID, its JWK thumbprint.
  final String keyId;

  /// `ES256`, `EdDSA` or `RS256`.
  final String algorithm;

  /// Its name, such as the host that holds it.
  final String name;

  /// When it was registered.
  final DateTime? createTime;

  /// When it stops working; null for never.
  final DateTime? expireTime;

  /// When it last got a token; null before the first.
  final DateTime? lastUseTime;
}

/// The signed-in user's own account at ward: profile, ways to sign in,
/// second factor, devices, machines and its deletion. `Sail.account` is one.
///
/// Changes to how the user signs in ask for the password again; for an
/// account without one, leave it empty, and ward takes the change within 10
/// minutes of signing in, and fails with `REAUTHENTICATION_REQUIRED` later:
/// have the user sign in again then. A wrong password is
/// `INVALID_PASSWORD`.
class AccountClient {
  /// Creates a client of ward at [baseUrl] for the user whose tokens [token]
  /// gives, in the app [appId].
  AccountClient({
    required this.baseUrl,
    required this.appId,
    required TokenSource token,
    Reauthenticate? reauthenticate,
    http.Client? httpClient,
    String? language,
    ClientInfo? client,
    Upgrades? upgrades,
  }) : _http = ServiceHttp(
         baseUrl: baseUrl,
         client: httpClient ?? wardHttpClient(),
         token: token,
         reauthenticate: reauthenticate,
         language: language,
         info: client,
         upgrades: upgrades,
       );

  /// ward's address.
  final Uri baseUrl;

  /// The app the user signed in to.
  final String appId;

  final ServiceHttp _http;

  Future<Map<String, Object?>> _get(String path, [Map<String, String> query = const {}]) =>
      _http.json('GET', path, query: query, headers: {'X-Ward-App': appId});

  Future<Map<String, Object?>> _post(String path, [Map<String, Object?> body = const {}]) =>
      _http.json('POST', path, headers: {'X-Ward-App': appId}, body: body);

  // Profile.

  /// Returns the user.
  Future<WardUser> getProfile() async => WardUser.fromJson(await _get('/v1/me'));

  /// Changes the display name; empty clears it.
  Future<WardUser> updateProfile({required String displayName}) async =>
      WardUser.fromJson(await _post('/v1/me:update', {'displayName': displayName}));

  /// Sets the username the user signs in with. Fails with `USERNAME_TAKEN`.
  Future<WardUser> setUsername(String username, {String password = ''}) async => WardUser.fromJson(
    await _post('/v1/me:setUsername', {'username': username, 'password': password}),
  );

  /// Replaces the password and ends the user's other sessions.
  Future<void> changePassword(String currentPassword, String newPassword) => _post(
    '/v1/me:changePassword',
    {'currentPassword': currentPassword, 'newPassword': newPassword},
  );

  /// Mails a link to the new address, which becomes the account's once its
  /// token reaches [WardClient.confirmEmailChange]. ward answers the same
  /// when the address has an account.
  Future<void> changeEmail(String newEmail, {String password = ''}) =>
      _post('/v1/me:changeEmail', {'newEmail': newEmail, 'password': password});

  /// Texts a code to a new phone number, with its country code, for
  /// [confirmPhoneChange].
  Future<SentCode> changePhone(String phone, {String password = ''}) async {
    final j = await _post('/v1/me:changePhone', {'phone': phone, 'password': password});
    return SentCode(j['challengeId'] as String? ?? '', wardTime(j['expireTime']));
  }

  /// Gives the account the number that the code was texted to. Fails with
  /// `PHONE_TAKEN` and `INVALID_CODE`.
  Future<WardUser> confirmPhoneChange(String challengeId, String code) async => WardUser.fromJson(
    await _post('/v1/me:confirmPhoneChange', {'challengeId': challengeId, 'code': code}),
  );

  /// Deletes the account with its sessions, for good.
  ///
  /// Use `Sail.deleteAccount` instead: it first asks about subscriptions that
  /// go on being charged, and then forgets what the device has. After this
  /// call alone, do both yourself.
  Future<void> deleteAccount({String password = ''}) =>
      _post('/v1/me:delete', {'password': password});

  // Second factor.

  /// Tells what second factor the account has.
  Future<Factors> getFactors() async {
    final j = await _get('/v1/me/factors');
    return Factors(
      totp: j['totp'] as bool? ?? false,
      recoveryCodesLeft: (j['recoveryCodesLeft'] as num?)?.toInt() ?? 0,
    );
  }

  /// Makes a secret for an authenticator app. Signing in asks for it once
  /// [confirmTotp] took a code from the app, within 10 minutes.
  Future<TotpEnrollment> enrollTotp({String password = ''}) async {
    final j = await _post('/v1/me:enrollTotp', {'password': password});
    return TotpEnrollment(j['secret'] as String? ?? '', j['uri'] as String? ?? '');
  }

  /// Turns the second factor on with a code that the authenticator shows,
  /// ends the user's other sessions, and returns the recovery codes. Show
  /// them now: ward does not tell them again.
  Future<List<String>> confirmTotp(String code) async =>
      _strings((await _post('/v1/me:confirmTotp', {'code': code}))['codes']);

  /// Turns the second factor off.
  Future<void> disableTotp({String password = ''}) =>
      _post('/v1/me:disableTotp', {'password': password});

  /// Replaces the recovery codes, and returns the new ones as
  /// [confirmTotp] does.
  Future<List<String>> regenerateRecoveryCodes({String password = ''}) async =>
      _strings((await _post('/v1/me:regenerateRecoveryCodes', {'password': password}))['codes']);

  // Passkeys.

  /// Lists the account's passkeys, oldest first.
  Future<List<Passkey>> listPasskeys() async => [
    for (final j in _objects((await _get('/v1/me/passkeys'))['passkeys'])) Passkey.fromJson(j),
  ];

  /// Asks for a new passkey. Hand the options to the device's passkey API,
  /// and its answer to [createPasskey].
  Future<PasskeyRequest> beginPasskeyRegistration({String password = ''}) async =>
      PasskeyRequest.fromJson(
        await _post('/v1/me:beginPasskeyRegistration', {'password': password}),
      );

  /// Keeps the passkey that the device made, under a [name] the user knows
  /// it by. [credential] is the device's answer in its JSON form.
  Future<Passkey> createPasskey(
    String challengeId,
    Map<String, Object?> credential, {
    String name = '',
  }) async => Passkey.fromJson(
    await _post('/v1/me/passkeys', {
      'challengeId': challengeId,
      'credential': credential,
      if (name.isNotEmpty) 'name': name,
    }),
  );

  /// Removes a passkey, which signs in no more. Sessions it opened stay.
  Future<void> deletePasskey(String passkeyId, {String password = ''}) =>
      _post('/v1/me/passkeys/${segment(passkeyId)}:delete', {'password': password});

  // Accounts at providers.

  /// Lists the providers' accounts that sign in to this one, oldest first.
  /// Connecting another takes ward's login page: send the browser to ward's
  /// authorization endpoint with `link` set to the provider's ID.
  Future<List<LinkedIdentity>> listIdentities() async => [
    for (final j in _objects((await _get('/v1/me/identities'))['identities']))
      LinkedIdentity.fromJson(j),
  ];

  /// Disconnects a provider's account, which signs in no more. Sessions it
  /// opened stay.
  Future<void> deleteIdentity(String identityId, {String password = ''}) =>
      _post('/v1/me/identities/${segment(identityId)}:delete', {'password': password});

  // Sessions and devices.

  /// Lists the open sessions, oldest first: the devices that are signed in.
  Future<List<AccountSession>> listSessions() async => [
    for (final j in _objects((await _get('/v1/me/sessions'))['sessions']))
      AccountSession.fromJson(j),
  ];

  /// Signs one session out.
  Future<void> revokeSession(String sessionId) =>
      _post('/v1/me/sessions/${segment(sessionId)}:revoke');

  /// Signs every device out, this one included: call `Sail.signOut` after
  /// it, which forgets what the device has.
  Future<void> revokeAllSessions() => _post('/v1/me/sessions:revokeAll');

  /// Lists what happened to the account, newest first, a page at a time,
  /// with the token of the next page, empty on the last.
  Future<(List<SecurityEvent>, String nextPageToken)> listEvents({
    int pageSize = 0,
    String pageToken = '',
  }) async {
    final j = await _get('/v1/me/events', _page(pageSize, pageToken));
    return (
      [for (final e in _objects(j['events'])) SecurityEvent.fromJson(e)],
      j['nextPageToken'] as String? ?? '',
    );
  }

  /// Everything that happened to the account that ward still knows, newest
  /// first, fetching pages as needed.
  Stream<SecurityEvent> events({int pageSize = 50}) =>
      pages((token) => listEvents(pageSize: pageSize, pageToken: token), (r) => r);

  /// Registers where push notifications reach this session; see
  /// [WardClient.setPushToken].
  Future<void> setPushToken(PushProvider provider, String token, {String environment = ''}) =>
      _post('/v1/me:setPushToken', {
        'provider': provider.wire,
        'token': token,
        if (environment.isNotEmpty) 'environment': environment,
      });

  // Organizations and machines.

  /// Lists the organizations the user belongs to, any of which
  /// `Session.switchOrganization` switches to.
  Future<List<OrganizationMembership>> listOrganizations() async => [
    for (final j in _objects((await _get('/v1/me/organizations'))['organizations']))
      OrganizationMembership.fromJson(j),
  ];

  /// Lists the machines the user owns, oldest first, a page at a time, with
  /// the token of the next page, empty on the last.
  Future<(List<Machine>, String nextPageToken)> listMachines({
    int pageSize = 0,
    String pageToken = '',
  }) async {
    final j = await _get('/v1/me/machines', _page(pageSize, pageToken));
    return (
      [for (final m in _objects(j['machines'])) Machine.fromJson(m)],
      j['nextPageToken'] as String? ?? '',
    );
  }

  /// Every machine the user owns, oldest first, fetching pages as needed.
  Stream<Machine> machines({int pageSize = 50}) =>
      pages((token) => listMachines(pageSize: pageSize, pageToken: token), (r) => r);

  /// Stops a machine getting tokens. Only the app's backend enables it
  /// again.
  Future<Machine> disableMachine(String machineId) async =>
      Machine.fromJson(await _post('/v1/me/machines/${segment(machineId)}:disable'));

  /// Deletes a machine with its keys.
  Future<void> deleteMachine(String machineId) =>
      _post('/v1/me/machines/${segment(machineId)}:delete');

  /// Removes a machine's key, which signs in no more.
  Future<void> deleteMachineKey(String machineId, String keyId) =>
      _post('/v1/me/machines/${segment(machineId)}/keys/${segment(keyId)}:delete');

  /// Closes the HTTP client.
  void close() => _http.close();
}

Map<String, String> _page(int size, String token) => {
  if (size > 0) 'pageSize': '$size',
  if (token.isNotEmpty) 'pageToken': token,
};

List<Map<String, Object?>> _objects(Object? v) => [
  if (v is List<Object?>)
    for (final e in v)
      if (e is Map<String, Object?>) e,
];

List<String> _strings(Object? v) => [
  if (v is List<Object?>)
    for (final e in v)
      if (e is String) e,
];
