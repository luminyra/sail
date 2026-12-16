import 'dart:async';
import 'dart:math';

import 'package:fixnum/fixnum.dart';
import 'package:http/http.dart' as http;
import 'package:protobuf/protobuf.dart';

import '../connection.dart';
import '../errors.dart';
import '../frame.dart';
import '../http_json.dart';
import '../proto/till/payment/v1/payment.pb.dart';
import '../session.dart';

/// till's push service by default: its pushes have commands
/// `0x0010_0001` to `0x0010_0003`.
const int defaultTillPushService = 16;

/// How a customer pays a top-up or a subscription's first invoice.
enum PaymentFlow {
  /// A PaymentIntent that the app confirms with Stripe's SDK, such as
  /// flutter_stripe, using the returned `clientSecret`.
  paymentIntent(Flow.FLOW_PAYMENT_INTENT),

  /// A Stripe Checkout page that the app opens at the returned
  /// `checkoutUrl`.
  checkout(Flow.FLOW_CHECKOUT);

  const PaymentFlow(this.proto);

  /// till's value.
  final Flow proto;
}

/// Asks for something that must succeed at least once: a fresh access
/// token after till answered 401, such as [Session.refresh].
typedef Reauthenticate = Future<Object?> Function();

/// till's payment API for a signed-in user: top-ups and prepaid credit,
/// subscriptions to the app's plans, and live state from till's pushes.
///
/// sail does not take payments itself. A top-up or a subscription returns
/// either a `clientSecret` that the app confirms with Stripe's SDK, such as
/// flutter_stripe, or a `checkoutUrl` (and, for invoices, a
/// `hostedInvoiceUrl`) that it opens in a browser. till learns the outcome
/// from Stripe; the `watch` methods show it.
///
/// Calls go over HTTP to till, or to a gateway such as quay in front of it,
/// with the user's access token. A 401 asks [reauthenticate] for a new
/// token and tries once more.
class TillClient {
  /// Creates a client of till at [baseUrl], such as
  /// `https://pay.example.com` or `https://api.example.com/till`, that
  /// authenticates with the access tokens of [token] and follows till's
  /// pushes on [connection] when given.
  TillClient({
    required this.baseUrl,
    required TokenSource token,
    this.reauthenticate,
    this.connection,
    this.pushService = defaultTillPushService,
    this.pollInterval = const Duration(seconds: 30),
    http.Client? httpClient,
    this.language,
    Random? random,
  }) : _token = token,
       _http = httpClient ?? http.Client(),
       _random = random ?? Random.secure();

  /// till's HTTP address. A path, such as a gateway's `/till`, prefixes
  /// every call.
  final Uri baseUrl;

  /// Gets a fresh token after a 401, such as [Session.refresh].
  final Reauthenticate? reauthenticate;

  /// pier, for till's pushes.
  final PierConnection? connection;

  /// The service till pushes as, its `push.service`, 16 by default.
  final int pushService;

  /// How often a watch reads the state again while pier is not connected.
  final Duration pollInterval;

  /// The `Accept-Language` for till's error messages.
  final String? language;

  final TokenSource _token;
  final http.Client _http;
  final Random _random;
  final _watches = <_Watch<Object>>{};

  /// till's pushes, decoded: balances, payments and subscriptions that
  /// changed. They come at most once; the `watch` methods read the state
  /// again whenever one may have been missed.
  Stream<TillPush> get pushes => (connection?.pushesOf(pushService) ?? const Stream<Frame>.empty())
      .map(TillPush.decode)
      .where((p) => p != null)
      .cast<TillPush>();

  Future<T> _call<T extends GeneratedMessage>(
    String method,
    String path,
    GeneratedMessage req,
    T res,
  ) async {
    for (var attempt = 0; ; attempt++) {
      final token = await _token();
      final json = req.toProto3Json()! as Map<String, Object?>;
      var url = _url(_expand(path, json, subjectOf(token.value) ?? ''));
      Object? body;
      if (method == 'GET') {
        final q = <String, String>{
          for (final e in json.entries)
            if (e.value is String || e.value is num || e.value is bool) e.key: '${e.value}',
        };
        if (q.isNotEmpty) url = url.replace(queryParameters: q);
      } else {
        body = json;
      }
      final Map<String, Object?> j;
      try {
        j = await callJson(
          _http,
          method,
          url,
          headers: {'Authorization': 'Bearer ${token.value}', 'Accept-Language': ?language},
          body: body,
        );
      } on SailException catch (e) {
        if (e.status != 401 || attempt > 0 || reauthenticate == null) rethrow;
        await reauthenticate!();
        continue;
      }
      return res..mergeFromProto3Json(j, ignoreUnknownFields: true);
    }
  }

