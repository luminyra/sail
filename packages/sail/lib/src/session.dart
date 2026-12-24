import 'dart:async';
import 'dart:convert';

import 'connection.dart';
import 'errors.dart';
import 'http/client.dart';
import 'ward.dart';

/// Keeps a session's tokens across restarts. On Flutter, back it with the
/// platform's secure storage; see sail_flutter.
abstract interface class TokenStore {
  /// Returns the saved tokens, or null.
  Future<Tokens?> load();

  /// Saves tokens, replacing what was saved.
  Future<void> save(Tokens tokens);

  /// Forgets the tokens.
  Future<void> clear();
}

/// A [TokenStore] in memory, which forgets on restart.
class MemoryTokenStore implements TokenStore {
  Tokens? _tokens;

  @override
  Future<Tokens?> load() async => _tokens;

  @override
  Future<void> save(Tokens tokens) async => _tokens = tokens;

  @override
  Future<void> clear() async => _tokens = null;
}

/// A signed-in user's session: hands out access tokens, refreshing them
/// with ward shortly before they expire, one refresh at a time.
class Session {
  /// Creates a session of [ward] whose tokens [store] keeps.
  Session(this.ward, {TokenStore? store, this.refreshBefore = const Duration(seconds: 90)})
    : store = store ?? MemoryTokenStore();

  /// The ward client of the app.
  final WardClient ward;

  /// Where the tokens are kept.
  final TokenStore store;

  /// How long before expiry a token counts as expiring.
  final Duration refreshBefore;

  Tokens? _tokens;
  Future<Tokens>? _refreshing;
  final _signedOut = StreamController<SailException>.broadcast();

  /// Fires when ward refuses the refresh token: the user must sign in again.
  Stream<SailException> get signedOut => _signedOut.stream;

  /// The current tokens, after [restore] or a sign-in.
  Tokens? get tokens => _tokens;

  /// Whether a user is signed in.
  bool get isSignedIn => _tokens != null;

  /// Loads saved tokens, returning whether there were any.
  Future<bool> restore() async {
    _tokens = await store.load();
    return _tokens != null;
  }

  /// Restores the session: from saved tokens, or, in a browser, from ward's
  /// session cookie, which outlives the page. Returns whether a user is
  /// signed in.
  Future<bool> resume() async {
    if (await restore()) return true;
    if (!inBrowser) return false;
    try {
      await start(await ward.refresh(''));
      return true;
    } on SailException catch (e) {
      if (e.status == 401 || e.status == 400) return false;
      rethrow;
    }
  }

  /// Starts the session with tokens from a sign-in.
  Future<void> start(Tokens tokens) async {
    _tokens = tokens;
    await store.save(tokens);
  }

  /// Signs in with a password; see [WardClient.login].
  Future<void> login(String identifier, String password, {Device? device}) async =>
      start(await ward.login(identifier, password, device: device));

  /// Returns a valid access token, refreshing first when it expires within
  /// [refreshBefore]. Usable as a [TokenSource].
  Future<AccessToken> accessToken() async {
    final t = _tokens;
    if (t == null) throw const SailException('UNAUTHENTICATED', 'Not signed in.');
    if (t.accessTokenExpires.difference(DateTime.now()) > refreshBefore) return t.access;
    return (await refresh()).access;
  }

  /// Refreshes the tokens now. Concurrent callers share one refresh.
  Future<Tokens> refresh() => _refreshing ??= _refresh().whenComplete(() => _refreshing = null);

  /// Switches the session to an organization the user belongs to, whose ID
  /// and roles the next access tokens carry, or out of any with an empty
  /// [organizationId]. `AccountClient.listOrganizations` has them. Fails with
  /// `NOT_A_MEMBER`, and the session goes on as it was.
  ///
  /// A connection to pier keeps the identity it was opened with until its
  /// next refresh: call `PierConnection.refreshToken` to make that now.
  Future<Tokens> switchOrganization(String organizationId) async {
    // One refresh at a time: each refresh token works once.
    while (_refreshing != null) {
      try {
        await _refreshing;
      } on Object {
        // Its caller hears of it; this one finds out below.
      }
    }
    return _refreshing = _refresh(organizationId).whenComplete(() => _refreshing = null);
  }

  Future<Tokens> _refresh([String? organizationId]) async {
    final t = _tokens;
    if (t == null) throw const SailException('UNAUTHENTICATED', 'Not signed in.');
    try {
      final next = await ward.refresh(t.refreshToken, organizationId: organizationId);
      await start(next);
      return next;
    } on SailException catch (e) {
      if (e.status == 401) {
        _tokens = null;
        await store.clear();
        _signedOut.add(e);
      }
      rethrow;
    }
  }

  /// Signs out with ward and forgets the tokens.
  Future<void> logout() async {
    final t = _tokens;
    _tokens = null;
    await store.clear();
    // A browser's refresh token is ward's cookie, which logout clears.
    if (t != null && (t.refreshToken.isNotEmpty || inBrowser)) {
      try {
        await ward.logout(t.refreshToken);
      } on Object {
        // The session ends with its tokens anyway.
      }
    }
  }
}

/// Returns the `sub` claim of a JWT without verifying it, or null.
String? subjectOf(String jwt) {
  final parts = jwt.split('.');
  if (parts.length != 3) return null;
  try {
    final claims = jsonDecode(utf8.decode(base64Url.decode(base64Url.normalize(parts[1]))));
    return claims is Map<String, Object?> ? claims['sub'] as String? : null;
  } on FormatException {
    return null;
  }
}
