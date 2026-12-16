import 'dart:convert';
import 'dart:typed_data';

import 'package:fixnum/fixnum.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:protobuf/protobuf.dart';
import 'package:protobuf/well_known_types/google/protobuf/timestamp.pb.dart';
import 'package:sail/till.dart';

/// An error till answers with: a reason in domain till.luminyra.dev.
class TillError implements Exception {
  TillError(this.reason, this.status, [this.code = 'FAILED_PRECONDITION', this.detail = '']);
  final String reason;
  final int status;
  final String code;
  final String detail;
}

/// What till would do for its users, in memory: top-ups, credit,
/// plans and subscriptions, with the pushes it sends through pier.
class FakeTill {
  /// Valid tokens and their users.
  final tokens = <String, String>{};

  /// Every request, as received.
  final requests = <http.Request>[];

  /// Delivers a push to a user's devices, as pier does.
  void Function(String user, int command, Uint8List payload)? deliver;

  /// The push service, till's push.service.
  int service = 16;

  /// Requests that fail with these errors before anything else, once each.
  final failNext = <TillError>[];

  final payments = <String, Payment>{};
  final _keys = <String, String>{};
  final balances = <String, Balance>{};
  final entries = <String, List<Entry>>{};
  final subscriptions = <String, Subscription>{};
  final invoices = <String, List<Invoice>>{};
  final plans = <Plan>[
    Plan(
      id: 'pro-monthly',
      name: 'Pro',
      amount: Int64(999),
      currency: 'USD',
      interval: Interval.INTERVAL_MONTH,
      intervalCount: 1,
      userSelectable: true,
    ),
    Plan(
      id: 'pro-yearly',
      name: 'Pro yearly',
      amount: Int64(9990),
      currency: 'USD',
      interval: Interval.INTERVAL_YEAR,
      intervalCount: 1,
      userSelectable: true,
    ),
  ];
  int _next = 0;
  var _clock = DateTime.utc(2026, 12, 16, 10);

  Timestamp _now() {
    _clock = _clock.add(const Duration(seconds: 1));
    return Timestamp.fromDateTime(_clock);
  }

  /// How many requests hit [path].
  int count(String path) => requests.where((r) => r.url.path == path).length;

  Balance balance(String user, String currency) => balances.putIfAbsent(
    '$user/$currency',
    () => Balance(customerId: user, currency: currency, balance: Int64.ZERO, available: Int64.ZERO),
  );

  /// Changes a balance without pushing, as a push lost on the way.
  void setBalance(String user, String currency, int amount, {bool push = false}) {
    final b = balance(user, currency)
      ..balance = Int64(amount)
      ..available = Int64(amount);
    if (push) _push(user, 1, BalancePush(balance: b));
  }

  /// Settles a payment as Stripe's webhook would, pushing what changed.
  void succeed(String id) {
    final p = payments[id]!
      ..status = PaymentStatus.PAYMENT_STATUS_SUCCEEDED
      ..updateTime = _now()
      ..succeedTime = _now();
    _push(p.customerId, 2, PaymentPush(payment: p.deepCopy()..clearClientSecret()));
    if (p.purpose == Purpose.PURPOSE_TOP_UP) {
      final b = balance(p.customerId, p.currency);
      b
        ..balance += p.amount
        ..available += p.amount;
      final e = Entry(
        seq: Int64(entries.length + 1),
        kind: 'top_up',
        amount: p.amount,
        balance: b.balance,
        reference: p.id,
        createTime: _now(),
      );
      entries.putIfAbsent('${p.customerId}/${p.currency}', () => []).insert(0, e);
      _push(p.customerId, 1, BalancePush(balance: b, entry: e));
    }
  }

  /// Moves a subscription to [status], pushing it.
  void setSubscription(String id, SubscriptionStatus status) {
    final s = subscriptions[id]!
      ..status = status
      ..updateTime = _now();
    _push(s.customerId, 3, SubscriptionPush(subscription: s.deepCopy()..clearClientSecret()));
  }

  void _push(String user, int n, GeneratedMessage m) =>
      deliver?.call(user, service << 16 | n, m.writeToBuffer());

