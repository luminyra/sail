import 'dart:async';

import 'errors.dart';

/// What the gateway says of the app's own version, by its client policy.
sealed class Upgrade {
  const Upgrade({this.recommendedVersion = '', this.url});

  /// The version to upgrade to, when the gateway names one.
  final String recommendedVersion;

  /// Where to get it, such as the app's page in a store.
  final Uri? url;
}

/// The gateway refuses this version of the app, and will until the user
/// upgrades: every call it covers fails with [UpgradeRequiredException],
/// and a connection to pier stops as [Outdated].
final class UpgradeRequired extends Upgrade {
  /// Creates the notice.
  const UpgradeRequired({
    required this.reason,
    this.message = '',
    this.platform = '',
    this.minimumVersion = '',
    super.recommendedVersion,
    super.url,
  });

  /// `CLIENT_OUTDATED`; `CLIENT_VERSION_REQUIRED` when the app named no
  /// platform or no version that the gateway can read; or
  /// `CLIENT_PLATFORM_UNSUPPORTED`.
  final String reason;

  /// The gateway's text for the user, in the language asked for.
  final String message;

  /// The platform as the gateway knows it, or empty.
  final String platform;

  /// The oldest version admitted, when the gateway names it.
  final String minimumVersion;

  /// Reads the notice of an error, or returns null for one that is no
  /// client policy's. It goes by the reason: 426 has other uses.
  static UpgradeRequired? of(SailException e) {
    if (!const {
      'CLIENT_OUTDATED',
      'CLIENT_VERSION_REQUIRED',
      'CLIENT_PLATFORM_UNSUPPORTED',
    }.contains(e.code)) {
      return null;
    }
    final m = e.metadata;
    return UpgradeRequired(
      reason: e.code,
      message: e.message,
      platform: m['platform'] ?? '',
      minimumVersion: m['minimumVersion'] ?? '',
      recommendedVersion: m['recommendedVersion'] ?? '',
      url: _url(m['upgradeUrl']),
    );
  }

  @override
  String toString() => 'UpgradeRequired($reason, minimum $minimumVersion, $url)';
}

/// The gateway still serves this version of the app, but there is a newer
/// one.
final class UpgradeRecommended extends Upgrade {
  /// Creates the notice.
  const UpgradeRecommended({super.recommendedVersion, super.url});

  /// Reads the headers of a response, their names in lower case, or returns
  /// null when they tell of no update.
  static UpgradeRecommended? of(Map<String, String> headers) {
    final version = headers['x-client-update-available'] ?? '';
    if (version.isEmpty) return null;
    return UpgradeRecommended(
      recommendedVersion: version,
      url: _url(headers['x-client-upgrade-url']),
    );
  }

  @override
  String toString() => 'UpgradeRecommended($recommendedVersion, $url)';
}

/// Only web addresses: the app opens it.
Uri? _url(String? s) {
  final u = s == null ? null : Uri.tryParse(s);
  return u != null && (u.isScheme('https') || u.isScheme('http')) ? u : null;
}

/// Thrown for a call that the gateway refused because the app is too old.
/// Retrying does not help: the user must upgrade.
class UpgradeRequiredException extends SailException {
  /// Wraps the notice that [e] carries.
  UpgradeRequiredException(this.upgrade, SailException e)
    : super.response(
        e.code,
        e.message,
        e.status,
        domain: e.domain,
        metadata: e.metadata,
        retryAfter: e.retryAfter,
      );

  /// What the gateway said.
  final UpgradeRequired upgrade;
}

/// Collects what the gateway says of the app's version over every client of
/// a `Sail`, and tells each thing once, however many responses repeat it.
///
/// ```dart
/// sail.upgrades.notices.listen((u) => switch (u) {
///   UpgradeRequired(:final message, :final url) => showBlockingPage(message, url),
///   UpgradeRecommended(:final recommendedVersion, :final url) => offerUpdate(recommendedVersion, url),
/// });
/// ```
///
/// "Once" is once per run of the app: to offer an update once across
/// restarts, remember its [Upgrade.recommendedVersion].
class Upgrades {
  final _notices = StreamController<Upgrade>.broadcast();
  final _told = <String>{};

  /// Required or recommended upgrades, each told once. Listen before the
  /// first call; [required] and [recommended] have what was told before.
  Stream<Upgrade> get notices => _notices.stream;

  /// The upgrade the gateway last demanded, or null.
  UpgradeRequired? get required => _required;
  UpgradeRequired? _required;

  /// The update the gateway last offered, or null.
  UpgradeRecommended? get recommended => _recommended;
  UpgradeRecommended? _recommended;

  /// Takes note of what a response said.
  void report(Upgrade upgrade) {
    final String key;
    switch (upgrade) {
      case UpgradeRequired():
        _required = upgrade;
        key = 'required/${upgrade.reason}/${upgrade.minimumVersion}';
      case UpgradeRecommended():
        _recommended = upgrade;
        key = 'recommended/${upgrade.recommendedVersion}';
    }
    if (_told.add(key)) _notices.add(upgrade);
  }
}
