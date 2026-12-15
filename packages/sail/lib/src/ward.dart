import 'dart:async';

import 'package:http/http.dart' as http;

import 'connection.dart';
import 'errors.dart';
import 'http/client.dart';
import 'http_json.dart';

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
    accessTokenExpires: _time(j['accessTokenExpireTime']) ?? DateTime.now().toUtc(),
    refreshToken: j['refreshToken'] as String? ?? '',
    refreshTokenExpires: _time(j['refreshTokenExpireTime']),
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
  });

  /// Decodes ward's JSON.
  factory WardUser.fromJson(Map<String, Object?> j) => WardUser(
    userId: j['userId'] as String? ?? '',
    email: j['email'] as String? ?? '',
    username: j['username'] as String? ?? '',
    phone: j['phone'] as String? ?? '',
    displayName: j['displayName'] as String? ?? '',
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
/// Native clients get the refresh token in the body. A browser gets it as
/// ward's HttpOnly session cookie instead, which page code cannot read: in
/// a browser the default client includes credentials, so the cookie
/// travels with [login], [refresh] and [logout], and [Tokens.refreshToken]
/// is empty. ward must list the page's origin among the app's allowed
/// origins, and the page must be on the same site as ward.
class WardClient {
  /// Creates a client of [baseUrl], such as `https://auth.example.com`,
  /// for the app [appId].
  WardClient({required this.baseUrl, required this.appId, http.Client? httpClient, this.language})
    : _http = httpClient ?? wardHttpClient();

  /// ward's address.
  final Uri baseUrl;

  /// The app the client signs in to.
  final String appId;

  /// The `Accept-Language` for ward's errors and mails, such as `zh-CN`.
  final String? language;

  final http.Client _http;

  Map<String, String> _headers([String? accessToken]) => {
    'X-Ward-App': appId,
    'Accept-Language': ?language,
    if (accessToken != null) 'Authorization': 'Bearer $accessToken',
  };

  Future<Map<String, Object?>> _post(String path, Object body, [String? accessToken]) =>
      callJson(_http, 'POST', baseUrl.resolve(path), headers: _headers(accessToken), body: body);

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
  Future<Tokens> login(String identifier, String password, {Device? device}) async => _tokens(
    await _post('/v1/sessions:login', {
      'identifier': identifier,
      'password': password,
      if (device != null) 'device': device.toJson(),
    }),
  );

  /// Mails or texts a one-time code for [signInWithCode].
  Future<SentCode> sendCode(String identifier) async {
    final j = await _post('/v1/sessions:sendCode', {'identifier': identifier});
    return SentCode(j['challengeId'] as String? ?? '', _time(j['expireTime']));
  }

  /// Signs in with a code that [sendCode] sent.
  Future<Tokens> signInWithCode(String challengeId, String code, {Device? device}) async => _tokens(
    await _post('/v1/sessions:signInWithCode', {
      'challengeId': challengeId,
      'code': code,
      if (device != null) 'device': device.toJson(),
    }),
  );

  /// Finishes a sign-in that asked for a second factor.
  Future<Tokens> verifyFactor(String challengeId, String code) async =>
      _tokens(await _post('/v1/sessions:verifyFactor', {'challengeId': challengeId, 'code': code}));

  /// Exchanges a refresh token for new tokens. Each works once. An empty
  /// [refreshToken] lets a browser's session cookie stand for it.
  Future<Tokens> refresh(String refreshToken) async => _tokens(
    await _post('/v1/sessions:refresh', {
      if (refreshToken.isNotEmpty) 'refreshToken': refreshToken,
    }),
  );

  /// Ends the session of a refresh token, or of a browser's session cookie
  /// when [refreshToken] is empty.
  Future<void> logout(String refreshToken) =>
      _post('/v1/sessions:logout', {if (refreshToken.isNotEmpty) 'refreshToken': refreshToken});

  /// Returns the signed-in user.
  Future<WardUser> me(String accessToken) async => WardUser.fromJson(
    await callJson(_http, 'GET', baseUrl.resolve('/v1/me'), headers: _headers(accessToken)),
  );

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
      ], _time(f['expireTime']));
    }
    final t = Tokens.fromJson(j);
    if (t.accessToken.isEmpty) {
      throw const SailException('INTERNAL', 'ward returned no access token');
    }
    return t;
  }
}

DateTime? _time(Object? v) => v is String && v.isNotEmpty ? DateTime.parse(v).toUtc() : null;