  /// till's HTTP API, as an http.Client.
  http.Client httpClient() => MockClient((r) async {
    requests.add(r);
    if (failNext.isNotEmpty) return _problem(failNext.removeAt(0));
    final user = tokens[r.headers['Authorization']?.replaceFirst('Bearer ', '')];
    if (user == null) {
      return _problem(TillError('', 401, 'UNAUTHENTICATED', 'Sign in again.'));
    }
    try {
      final body = r.body.isEmpty
          ? <String, Object?>{}
          : jsonDecode(r.body) as Map<String, Object?>;
      final out = _route(user, r.method, r.url, body);
      return http.Response(jsonEncode(out.toProto3Json()), 200);
    } on TillError catch (e) {
      return _problem(e);
    }
  });

  GeneratedMessage _route(String user, String method, Uri url, Map<String, Object?> body) {
    // A gateway's route prefix.
    final seg = url.pathSegments.first == 'till' ? url.pathSegments.sublist(1) : url.pathSegments;
    final q = url.queryParameters;
    final path = '/${seg.join('/')}';
    switch ((method, seg)) {
      case ('POST', ['v1', 'payments']):
        final req = CreatePaymentRequest()..mergeFromProto3Json(body);
        return _createPayment(user, req);
      case ('GET', ['v1', 'payments']):
        final mine = payments.values.where((p) => p.customerId == user).toList().reversed.toList();
        final (page, next) = _page(mine, q);
        return ListPaymentsResponse(payments: page, nextPageToken: next);
      case ('GET', ['v1', 'payments', final id]):
        return _payment(user, id);
      case ('POST', ['v1', 'payments', final idCancel]) when idCancel.endsWith(':cancel'):
        final p = _payment(user, idCancel.split(':').first);
        if (p.status == PaymentStatus.PAYMENT_STATUS_SUCCEEDED) {
          throw TillError('TILL_NOT_CANCELABLE', 400, 'FAILED_PRECONDITION', 'Paid already.');
        }
        return p
          ..status = PaymentStatus.PAYMENT_STATUS_CANCELED
          ..updateTime = _now();
      case ('GET', ['v1', 'customers', final c, 'balances', final cur]):
        _self(user, c);
        return balance(user, cur);
      case ('GET', ['v1', 'customers', final c, 'balances', final cur, 'entries']):
        _self(user, c);
        final (page, next) = _page(entries['$user/$cur'] ?? <Entry>[], q);
        return ListEntriesResponse(entries: page, nextPageToken: next);
      case ('GET', ['v1', 'plans']):
        return ListPlansResponse(plans: plans);
      case ('POST', ['v1', 'subscriptions']):
        final req = CreateSubscriptionRequest()..mergeFromProto3Json(body);
        return _subscribe(user, req);
      case ('GET', ['v1', 'subscriptions']):
        final mine = subscriptions.values.where((s) => s.customerId == user).toList().reversed;
        final (page, next) = _page(mine.toList(), q);
        return ListSubscriptionsResponse(subscriptions: page, nextPageToken: next);
      case ('GET', ['v1', 'subscriptions', final id]):
        return _subscription(user, id);
      case ('GET', ['v1', 'subscriptions', final id, 'invoices']):
        _subscription(user, id);
        final (page, next) = _page(invoices[id] ?? <Invoice>[], q);
        return ListInvoicesResponse(invoices: page, nextPageToken: next);
      case ('POST', ['v1', 'subscriptions', final idVerb]):
        final [id, verb] = idVerb.split(':');
        final s = _subscription(user, id);
        switch (verb) {
          case 'change':
            final req = ChangeSubscriptionRequest()..mergeFromProto3Json(body);
            if (req.idempotencyKey.isEmpty) throw _invalid('idempotency_key is required');
            s.planId = req.planId;
          case 'cancel':
            final req = CancelSubscriptionRequest()..mergeFromProto3Json(body);
            if (req.atPeriodEnd) {
              s.cancelAtPeriodEnd = true;
            } else {
              s
                ..status = SubscriptionStatus.SUBSCRIPTION_STATUS_CANCELED
                ..cancelTime = _now();
            }
          case 'resume':
            s.cancelAtPeriodEnd = false;
          default:
            throw TillError('TILL_NOT_FOUND', 404, 'NOT_FOUND');
        }
        return s..updateTime = _now();
      default:
        throw TillError('TILL_NOT_FOUND', 404, 'NOT_FOUND', 'No route $method $path');
    }
  }

  void _self(String user, String customer) {
    if (customer != user) {
      throw TillError(
        'TILL_FORBIDDEN',
        403,
        'PERMISSION_DENIED',
        'A user acts for themselves alone.',
      );
    }
  }