  Uri _url(String path) {
    var prefix = baseUrl.path;
    if (prefix.endsWith('/')) prefix = prefix.substring(0, prefix.length - 1);
    return baseUrl.replace(path: '$prefix$path');
  }

  /// Fills `{field}` path templates from the request, removing the fields
  /// from [json]. `{customer_id}` is the signed-in user, [me].
  static String _expand(String path, Map<String, Object?> json, String me) =>
      path.replaceAllMapped(RegExp(r'\{(\w+)\}'), (m) {
        final camel = m[1]!.replaceAllMapped(RegExp(r'_(\w)'), (c) => c[1]!.toUpperCase());
        final v = json.remove(camel);
        return Uri.encodeComponent(camel == 'customerId' ? me : '${v ?? ''}');
      });

  String _key() =>
      List.generate(16, (_) => _random.nextInt(256).toRadixString(16).padLeft(2, '0')).join();

  // Payments.

  /// Starts a top-up of the user's prepaid credit: [amount] in the
  /// currency's smallest unit, such as cents, within the bounds the app
  /// allows. With [PaymentFlow.paymentIntent] the returned payment's
  /// `clientSecret` is confirmed with Stripe's SDK; with
  /// [PaymentFlow.checkout] the app opens its `checkoutUrl`, and Stripe
  /// sends the user back to [successUrl] or [cancelUrl].
  ///
  /// [idempotencyKey] names the top-up so that a retry returns the first
  /// payment instead of charging again; sail makes a random one when it
  /// is not given, so keep the key to retry after a lost answer.
  Future<Payment> topUp({
    required int amount,
    required String currency,
    PaymentFlow flow = PaymentFlow.paymentIntent,
    String? idempotencyKey,
    String? successUrl,
    String? cancelUrl,
    String? description,
    String? reference,
    Map<String, String>? metadata,
    String? receiptEmail,
  }) => _call(
    'POST',
    '/v1/payments',
    CreatePaymentRequest(
      purpose: Purpose.PURPOSE_TOP_UP,
      flow: flow.proto,
      amount: Int64(amount),
      currency: currency.toUpperCase(),
      idempotencyKey: idempotencyKey ?? _key(),
      successUrl: successUrl,
      cancelUrl: cancelUrl,
      description: description,
      reference: reference,
      metadata: metadata?.entries,
      receiptEmail: receiptEmail,
    ),
    Payment(),
  );

  /// Returns one of the user's payments.
  Future<Payment> getPayment(String id) =>
      _call('GET', '/v1/payments/{id}', GetPaymentRequest(id: id), Payment());

  /// Lists the user's payments, newest first, a page at a time.
  Future<ListPaymentsResponse> listPayments({
    PaymentStatus? status,
    int? pageSize,
    String? pageToken,
  }) => _call(
    'GET',
    '/v1/payments',
    ListPaymentsRequest(
      status: status,
      pageSize: pageSize,
      pageToken: pageToken == null || pageToken.isEmpty ? null : pageToken,
    ),
    ListPaymentsResponse(),
  );

  /// Every payment of the user, newest first, fetching pages as needed.
  Stream<Payment> payments({PaymentStatus? status, int pageSize = 100}) => _pages(
    (token) => listPayments(status: status, pageSize: pageSize, pageToken: token),
    (r) => (r.payments, r.nextPageToken),
  );

  /// Cancels a payment that has not succeeded, such as a top-up the user
  /// gave up on. Canceling a canceled payment returns it.
  Future<Payment> cancelPayment(String id) =>
      _call('POST', '/v1/payments/{id}:cancel', CancelPaymentRequest(id: id), Payment());

  // Credit.

  /// Returns the user's credit in [currency], such as `USD`.
  Future<Balance> getBalance(String currency) => _call(
    'GET',
    '/v1/customers/{customer_id}/balances/{currency}',
    GetBalanceRequest(currency: currency.toUpperCase()),
    Balance(),
  );

  /// Lists the changes of the user's credit in [currency], newest first,
  /// a page at a time.
  Future<ListEntriesResponse> listEntries(String currency, {int? pageSize, String? pageToken}) =>
      _call(
        'GET',
        '/v1/customers/{customer_id}/balances/{currency}/entries',
        ListEntriesRequest(
          currency: currency.toUpperCase(),
          pageSize: pageSize,
          pageToken: pageToken == null || pageToken.isEmpty ? null : pageToken,
        ),
        ListEntriesResponse(),
      );

