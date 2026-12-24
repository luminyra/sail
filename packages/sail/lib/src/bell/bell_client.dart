import 'package:http/http.dart' as http;
import 'package:protobuf/protobuf.dart';
import 'package:protobuf/well_known_types/google/protobuf/timestamp.pb.dart';

import '../client_info.dart';
import '../connection.dart';
import '../proto/bell/v1/bell.pb.dart';
import '../proto/bell/v1/resources.pb.dart';
import '../service_http.dart';
import '../upgrades.dart';
import '../watch.dart';

/// bell's inbox for a signed-in user: the notifications that the app's
/// backends sent them, how many are unread, and what they want to be told
/// of, how and when.
///
/// bell does not push to connected devices, so [watchInbox] and
/// [watchUnreadCount] ask: when pier connects, on [refetch] and every
/// [pollInterval]. Marking read through this client tells them at once.
class BellClient {
  /// Creates a client of bell at [baseUrl], such as
  /// `https://api.example.com/bell`, that authenticates with the access
  /// tokens of [token]. [connection] tells the watches when the device was
  /// offline.
  BellClient({
    required this.baseUrl,
    required TokenSource token,
    Reauthenticate? reauthenticate,
    this.connection,
    this.pollInterval = const Duration(minutes: 1),
    http.Client? httpClient,
    String? language,
    ClientInfo? client,
    Upgrades? upgrades,
  }) : _http = ServiceHttp(
         baseUrl: baseUrl,
         client: httpClient ?? http.Client(),
         token: token,
         reauthenticate: reauthenticate,
         language: language,
         info: client,
         upgrades: upgrades,
       );

  /// bell's HTTP address.
  final Uri baseUrl;

  /// pier, when the client has a socket.
  final PierConnection? connection;

  /// How often a watch asks bell.
  final Duration pollInterval;

  final ServiceHttp _http;
  final _watches = Watches();

  Future<T> _call<T extends GeneratedMessage>(
    String method,
    String path,
    GeneratedMessage req,
    T res,
  ) => _http.call(method, path, req, res);

  /// Lists the user's inbox, newest first, a page at a time, with the
  /// unread count.
  Future<ListInboxResponse> listInbox({
    int pageSize = 0,
    String pageToken = '',
    bool unreadOnly = false,
  }) => _call(
    'GET',
    '/v1/inbox',
    ListInboxRequest(
      pageSize: pageSize == 0 ? null : pageSize,
      pageToken: pageToken.isEmpty ? null : pageToken,
      unreadOnly: unreadOnly ? true : null,
    ),
    ListInboxResponse(),
  );

  /// The user's whole inbox, newest first, fetching pages as needed.
  Stream<InboxItem> inbox({bool unreadOnly = false, int pageSize = 50}) => pages(
    (token) => listInbox(pageSize: pageSize, pageToken: token, unreadOnly: unreadOnly),
    (r) => (r.items, r.nextPageToken),
  );

  /// Counts the unread items, for a badge.
  Future<int> getUnreadCount() async => (await _call(
    'GET',
    '/v1/inbox:unreadCount',
    GetUnreadCountRequest(),
    GetUnreadCountResponse(),
  )).unreadCount.toInt();

  /// Marks items read and returns how many are left unread. IDs of no item
  /// of the user's are ignored.
  Future<int> markRead(Iterable<String> ids) async =>
      _marked(await _call('POST', '/v1/inbox:markRead', _ids(ids), GetUnreadCountResponse()));

  static MarkReadRequest _ids(Iterable<String> ids) => MarkReadRequest(ids: ids);

  /// Marks every item read, or those created up to [before]: give the
  /// newest one the user has seen, so that what arrives meanwhile stays
  /// unread. Returns how many are left.
  Future<int> markAllRead({DateTime? before}) async => _marked(
    await _call(
      'POST',
      '/v1/inbox:markAllRead',
      MarkAllReadRequest(before: before == null ? null : Timestamp.fromDateTime(before.toUtc())),
      GetUnreadCountResponse(),
    ),
  );

  int _marked(GetUnreadCountResponse r) {
    _watches.refetch();
    return r.unreadCount.toInt();
  }

  /// Returns what the user chose about their notifications, empty until
  /// they choose.
  Future<Preferences> getPreferences() =>
      _call('GET', '/v1/preferences', GetPreferencesRequest(), Preferences());

  /// Replaces all of the user's preferences: change what [getPreferences]
  /// returned. Returns what bell keeps.
  Future<Preferences> updatePreferences(Preferences preferences) =>
      _call('PUT', '/v1/preferences', preferences, Preferences());

  /// How many items are unread: now, then each time it is found changed.
  Stream<int> watchUnreadCount() => _watch(getUnreadCount);

  /// The newest [pageSize] items with the unread count: now, then each time
  /// they are found changed.
  Stream<ListInboxResponse> watchInbox({int pageSize = 20, bool unreadOnly = false}) =>
      _watch(() => listInbox(pageSize: pageSize, unreadOnly: unreadOnly));

  Stream<T> _watch<T extends Object>(Future<T> Function() fetch) => Watch<T, Never>(
    _watches,
    connection: connection,
    pollInterval: pollInterval,
    fetch: fetch,
  ).stream;

  /// Makes every watch ask bell now, as when the app returns to the
  /// foreground or a push notification arrived.
  void refetch() => _watches.refetch();

  /// Ends every watch, as on signing out.
  Future<void> stopWatching() => _watches.close();

  /// Ends the watches and closes the HTTP client.
  Future<void> close() async {
    await stopWatching();
    _http.close();
  }
}
