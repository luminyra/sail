import 'dart:async';

import 'package:http/http.dart' as http;

import 'client_info.dart';
import 'connection.dart';
import 'errors.dart';
import 'http/client.dart';
import 'service_http.dart';
import 'upgrades.dart';

/// What a client tells ward about its device when it signs in. Access
/// tokens carry [deviceId] and [platform], which pier keys connections by.
class Device {
  /// Creates a description; every field is optional.
  const Device({
    this.deviceId = '',
    this.platform = '',
    this.name = '',
    this.model = '',
    this.appVersion = '',
  });

  /// A stable ID generated once per installation, such as a UUID.
  final String deviceId;

  /// `ios`, `android`, `macos`, `windows`, `web` or `other`.
  final String platform;

  /// A name the user recognizes, such as "Ada's iPhone".
  final String name;

  /// The hardware model, such as `iPhone16,2`.
  final String model;

  /// The version of the client app.
  final String appVersion;

  /// The JSON ward takes.
  Map<String, Object?> toJson() => {
    if (deviceId.isNotEmpty) 'deviceId': deviceId,
    if (platform.isNotEmpty) 'platform': platform,
    if (name.isNotEmpty) 'name': name,
    if (model.isNotEmpty) 'model': model,
    if (appVersion.isNotEmpty) 'appVersion': appVersion,
  };
}

/// A signed-in session's tokens.
class Tokens {
  /// Creates tokens.
  const Tokens({
    required this.accessToken,
    required this.accessTokenExpires,
    required this.refreshToken,
    this.refreshTokenExpires,
  });

  /// Decodes ward's JSON.
  factory Tokens.fromJson(Map<String, Object?> j) => Tokens(
    accessToken: j['accessToken'] as String? ?? '',
    accessTokenExpires: wardTime(j['accessTokenExpireTime']) ?? DateTime.now().toUtc(),
    refreshToken: j['refreshToken'] as String? ?? '',
    refreshTokenExpires: wardTime(j['refreshTokenExpireTime']),
  );

  /// The JWT for the app's APIs, pier and lark.
  final String accessToken;

  /// When [accessToken] expires.
  final DateTime accessTokenExpires;

  /// Exchanges for new tokens once.
  final String refreshToken;

  /// When [refreshToken] expires, if ward said.
  final DateTime? refreshTokenExpires;

  /// The access token with its expiry.
  AccessToken get access => AccessToken(accessToken, accessTokenExpires);

  /// The JSON form, for a [TokenStore].
  Map<String, Object?> toJson() => {
    'accessToken': accessToken,
    'accessTokenExpireTime': accessTokenExpires.toUtc().toIso8601String(),
    'refreshToken': refreshToken,
    if (refreshTokenExpires != null)
      'refreshTokenExpireTime': refreshTokenExpires!.toUtc().toIso8601String(),
  };
}

/// A sign-in that waits for a second factor; finish it with
/// [WardClient.verifyFactor].
class SecondFactorRequired implements Exception {
  /// Creates the challenge.
  const SecondFactorRequired(this.challengeId, this.methods, this.expires);

  /// Send it back with the code.
  final String challengeId;

  /// `totp` and `recovery_code`.
  final List<String> methods;

  /// When the sign-in gives up.
  final DateTime? expires;

  @override
  String toString() => 'SecondFactorRequired($methods)';
}

/// A one-time code on its way.
class SentCode {
  /// Creates the description.
  const SentCode(this.challengeId, this.expires);

  /// Send it back with the code.
  final String challengeId;

  /// When the code expires.
  final DateTime? expires;
}

/// A ward user, as `GET /v1/me` returns them.
class WardUser {
  /// Creates a user.
  const WardUser({
    required this.userId,
    this.email = '',
    this.username = '',
    this.phone = '',
    this.displayName = '',
    this.emailVerified = false,
    this.phoneVerified = false,
    this.createTime,
  });

  /// Decodes ward's JSON.
  factory WardUser.fromJson(Map<String, Object?> j) => WardUser(
    userId: j['userId'] as String? ?? '',
    email: j['email'] as String? ?? '',
    username: j['username'] as String? ?? '',
    phone: j['phone'] as String? ?? '',
    displayName: j['displayName'] as String? ?? '',
    emailVerified: j['emailVerified'] as bool? ?? false,
    phoneVerified: j['phoneVerified'] as bool? ?? false,
    createTime: wardTime(j['createTime']),
  );

  /// The user's ID, which lark and pier use.
  final String userId;

  /// The email address, if any.
  final String email;

  /// The username, if any.
  final String username;

  /// The phone number, if any.
  final String phone;

  /// The display name, if any.
  final String displayName;

  /// Whether the user proved that [email] is theirs.
  final bool emailVerified;

  /// Whether the user proved that [phone] is theirs.
  final bool phoneVerified;

