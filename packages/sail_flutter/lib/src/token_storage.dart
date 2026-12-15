import 'dart:convert';

import 'package:sail/sail.dart';

/// A secure key-value store, such as the Keychain or the Android Keystore.
///
/// sail_flutter depends on no plugin for it; adapt the one you use, for
/// example flutter_secure_storage:
///
/// ```dart
/// class SecureStorage implements SecureKeyValue {
///   const SecureStorage(this.storage);
///   final FlutterSecureStorage storage;
///   @override
///   Future<String?> read(String key) => storage.read(key: key);
///   @override
///   Future<void> write(String key, String value) => storage.write(key: key, value: value);
///   @override
///   Future<void> delete(String key) => storage.delete(key: key);
/// }
///
/// final sail = Sail(config, tokens: SecureTokenStore(SecureStorage(FlutterSecureStorage())));
/// ```
abstract interface class SecureKeyValue {
  /// Returns the value of [key], or null.
  Future<String?> read(String key);

  /// Sets [key] to [value].
  Future<void> write(String key, String value);

  /// Removes [key].
  Future<void> delete(String key);
}

/// A [TokenStore] that keeps the session's tokens as JSON under one key of
/// a [SecureKeyValue].
class SecureTokenStore implements TokenStore {
  /// Keeps the tokens in [storage] under [key].
  const SecureTokenStore(this.storage, {this.key = 'sail.tokens'});

  /// Where the tokens are kept.
  final SecureKeyValue storage;

  /// The key.
  final String key;

  @override
  Future<Tokens?> load() async {
    final s = await storage.read(key);
    if (s == null) return null;
    try {
      return Tokens.fromJson(jsonDecode(s) as Map<String, Object?>);
    } on FormatException {
      await storage.delete(key);
      return null;
    }
  }

  @override
  Future<void> save(Tokens tokens) => storage.write(key, jsonEncode(tokens.toJson()));

  @override
  Future<void> clear() => storage.delete(key);
}