  TillError _invalid(String detail) =>
      TillError('TILL_INVALID_ARGUMENT', 400, 'INVALID_ARGUMENT', detail);

  (List<T>, String) _page<T>(List<T> all, Map<String, String> q) {
    final size = int.parse(q['pageSize'] ?? '0');
    final n = size == 0 ? 20 : size;
    final token = q['pageToken'] ?? '';
    final start = token.isEmpty ? 0 : int.tryParse(token);
    if (start == null || start > all.length) {
      throw TillError('TILL_INVALID_PAGE_TOKEN', 400, 'INVALID_ARGUMENT');
    }
    final end = start + n > all.length ? all.length : start + n;
    return (all.sublist(start, end), end < all.length ? '$end' : '');
  }

  Payment _payment(String user, String id) {
    final p = payments[id];
    if (p == null || p.customerId != user) throw TillError('TILL_NOT_FOUND', 404, 'NOT_FOUND');
    return p;
  }

  Subscription _subscription(String user, String id) {
    final s = subscriptions[id];
    if (s == null || s.customerId != user) throw TillError('TILL_NOT_FOUND', 404, 'NOT_FOUND');
    return s;
  }

  Payment _createPayment(String user, CreatePaymentRequest req) {
    if (req.customerId.isNotEmpty && req.customerId != user) {
      throw TillError('TILL_FORBIDDEN', 403, 'PERMISSION_DENIED');
    }
    if (req.purpose != Purpose.PURPOSE_TOP_UP) {
      throw TillError('TILL_FORBIDDEN', 403, 'PERMISSION_DENIED', 'Only top-ups.');
    }
    if (req.idempotencyKey.isEmpty) throw _invalid('idempotency_key is required');
    final key = '$user/${req.idempotencyKey}';
    if (_keys[key] case final id?) {
      final first = payments[id]!;
      if (first.amount != req.amount || first.currency != req.currency) {
        throw TillError('TILL_IDEMPOTENCY_CONFLICT', 409, 'ALREADY_EXISTS');
      }
      return first;
    }
    final id = 'pay_${++_next}';
    final checkout = req.flow == Flow.FLOW_CHECKOUT;
    final p = Payment(
      id: id,
      customerId: user,
      purpose: req.purpose,
      flow: req.flow,
      amount: req.amount,
      currency: req.currency,
      status: PaymentStatus.PAYMENT_STATUS_REQUIRES_PAYMENT,
      reference: req.reference,
      clientSecret: checkout ? null : 'pi_${_next}_secret_x',
      checkoutUrl: checkout ? 'https://checkout.stripe.test/c/$id' : null,
      createTime: _now(),
      updateTime: _now(),
    );
    payments[id] = p;
    _keys[key] = id;
    return p;
  }

  Subscription _subscribe(String user, CreateSubscriptionRequest req) {
    if (req.idempotencyKey.isEmpty) throw _invalid('idempotency_key is required');
    if (!plans.any((p) => p.id == req.planId)) {
      throw TillError('TILL_NOT_FOUND', 404, 'NOT_FOUND');
    }
    final id = 'sub_${++_next}';
    final s = Subscription(
      id: id,
      customerId: user,
      planId: req.planId,
      status: SubscriptionStatus.SUBSCRIPTION_STATUS_INCOMPLETE,
      clientSecret: 'pi_${_next}_secret_s',
      latestInvoiceId: 'inv_$_next',
      createTime: _now(),
      updateTime: _now(),
    );
    subscriptions[id] = s;
    invoices[id] = [
      Invoice(
        id: 'inv_$_next',
        subscriptionId: id,
        amountDue: Int64(999),
        currency: 'USD',
        status: InvoiceStatus.INVOICE_STATUS_OPEN,
        hostedInvoiceUrl: 'https://invoice.stripe.test/i/$_next',
      ),
    ];
    return s;
  }

  static http.Response _problem(TillError e) => http.Response(
    jsonEncode({
      'type': 'about:blank',
      'title': e.code,
      'status': e.status,
      'code': e.code,
      'detail': e.detail,
      'details': [
        if (e.reason.isNotEmpty)
          {
            '@type': 'type.googleapis.com/google.rpc.ErrorInfo',
            'reason': e.reason,
            'domain': 'till.luminyra.dev',
          },
      ],
    }),
    e.status,
    headers: {'content-type': 'application/problem+json'},
  );
}