  /// When the account was made.
  final DateTime? createTime;
}

/// What a platform's passkey API is to be asked, for signing in or for a new
/// passkey. sail does not call that API: hand [options] to it as JSON, such
/// as to `navigator.credentials` in a browser, to Credential Manager on
/// Android or to a Flutter plugin, and send its answer back with
/// [challengeId] within five minutes. Each challenge takes one answer.
class PasskeyRequest {
  /// Creates a request.
  const PasskeyRequest(this.challengeId, this.options, this.expires);

  /// Decodes ward's JSON.
  factory PasskeyRequest.fromJson(Map<String, Object?> j) => PasskeyRequest(
    j['challengeId'] as String? ?? '',
    j['options'] as Map<String, Object?>? ?? const {},
    wardTime(j['expireTime']),
  );

  /// Send it back with the device's answer.
  final String challengeId;

  /// The WebAuthn options in their JSON form.
  final Map<String, Object?> options;

  /// When ward stops taking an answer.
  final DateTime? expires;
}

/// A push service that ward keeps a token of per session.
enum PushProvider {
  /// Apple Push Notification service.
  apns('apns'),

  /// APNs PushKit (VoIP) token.
  apnsVoip('apns_voip'),

  /// Firebase Cloud Messaging.
  fcm('fcm'),

  /// Windows Push Notification Services.
  wns('wns');

  const PushProvider(this.wire);

  /// ward's name of the provider.
  final String wire;
}

/// Calls ward's HTTP/JSON API as a native or browser client of one app.
///
/// ward hands out the refresh token as an HttpOnly session cookie. Page code
/// cannot read it: in a browser the default client includes credentials, so
/// the cookie travels with [login], [refresh] and [logout], and
/// [Tokens.refreshToken] is empty. ward must list the page's origin among
/// the app's allowed origins, and the page must be on the same site as ward.
/// Elsewhere sail takes the token from the cookie into
/// [Tokens.refreshToken], for a `TokenStore` to keep.
///
/// These are the calls that need no signed-in user; `AccountClient` has the
/// signed-in user's own account.
class WardClient {
  /// Creates a client of [baseUrl], such as `https://auth.example.com`,
  /// for the app [appId].
  ///
  /// [client] names the app's platform and version to a gateway in front of
  /// ward. Leave it out in a browser: ward answers cross-origin requests
  /// itself and refuses a page's request with headers it does not list.
  WardClient({
    required this.baseUrl,
    required this.appId,
    http.Client? httpClient,
    this.language,
    ClientInfo? client,
    Upgrades? upgrades,
  }) : _http = ServiceHttp(
         baseUrl: baseUrl,
         client: httpClient ?? wardHttpClient(),
         language: language,
         info: client,
         upgrades: upgrades,
       );

  /// ward's address. Its path, such as a gateway's `/ward`, stays in front
  /// of every call.
  final Uri baseUrl;

  /// The app the client signs in to.
  final String appId;

  /// The `Accept-Language` for ward's errors and mails, such as `zh-CN`.
  final String? language;

  final ServiceHttp _http;

  Future<Map<String, Object?>> _post(String path, Object body, [String? accessToken]) =>
      _http.json('POST', path, headers: _headers(accessToken), body: body);

  /// Calls a method that starts or renews a session.
  ///
  /// ward's HTTP API gives the refresh token of a client that names an app
  /// in an HttpOnly cookie, whatever the client is. A browser keeps it and
  /// shows it to nobody; elsewhere sail takes it from there, and names it in
  /// the next call.
  Future<Tokens> _session(String path, Map<String, Object?> body) async {
    final res = await _http.send('POST', path, headers: _headers(), body: body);
    final json = _http.decode(res);
    final cookie = _refreshCookie.firstMatch(res.headers['set-cookie'] ?? '')?[1];
    return _tokens({'refreshToken': ?cookie, ...json});
  }

  static final _refreshCookie = RegExp(r'(?:^|[,;\s])__Host-ward_rt_[^=;,\s]+=([^;,\s]+)');

  Map<String, String> _headers([String? accessToken]) => {
    'X-Ward-App': appId,
    if (accessToken != null) 'Authorization': 'Bearer $accessToken',
  };

  /// Signs up with an email address or a username and a password. ward
  /// answers the same whether or not an address is taken.
  Future<void> register({
    String? email,
    String? username,
    required String password,
    String? displayName,
  }) => _post('/v1/users:register', {
    'email': ?email,
    'username': ?username,
    'password': password,
    'displayName': ?displayName,
  });

  /// Signs in with an email address, username or phone number and a
  /// password. Throws [SecondFactorRequired] for accounts with a second
  /// factor.
  Future<Tokens> login(String identifier, String password, {Device? device}) => _session(
    '/v1/sessions:login',
    {'identifier': identifier, 'password': password, if (device != null) 'device': device.toJson()},
  );