  /// Every change of the user's credit in [currency], newest first.
  Stream<Entry> entries(String currency, {int pageSize = 100}) => _pages(
    (token) => listEntries(currency, pageSize: pageSize, pageToken: token),
    (r) => (r.entries, r.nextPageToken),
  );

  // Subscriptions.

  /// Lists the app's plans. Users subscribe themselves to those whose
  /// `userSelectable` is true.
  Future<List<Plan>> listPlans() async =>
      (await _call('GET', '/v1/plans', ListPlansRequest(), ListPlansResponse())).plans;

  /// Subscribes the user to [planId]. Unless the plan starts with a
  /// trial, the first invoice is paid as a top-up is: confirm the
  /// returned subscription's `clientSecret` with Stripe's SDK, or open
  /// its `checkoutUrl`. [idempotencyKey] works as in [topUp].
  Future<Subscription> subscribe(
    String planId, {
    PaymentFlow flow = PaymentFlow.paymentIntent,
    String? idempotencyKey,
    String? successUrl,
    String? cancelUrl,
    String? reference,
    Map<String, String>? metadata,
  }) => _call(
    'POST',
    '/v1/subscriptions',
    CreateSubscriptionRequest(
      planId: planId,
      flow: flow.proto,
      idempotencyKey: idempotencyKey ?? _key(),
      successUrl: successUrl,
      cancelUrl: cancelUrl,
      reference: reference,
      metadata: metadata?.entries,
    ),
    Subscription(),
  );

  /// Returns one of the user's subscriptions.
  Future<Subscription> getSubscription(String id) =>
      _call('GET', '/v1/subscriptions/{id}', GetSubscriptionRequest(id: id), Subscription());

  /// Lists the user's subscriptions, newest first, a page at a time.
  Future<ListSubscriptionsResponse> listSubscriptions({
    SubscriptionStatus? status,
    int? pageSize,
    String? pageToken,
  }) => _call(
    'GET',
    '/v1/subscriptions',
    ListSubscriptionsRequest(
      status: status,
      pageSize: pageSize,
      pageToken: pageToken == null || pageToken.isEmpty ? null : pageToken,
    ),
    ListSubscriptionsResponse(),
  );

  /// Every subscription of the user, newest first.
  Stream<Subscription> subscriptions({SubscriptionStatus? status, int pageSize = 100}) => _pages(
    (token) => listSubscriptions(status: status, pageSize: pageSize, pageToken: token),
    (r) => (r.subscriptions, r.nextPageToken),
  );

  /// Moves a subscription to another plan of the same currency, prorated
  /// as Stripe prorates. [idempotencyKey] works as in [topUp].
  Future<Subscription> changePlan(String id, String planId, {String? idempotencyKey}) => _call(
    'POST',
    '/v1/subscriptions/{id}:change',
    ChangeSubscriptionRequest(id: id, planId: planId, idempotencyKey: idempotencyKey ?? _key()),
    Subscription(),
  );

  /// Cancels a subscription: at the end of its period by default, which
  /// [resumeSubscription] undoes until then, or now, without a refund.
  Future<Subscription> cancelSubscription(String id, {bool atPeriodEnd = true}) => _call(
    'POST',
    '/v1/subscriptions/{id}:cancel',
    CancelSubscriptionRequest(id: id, atPeriodEnd: atPeriodEnd),
    Subscription(),
  );

  /// Undoes a cancellation at the end of the period, before it ends.
  Future<Subscription> resumeSubscription(String id) => _call(
    'POST',
    '/v1/subscriptions/{id}:resume',
    ResumeSubscriptionRequest(id: id),
    Subscription(),
  );

  /// Lists a subscription's invoices, newest first, a page at a time. An
  /// open invoice's `hostedInvoiceUrl` is Stripe's page to pay it.
  Future<ListInvoicesResponse> listInvoices(
    String subscriptionId, {
    int? pageSize,
    String? pageToken,
  }) => _call(
    'GET',
    '/v1/subscriptions/{subscription_id}/invoices',
    ListInvoicesRequest(
      subscriptionId: subscriptionId,
      pageSize: pageSize,
      pageToken: pageToken == null || pageToken.isEmpty ? null : pageToken,
    ),
    ListInvoicesResponse(),
  );

  Stream<T> _pages<R, T>(
    Future<R> Function(String? token) list,
    (List<T>, String) Function(R) split,
  ) async* {
    String? token;
    do {
      final (items, next) = split(await list(token));
      yield* Stream.fromIterable(items);
      token = next;
    } while (token.isNotEmpty);
  }

