import 'dart:async';
import 'dart:math';

import 'package:fixnum/fixnum.dart';
import 'package:http/http.dart' as http;
import 'package:protobuf/protobuf.dart';

import '../client_info.dart';
import '../connection.dart';
import '../errors.dart';
import '../frame.dart';
import '../proto/till/payment/v1/payment.pb.dart';
import '../service_http.dart';
import '../session.dart';
import '../upgrades.dart';
import '../watch.dart';

/// till's push service by default: its pushes have commands
/// `0x0010_0001` to `0x0010_0003`.
const int defaultTillPushService = 16;

/// till's `Provider`, who takes the money of a payment or bills a
/// subscription. `package:sail/sail.dart` exports it under this name, since
/// `Provider` is that of well-known Flutter packages.
typedef PaymentProvider = Provider;

/// How a customer pays a top-up, a credit pack or a subscription's first
/// invoice, and with which provider. `ListPacksResponse.flows` names those
/// that the app's till takes; subscriptions take Stripe's two alone, and
/// Alipay's and WeChat Pay's are for CNY.
enum PaymentFlow {
  /// A PaymentIntent that the app confirms with Stripe's SDK, such as
  /// flutter_stripe, using the returned `clientSecret`.
  paymentIntent(Flow.FLOW_PAYMENT_INTENT),

  /// A Stripe Checkout page that the app opens at the returned
  /// `checkoutUrl`.
  checkout(Flow.FLOW_CHECKOUT),

  /// Alipay's cashier for computers: open `redirectUrl`.
  alipayPage(Flow.FLOW_ALIPAY_PAGE),

  /// Alipay's cashier for phones' browsers: open `redirectUrl`.
  alipayWap(Flow.FLOW_ALIPAY_WAP),

  /// Alipay's app: hand `orderString` to Alipay's SDK as it is.
  alipayApp(Flow.FLOW_ALIPAY_APP),

  /// WeChat Pay's Native: show `codeUrl` as a QR code to scan with WeChat.
  wechatNative(Flow.FLOW_WECHAT_NATIVE),

  /// WeChat Pay's H5, from a phone's browser outside WeChat: open
  /// `redirectUrl`, which lasts five minutes. till learns the address of the
  /// payer, which it needs, from the gateway.
  wechatH5(Flow.FLOW_WECHAT_H5),

  /// WeChat Pay's JSAPI, on a page inside WeChat: hand `jsapi` to
  /// WeixinJSBridge. Needs the payer's openid.
  wechatJsapi(Flow.FLOW_WECHAT_JSAPI),

  /// WeChat Pay in a Mini Program: hand the fields of `jsapi` to
  /// `wx.requestPayment`. Needs the payer's openid there.
  wechatMiniProgram(Flow.FLOW_WECHAT_MINI_PROGRAM),

  /// WeChat Pay in a mobile app: hand `wechatApp` to WeChat's OpenSDK as a
  /// PayReq.
  wechatApp(Flow.FLOW_WECHAT_APP),

  /// A purchase in Apple's App Store, which the app makes with StoreKit and
  /// hands in afterwards: see [TillClient.submitAppStoreTransaction]. No
  /// payment starts with it, so [TillClient.topUp], [TillClient.buyPack] and
  /// [TillClient.subscribe] do not take it.
  appStore(Flow.FLOW_APP_STORE);

  const PaymentFlow(this.proto);

  /// till's value.
  final Flow proto;

  /// The flow of till's value, or null for one that sail does not know.
  static PaymentFlow? of(Flow proto) {
    for (final f in values) {
      if (f.proto == proto) return f;
    }
    return null;
  }
}