  /// Mails or texts a one-time code for [signInWithCode].
  Future<SentCode> sendCode(String identifier) async {
    final j = await _post('/v1/sessions:sendCode', {'identifier': identifier});
    return SentCode(j['challengeId'] as String? ?? '', wardTime(j['expireTime']));
  }

  /// Signs in with a code that [sendCode] sent.
  Future<Tokens> signInWithCode(String challengeId, String code, {Device? device}) => _session(
    '/v1/sessions:signInWithCode',
    {'challengeId': challengeId, 'code': code, if (device != null) 'device': device.toJson()},
  );

  /// Finishes a sign-in that asked for a second factor.
  Future<Tokens> verifyFactor(String challengeId, String code) =>
      _session('/v1/sessions:verifyFactor', {'challengeId': challengeId, 'code': code});

  /// Asks for a passkey of the app, without saying whose. Hand the options
  /// to the device's passkey API and its answer to [signInWithPasskey].
  Future<PasskeyRequest> beginPasskey() async =>
      PasskeyRequest.fromJson(await _post('/v1/sessions:beginPasskey', const <String, Object?>{}));

  /// Signs in the account whose passkey the device used: [credential] is
  /// the device's answer in its JSON form. No second factor is asked for.
  Future<Tokens> signInWithPasskey(
    String challengeId,
    Map<String, Object?> credential, {
    Device? device,
  }) => _session('/v1/sessions:signInWithPasskey', {
    'challengeId': challengeId,
    'credential': credential,
    if (device != null) 'device': device.toJson(),
  });

  /// Proves an email address with the token of the link that ward mailed.
  Future<void> verifyEmail(String token) => _post('/v1/users:verifyEmail', {'token': token});

  /// Mails a new link to an address that is not proven yet. ward answers the
  /// same for every address.
  Future<void> resendVerificationEmail(String email) =>
      _post('/v1/users:resendVerificationEmail', {'email': email});

  /// Mails a link to reset a forgotten password. ward answers the same for
  /// every address.
  Future<void> requestPasswordReset(String email) =>
      _post('/v1/users:requestPasswordReset', {'email': email});

  /// Sets a new password with the token of the link that ward mailed, and
  /// ends every session of the user.
  Future<void> resetPassword(String token, String password) =>
      _post('/v1/users:resetPassword', {'token': token, 'password': password});

  /// Moves an account to its new address with the token of the link that
  /// ward mailed after `AccountClient.changeEmail`.
  Future<void> confirmEmailChange(String token) =>
      _post('/v1/users:confirmEmailChange', {'token': token});

  /// Exchanges a refresh token for new tokens. Each works once. An empty
  /// [refreshToken] lets a browser's session cookie stand for it.
  ///
  /// [organizationId] switches the session to an organization of the user,
  /// or, when empty, out of any; null keeps it. It fails with
  /// `NOT_A_MEMBER`, and the refresh token stays usable.
  Future<Tokens> refresh(String refreshToken, {String? organizationId}) => _session(
    '/v1/sessions:refresh',
    {if (refreshToken.isNotEmpty) 'refreshToken': refreshToken, 'organizationId': ?organizationId},
  );

  /// Ends the session of a refresh token, or of a browser's session cookie
  /// when [refreshToken] is empty.
  Future<void> logout(String refreshToken) =>
      _post('/v1/sessions:logout', {if (refreshToken.isNotEmpty) 'refreshToken': refreshToken});

  /// Returns the signed-in user.
  Future<WardUser> me(String accessToken) async =>
      WardUser.fromJson(await _http.json('GET', '/v1/me', headers: _headers(accessToken)));

  /// Registers where push notifications reach this session. An empty
  /// [token] clears the provider's. [environment] is `sandbox` or
  /// `production` for APNs and empty otherwise.
  Future<void> setPushToken(
    String accessToken,
    PushProvider provider,
    String token, {
    String environment = '',
  }) => _post('/v1/me:setPushToken', {
    'provider': provider.wire,
    'token': token,
    if (environment.isNotEmpty) 'environment': environment,
  }, accessToken);

  /// Closes the HTTP client.
  void close() => _http.close();

  Tokens _tokens(Map<String, Object?> j) {
    if (j['secondFactor'] case final Map<String, Object?> f) {
      throw SecondFactorRequired(f['challengeId'] as String? ?? '', [
        for (final m in f['methods'] as List<Object?>? ?? const []) m as String,
      ], wardTime(f['expireTime']));
    }
    final t = Tokens.fromJson(j);
    if (t.accessToken.isEmpty) {
      throw const SailException('INTERNAL', 'ward returned no access token');
    }
    return t;
  }
}

/// Reads a timestamp of ward's JSON, null for none.
DateTime? wardTime(Object? v) => v is String && v.isNotEmpty ? DateTime.parse(v).toUtc() : null;