  // Watching.

  /// The user's credit in [currency], live: the current balance, then
  /// every change. It follows till's pushes over pier, reads the balance
  /// again whenever pier connects and on [refetch], and every
  /// [pollInterval] while pier is not connected. Equal balances are told
  /// once. Errors are added to the stream when there is no balance yet or
  /// when they will not pass; the watch goes on until canceled.
  Stream<Balance> watchBalance(String currency) {
    final cur = currency.toUpperCase();
    return _Watch<Balance>(
      this,
      fetch: () => getBalance(cur),
      extract: (_, p) => p is BalancePushed && p.push.balance.currency.toUpperCase() == cur
          ? p.push.balance
          : null,
    ).stream;
  }

  /// A payment, live, as [watchBalance] follows a balance, until it
  /// succeeds or is canceled: the stream closes after that state. Watch a
  /// top-up after confirming it with Stripe to learn when the credit
  /// arrived. The payment keeps the `clientSecret` that pushes leave out.
  Stream<Payment> watchPayment(String id) => _Watch<Payment>(
    this,
    fetch: () => getPayment(id),
    extract: (_, p) => p is PaymentPushed && p.push.payment.id == id ? p.push.payment : null,
    merge: (last, next) {
      if (_older(next, last)) return null;
      if (last != null && next.clientSecret.isEmpty && last.clientSecret.isNotEmpty) {
        return next.deepCopy()..clientSecret = last.clientSecret;
      }
      return next;
    },
    isFinal: (p) =>
        p.status == PaymentStatus.PAYMENT_STATUS_SUCCEEDED ||
        p.status == PaymentStatus.PAYMENT_STATUS_CANCELED,
  ).stream;

  /// A subscription, live, as [watchBalance] follows a balance, until it
  /// is canceled or its first invoice expired unpaid: the stream closes
  /// after that state.
  Stream<Subscription> watchSubscription(String id) => _Watch<Subscription>(
    this,
    fetch: () => getSubscription(id),
    extract: (_, p) =>
        p is SubscriptionPushed && p.push.subscription.id == id ? p.push.subscription : null,
    merge: _mergeSubscription,
    isFinal: (s) =>
        s.status == SubscriptionStatus.SUBSCRIPTION_STATUS_CANCELED ||
        s.status == SubscriptionStatus.SUBSCRIPTION_STATUS_INCOMPLETE_EXPIRED,
  ).stream;

  /// All of the user's subscriptions, newest first, live, as
  /// [watchBalance] follows a balance.
  Stream<List<Subscription>> watchSubscriptions() => _Watch<List<Subscription>>(
    this,
    fetch: () => subscriptions().toList(),
    extract: (list, p) {
      if (p is! SubscriptionPushed || list == null) return null;
      final s = p.push.subscription;
      final i = list.indexWhere((e) => e.id == s.id);
      if (i < 0) {
        return [s, ...list]
          ..sort((a, b) => b.createTime.toDateTime().compareTo(a.createTime.toDateTime()));
      }
      final merged = _mergeSubscription(list[i], s);
      if (merged == null) return null;
      return [...list]..[i] = merged;
    },
    equals: _listEquals,
  ).stream;

  static Subscription? _mergeSubscription(Subscription? last, Subscription next) {
    if (_older(next, last)) return null;
    if (last != null && next.clientSecret.isEmpty && last.clientSecret.isNotEmpty) {
      return next.deepCopy()..clientSecret = last.clientSecret;
    }
    return next;
  }

  /// Whether [next] is an older state than [last], by their update times.
  static bool _older(GeneratedMessage next, GeneratedMessage? last) {
    final a = _updated(next), b = last == null ? null : _updated(last);
    return a != null && b != null && a.isBefore(b);
  }

  static DateTime? _updated(GeneratedMessage m) => switch (m) {
    final Payment p when p.hasUpdateTime() => p.updateTime.toDateTime(),
    final Subscription s when s.hasUpdateTime() => s.updateTime.toDateTime(),
    _ => null,
  };

