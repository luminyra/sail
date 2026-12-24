import 'http/client.dart';
import 'ward.dart';

/// The services that sail speaks to, for settings that differ between them.
enum SailService {
  /// Accounts and sessions.
  ward,

  /// The connection that frames travel over.
  pier,

  /// Conversations and messages.
  lark,

  /// Payments, credit and subscriptions.
  till,

  /// The inbox of notifications.
  bell,

  /// Feature flags and events.
  mast,

  /// Files.
  crate,

  /// Posts, comments and reactions.
  murmur,
}

/// What an app tells the gateway of itself: the platform it runs on and its
/// version. quay's client policies decide by them whether the app may still
/// call, and tell it of updates; see `Sail.upgrades`.
///
/// Over HTTP they travel in headers. A page cannot set headers on a
/// WebSocket, so for pier they travel in the address's query, which quay
/// reads in handshakes, on every platform.
class ClientInfo {
  /// Names the app's [platform], such as `ios`, and [version], such as
  /// `2.6.0` or `2.6.0+431`. The other arguments are for a gateway whose
  /// policy sets names of its own.
  const ClientInfo({
    required this.platform,
    required this.version,
    this.platformHeader = 'X-Client-Platform',
    this.versionHeader = 'X-Client-Version',
    this.platformQuery = 'client_platform',
    this.versionQuery = 'client_version',
  });

  /// The platform and app version of [device].
  ClientInfo.of(Device device) : this(platform: device.platform, version: device.appVersion);

  /// The platform, as the gateway's policy lists it.
  final String platform;

  /// The app's version, by Semantic Versioning, with an optional build
  /// number after a `+`.
  final String version;

  /// The request header of [platform].
  final String platformHeader;

  /// The request header of [version].
  final String versionHeader;

  /// The query parameter of [platform] in a WebSocket handshake.
  final String platformQuery;

  /// The query parameter of [version] in a WebSocket handshake.
  final String versionQuery;

  /// The services that hear of the client unless `SailConfig.clientHeaders`
  /// says otherwise: all, but in a browser neither ward nor mast. Both
  /// answer cross-origin requests themselves, and refuse a page's request
  /// with headers that they do not list, as they do not list these yet.
  static const Set<SailService> defaultServices = inBrowser
      ? {
          SailService.pier,
          SailService.lark,
          SailService.till,
          SailService.bell,
          SailService.crate,
          SailService.murmur,
        }
      : {
          SailService.ward,
          SailService.pier,
          SailService.lark,
          SailService.till,
          SailService.bell,
          SailService.mast,
          SailService.crate,
          SailService.murmur,
        };

  /// The headers of an HTTP request.
  Map<String, String> get headers => {
    if (platform.isNotEmpty) platformHeader: platform,
    if (version.isNotEmpty) versionHeader: version,
  };

  /// [uri] with the query parameters of a WebSocket handshake.
  Uri handshake(Uri uri) => uri.replace(
    queryParameters: {
      ...uri.queryParametersAll,
      if (platform.isNotEmpty) platformQuery: platform,
      if (version.isNotEmpty) versionQuery: version,
    },
  );
}