/// till's payment API for a signed-in user: top-ups and prepaid credit,
/// subscriptions to the app's plans, and live state from till's pushes.
///
/// sail does not take payments itself. A top-up, a credit pack or a
/// subscription returns what the app pays with, by its [PaymentFlow]: a
/// `clientSecret` for Stripe's SDK, such as flutter_stripe, a page to open,
/// a QR code to show, or an order for Alipay's or WeChat's SDK. till learns
/// the outcome from the provider; the `watch` methods show it.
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
    ClientInfo? client,
    Upgrades? upgrades,
    Random? random,
  }) : _token = token,
       _http = ServiceHttp(
         baseUrl: baseUrl,
         client: httpClient ?? http.Client(),
         token: token,
         reauthenticate: reauthenticate,
         language: language,
         info: client,
         upgrades: upgrades,
       ),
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
  final ServiceHttp _http;
  final Random _random;
  final _watches = Watches();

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
  ) => _http.call(method, path, req, res);

  /// The path of the signed-in user's credit in [currency].
  Future<String> _balance(String currency) async {
    final me = subjectOf((await _token()).value) ?? '';
    return '/v1/customers/${segment(me)}/balances/${segment(currency.toUpperCase())}';
  }

  String _key() => randomId(_random);

  static Flow _starting(PaymentFlow flow) => flow != PaymentFlow.appStore
      ? flow.proto
      : throw ArgumentError.value(flow, 'flow', 'starts with StoreKit, not with till');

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
  /// is not given, so keep the key to retry after a lost answer. A retry
  /// also makes afresh what lasts a short time, such as WeChat Pay's page.
  ///
  /// [payerOpenid] is the payer's openid at WeChat, for the flows that
  /// need it.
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
    String? payerOpenid,
  }) => _call(
    'POST',
    '/v1/payments',
    CreatePaymentRequest(
      purpose: Purpose.PURPOSE_TOP_UP,
      flow: _starting(flow),
      amount: Int64(amount),
      currency: currency.toUpperCase(),
      idempotencyKey: idempotencyKey ?? _key(),
      successUrl: successUrl,
      cancelUrl: cancelUrl,
      description: description,
      reference: reference,
      metadata: metadata?.entries,
      receiptEmail: receiptEmail,
      payerOpenid: payerOpenid,
    ),
    Payment(),
  );

  /// Lists the app's credit packs, those that users may buy themselves with
  /// `userSelectable`, and the flows that the app's till takes payments
  /// with: offer those of them that fit the platform.
  Future<ListPacksResponse> listPacks() =>
      _call('GET', '/v1/packs', ListPacksRequest(), ListPacksResponse());

  /// Buys a credit pack at its price, which credits what the pack holds
  /// once it is paid: see [topUp], which it is otherwise like.
  Future<Payment> buyPack(
    String packId, {
    PaymentFlow flow = PaymentFlow.paymentIntent,
    String? idempotencyKey,
    String? successUrl,
    String? cancelUrl,
    String? description,
    String? reference,
    Map<String, String>? metadata,
    String? receiptEmail,
    String? payerOpenid,
  }) => _call(
    'POST',
    '/v1/payments',
    CreatePaymentRequest(
      purpose: Purpose.PURPOSE_TOP_UP,
      flow: _starting(flow),
      pack: packId,
      idempotencyKey: idempotencyKey ?? _key(),
      successUrl: successUrl,
      cancelUrl: cancelUrl,
      description: description,
      reference: reference,
      metadata: metadata?.entries,
      receiptEmail: receiptEmail,
      payerOpenid: payerOpenid,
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
  Stream<Payment> payments({PaymentStatus? status, int pageSize = 100}) => pages(
    (token) => listPayments(status: status, pageSize: pageSize, pageToken: token),
    (r) => (r.payments, r.nextPageToken),
  );

  /// Cancels a payment that has not succeeded, such as a top-up the user
  /// gave up on. Canceling a canceled payment returns it.
  Future<Payment> cancelPayment(String id) =>
      _call('POST', '/v1/payments/{id}:cancel', CancelPaymentRequest(id: id), Payment());

  /// Lists what the app gave back of one of the user's payments, the oldest
  /// refund first. Only the app's backend refunds.
  Future<List<Refund>> listRefunds(String paymentId) async => (await _call(
    'GET',
    '/v1/payments/{payment_id}/refunds',
    ListRefundsRequest(paymentId: paymentId),
    ListRefundsResponse(),
  )).refunds;

  // Credit.

  /// Returns the user's credit in [currency], such as `USD`.
  Future<Balance> getBalance(String currency) async =>
      _call('GET', await _balance(currency), GetBalanceRequest(), Balance());

  /// Lists the changes of the user's credit in [currency], newest first,
  /// a page at a time.
  Future<ListEntriesResponse> listEntries(
    String currency, {
    int? pageSize,
    String? pageToken,
  }) async => _call(
    'GET',
    '${await _balance(currency)}/entries',
    ListEntriesRequest(
      pageSize: pageSize,
      pageToken: pageToken == null || pageToken.isEmpty ? null : pageToken,
    ),
    ListEntriesResponse(),
  );

  /// Every change of the user's credit in [currency], newest first.
  Stream<Entry> entries(String currency, {int pageSize = 100}) => pages(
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
  /// its `checkoutUrl`. [idempotencyKey] works as in [topUp]. In an app that
  /// also sells subscriptions in the App Store, it fails with
  /// `TILL_SUBSCRIPTION_EXISTS` while the user has another.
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
      flow: _starting(flow),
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
  Stream<Subscription> subscriptions({SubscriptionStatus? status, int pageSize = 100}) => pages(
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
  ///
  /// One of the App Store's is the user's to change, cancel and resume, at
  /// its `manageUrl`: this, [changePlan] and [resumeSubscription] fail with
  /// `TILL_APP_STORE_MANAGED`.
  Future<Subscription> cancelSubscription(String id, {bool atPeriodEnd = true}) => _call(
    'POST',
    '/v1/subscriptions/{id}:cancel',
    CancelSubscriptionRequest(id: id, atPeriodEnd: atPeriodEnd),
    Subscription(),
  );

  /// The user's subscriptions that go on being charged until the user ends
  /// them where they were made: those of the App Store that will renew. Not
  /// even deleting the account ends them, so `Sail.deleteAccount` asks for
  /// these. Empty at a till that has no subscriptions.
  ///
  /// till learns from Apple that one was canceled, mostly within seconds.
  Future<List<Subscription>> subscriptionsToCancel() async {
    try {
      return await subscriptions().where((s) => s.onlyUserCancels && s.renews).toList();
    } on SailException catch (e) {
      if (e.code == 'TILL_UNSUPPORTED') return const [];
      rethrow;
    }
  }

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

  // The App Store.

  /// Returns what an iOS or macOS app needs before it sells with StoreKit:
  /// the products that the app sells through till, for StoreKit to give their
  /// prices; the user's `appAccountToken`, which every purchase must carry;
  /// and what forbids to sell:
  ///
  /// - **`openSubscriptionId`.** The user has a subscription that has not
  ///   ended. Unless it is the App Store's own, whose
  ///   [Subscription.provider] is `PROVIDER_APP_STORE` and which StoreKit
  ///   changes, sell no other: Apple would take the money, till would refuse
  ///   the purchase with `TILL_SUBSCRIPTION_EXISTS`, and only Apple can give
  ///   it back. Read this right before selling, not once at the start.
  /// - **`environment`.** Do not sell when the app's own, StoreKit's
  ///   `AppTransaction.environment`, is the other one.
  ///
  /// Fails with `TILL_UNSUPPORTED` when the app sells nothing there.
  Future<AppStoreAccount> getAppStoreAccount() =>
      _call('GET', '/v1/app-store/account', GetAppStoreAccountRequest(), AppStoreAccount());

  /// Hands in a transaction of StoreKit's, [signedTransaction] being the
  /// `jwsRepresentation` of its `VerificationResult`, and returns what it
  /// bought: the `payment` of a credit pack, or the `subscription`. till
  /// credits it once, however often it is handed in and whether or not Apple
  /// told till first.
  ///
  /// **Finish the transaction, with StoreKit's `finish()`, only after this
  /// returned.** StoreKit gives an unfinished transaction again, and a
  /// finished one never, so one that was finished too early and got lost has
  /// only Apple's notification left. When this fails, leave it unfinished:
  ///
  /// - a failure that may pass, such as `TILL_PROVIDER_UNAVAILABLE` or no
  ///   network: hand it in again later;
  /// - `TILL_FORBIDDEN`: another user of the app bought it on this device; it
  ///   is theirs to hand in;
  /// - `TILL_SUBSCRIPTION_EXISTS`: see [getAppStoreAccount]; handing it in
  ///   again works once the other subscription ended.
  ///
  /// Hand in those of `Transaction.updates` and `Transaction.unfinished` too,
  /// at every start of the app.
  Future<SubmitAppStoreTransactionResponse> submitAppStoreTransaction(String signedTransaction) =>
      _call(
        'POST',
        '/v1/app-store/transactions',
        SubmitAppStoreTransactionRequest(signedTransaction: signedTransaction),
        SubmitAppStoreTransactionResponse(),
      );

  // Watching.

  Stream<T> _watch<T extends Object>({
    required Future<T> Function() fetch,
    required T? Function(T? current, TillPush push) extract,
    T? Function(T? last, T next)? merge,
    bool Function(T)? isFinal,
    bool Function(T, T)? equals,
  }) => Watch<T, TillPush>(
    _watches,
    connection: connection,
    pollInterval: pollInterval,
    pushes: pushes,
    fetch: fetch,
    extract: extract,
    merge: merge,
    isFinal: isFinal,
    equals: equals,
  ).stream;

  /// The user's credit in [currency], live: the current balance, then
  /// every change. It follows till's pushes over pier, reads the balance
  /// again whenever pier connects and on [refetch], and every
  /// [pollInterval] while pier is not connected. Equal balances are told
  /// once. Errors are added to the stream when there is no balance yet or
  /// when they will not pass; the watch goes on until canceled.
  Stream<Balance> watchBalance(String currency) {
    final cur = currency.toUpperCase();
    return _watch<Balance>(
      fetch: () => getBalance(cur),
      extract: (_, p) => p is BalancePushed && p.push.balance.currency.toUpperCase() == cur
          ? p.push.balance
          : null,
    );
  }

  /// A payment, live, as [watchBalance] follows a balance, until it
  /// succeeds or is canceled: the stream closes after that state. Watch a
  /// top-up after confirming it with the provider to learn when the credit
  /// arrived. The payment keeps what it is paid with, such as the
  /// `clientSecret`, which pushes leave out.
  Stream<Payment> watchPayment(String id) => _watch<Payment>(
    fetch: () => getPayment(id),
    extract: (_, p) => p is PaymentPushed && p.push.payment.id == id ? p.push.payment : null,
    merge: (last, next) {
      if (_older(next, last)) return null;
      return last == null ? next : _keepSecrets(last, next);
    },
    isFinal: (p) =>
        p.status == PaymentStatus.PAYMENT_STATUS_SUCCEEDED ||
        p.status == PaymentStatus.PAYMENT_STATUS_CANCELED,
  );

  /// A subscription, live, as [watchBalance] follows a balance, until it
  /// is canceled or its first invoice expired unpaid: the stream closes
  /// after that state.
  Stream<Subscription> watchSubscription(String id) => _watch<Subscription>(
    fetch: () => getSubscription(id),
    extract: (_, p) =>
        p is SubscriptionPushed && p.push.subscription.id == id ? p.push.subscription : null,
    merge: _mergeSubscription,
    isFinal: (s) =>
        s.status == SubscriptionStatus.SUBSCRIPTION_STATUS_CANCELED ||
        s.status == SubscriptionStatus.SUBSCRIPTION_STATUS_INCOMPLETE_EXPIRED,
  );

  /// All of the user's subscriptions, newest first, live, as
  /// [watchBalance] follows a balance.
  Stream<List<Subscription>> watchSubscriptions() => _watch<List<Subscription>>(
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
  );

  /// [next] with what only the answers of calls carry, not pushes.
  static Payment _keepSecrets(Payment last, Payment next) {
    final p = next.deepCopy();
    if (p.clientSecret.isEmpty && last.clientSecret.isNotEmpty) p.clientSecret = last.clientSecret;
    if (p.orderString.isEmpty && last.orderString.isNotEmpty) p.orderString = last.orderString;
    if (!p.hasJsapi() && last.hasJsapi()) p.jsapi = last.jsapi;
    if (!p.hasWechatApp() && last.hasWechatApp()) p.wechatApp = last.wechatApp;
    return p;
  }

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
  void refetch() => _watches.refetch();

  /// Ends every watch, as on signing out.
  Future<void> stopWatching() => _watches.close();

  /// Ends the watches and closes the HTTP client.
  Future<void> close() async {
    await stopWatching();
    _http.close();
  }
}

/// What an app shows of a subscription.
extension SubscriptionState on Subscription {
  /// Whether it is charged again: it has not ended, and does not end with
  /// its period.
  bool get renews =>
      !cancelAtPeriodEnd &&
      status != SubscriptionStatus.SUBSCRIPTION_STATUS_CANCELED &&
      status != SubscriptionStatus.SUBSCRIPTION_STATUS_INCOMPLETE_EXPIRED;

  /// Whether only the user can cancel it, at its `manageUrl`, and neither
  /// the app nor till: Apple bills it.
  bool get onlyUserCancels => provider == Provider.PROVIDER_APP_STORE;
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