  static bool _listEquals(List<Subscription> a, List<Subscription> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  /// Reads the state of every watch again, as when the app returns to the
  /// foreground: pier does not send frames to an app in the background,
  /// and till's pushes come at most once. sail_flutter's `SailLifecycle`
  /// calls it.
  void refetch() {
    for (final w in [..._watches]) {
      w.refetch();
    }
  }

  /// Ends every watch, as on signing out.
  Future<void> stopWatching() async {
    for (final w in [..._watches]) {
      await w.close();
    }
  }

  /// Ends the watches and closes the HTTP client.
  Future<void> close() async {
    await stopWatching();
    _http.close();
  }
}

/// Follows one piece of till's state: reads it, applies pushes, reads it
/// again on connect, on [refetch] and by polling while disconnected.
class _Watch<T extends Object> {
  _Watch(
    this._client, {
    required this.fetch,
    required this.extract,
    this.merge,
    this.isFinal,
    bool Function(T, T)? equals,
  }) : _equals = equals ?? ((a, b) => a == b) {
    _out = StreamController<T>(onListen: _start, onCancel: close);
  }

  final TillClient _client;
  final Future<T> Function() fetch;
  final T? Function(T? current, TillPush push) extract;
  final T? Function(T? last, T next)? merge;
  final bool Function(T)? isFinal;
  final bool Function(T, T) _equals;

  late final StreamController<T> _out;
  StreamSubscription<TillPush>? _pushSub;
  StreamSubscription<PierState>? _stateSub;
  Timer? _poll;
  T? _last;
  bool _fetching = false;
  bool _again = false;
  bool _closed = false;
  int _pushes = 0;

  Stream<T> get stream => _out.stream;

  void _start() {
    _client._watches.add(this);
    final c = _client.connection;
    if (c != null) {
      _pushSub = _client.pushes.listen(_onPush);
      _stateSub = c.states.listen((s) {
        if (s is Connected) {
          _stopPolling();
          refetch();
        } else {
          _startPolling();
        }
      });
    }
    if (c == null || !c.isConnected) _startPolling();
    refetch();
  }

  void _startPolling() {
    if (_closed) return;
    _poll ??= Timer.periodic(_client.pollInterval, (_) => refetch());
  }

  void _stopPolling() {
    _poll?.cancel();
    _poll = null;
  }

  void refetch() {
    if (_closed) return;
    if (_fetching) {
      _again = true;
      return;
    }
    unawaited(_fetchLoop());
  }

  Future<void> _fetchLoop() async {
    _fetching = true;
    try {
      do {
        _again = false;
        final pushesBefore = _pushes;
        try {
          final v = await fetch();
          if (_closed) return;
          // A push landed while reading: the read may be older. Read again.
          if (_pushes != pushesBefore) {
            _again = true;
            continue;
          }
          _emit(v);
        } on Object catch (e, st) {
          if (_closed) return;
          final passing = e is! SailException || e.isTransient;
          if (_last == null || !passing) _out.addError(e, st);
        }
      } while (_again && !_closed);
    } finally {
      _fetching = false;
    }
  }

  void _onPush(TillPush p) {
    if (_closed) return;
    final v = extract(_last, p);
    if (v == null) return;
    _pushes++;
    _emit(v);
  }

  void _emit(T v) {
    final m = merge == null ? v : merge!(_last, v);
    if (m == null) return;
    final last = _last;
    if (last != null && _equals(last, m)) return;
    _last = m;
    _out.add(m);
    if (isFinal?.call(m) ?? false) unawaited(close());
  }

  Future<void> close() async {
    if (_closed) return;
    _closed = true;
    _client._watches.remove(this);
    _stopPolling();
    await _pushSub?.cancel();
    await _stateSub?.cancel();
    await _out.close();
  }
}

/// A decoded push of till.
sealed class TillPush {
  const TillPush();

  /// Decodes a push frame of till's service, or returns null for another
  /// kind or a payload that does not decode.
  static TillPush? decode(Frame f) {
    final p = f.payload;
    try {
      return switch (f.command & 0xffff) {
        1 => BalancePushed(BalancePush.fromBuffer(p)),
        2 => PaymentPushed(PaymentPush.fromBuffer(p)),
        3 => SubscriptionPushed(SubscriptionPush.fromBuffer(p)),
        _ => null,
      };
    } on InvalidProtocolBufferException {
      return null;
    }
  }
}

/// The user's credit changed.
final class BalancePushed extends TillPush {
  /// Wraps the push.
  const BalancePushed(this.push);

  /// The balance now, and the entry that changed it, if one was posted.
  final BalancePush push;
}

/// One of the user's payments changed.
final class PaymentPushed extends TillPush {
  /// Wraps the push.
  const PaymentPushed(this.push);

  /// The payment, without its client secret.
  final PaymentPush push;
}

/// One of the user's subscriptions changed.
final class SubscriptionPushed extends TillPush {
  /// Wraps the push.
  const SubscriptionPushed(this.push);

  /// The subscription, without its client secret.
  final SubscriptionPush push;
}
