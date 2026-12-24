import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:sail/sail.dart';
import 'package:sail/till.dart' as till;
import 'package:test/test.dart';

import 'support/fake_lark.dart';
import 'support/fake_pier.dart';
import 'support/fake_till.dart';

String jwt(String sub, [String salt = '']) {
  String b64(Object o) => base64Url.encode(utf8.encode(jsonEncode(o))).replaceAll('=', '');
  return '${b64({'alg': 'ES256'})}.${b64({'sub': sub, 'n': salt})}.sig';
}

/// Waits until [check] holds, or fails after a second.
Future<void> eventually(bool Function() check) async {
  for (var i = 0; i < 100; i++) {
    if (check()) return;
    await Future<void>.delayed(const Duration(milliseconds: 10));
  }
  expect(check(), isTrue);
}

void main() {
  late FakeTill fake;
  late FakePier pier;
  late PierConnection conn;
  late TillClient client;
  final ada = jwt('ada');

  TillClient newClient({
    PierConnection? connection,
    Uri? baseUrl,
    http.Client? httpClient,
    TokenSource? token,
    Reauthenticate? reauthenticate,
    Duration poll = const Duration(milliseconds: 40),
  }) => TillClient(
    baseUrl: baseUrl ?? Uri.parse('https://till.test'),
    token: token ?? () async => AccessToken(ada, DateTime.now().add(const Duration(minutes: 15))),
    reauthenticate: reauthenticate,
    connection: connection,
    pollInterval: poll,
    httpClient: httpClient ?? fake.httpClient(),
    random: Random(1),
  );

  setUp(() {
    fake = FakeTill()..tokens[ada] = 'ada';
    pier = FakePier(FakeLark())..tokens[ada] = 'ada';
    fake.deliver = pier.push;
    conn = PierConnection(
      uri: Uri.parse('tcp://pier.test:7000'),
      token: () async => AccessToken(ada, DateTime.now().add(const Duration(minutes: 15))),
      connector: pier.connector,
      backoff: const Backoff(initial: Duration(milliseconds: 20), max: Duration(milliseconds: 40)),
      random: Random(2),
    );
    client = newClient(connection: conn);
  });

  tearDown(() async {
    await client.close();
    await conn.close();
  });

  group('JSON', () {
    test('topUp sends proto3 JSON and auto-generates the idempotency key', () async {
      final p = await client.topUp(
        amount: 500,
        currency: 'usd',
        flow: PaymentFlow.checkout,
        successUrl: 'https://app.test/ok',
        cancelUrl: 'https://app.test/no',
        metadata: {'campaign': 'winter'},
      );
      final r = fake.requests.single;
      expect(r.method, 'POST');
      expect(r.url.toString(), 'https://till.test/v1/payments');
      expect(r.headers['Authorization'], 'Bearer $ada');
      final body = jsonDecode(r.body) as Map<String, Object?>;
      expect(body['purpose'], 'PURPOSE_TOP_UP');
      expect(body['flow'], 'FLOW_CHECKOUT');
      expect(body['amount'], '500');
      expect(body['currency'], 'USD');
      expect(body['successUrl'], 'https://app.test/ok');
      expect(body['cancelUrl'], 'https://app.test/no');
      expect(body['metadata'], {'campaign': 'winter'});
      expect(body['idempotencyKey'], matches(RegExp(r'^[0-9a-f]{32}$')));
      expect(body.containsKey('customerId'), isFalse);
      expect(p.checkoutUrl, 'https://checkout.stripe.test/c/${p.id}');
      expect(p.status, PaymentStatus.PAYMENT_STATUS_REQUIRES_PAYMENT);
      expect(p.amount, Int64(500));

      // The same key returns the first payment.
      final again = await client.topUp(
        amount: 500,
        currency: 'USD',
        flow: PaymentFlow.checkout,
        idempotencyKey: body['idempotencyKey']! as String,
      );
      expect(again.id, p.id);
      final intent = await client.topUp(amount: 700, currency: 'USD');
      expect(intent.clientSecret, startsWith('pi_'));
      expect(intent.flow, till.Flow.FLOW_PAYMENT_INTENT);
    });

    test('decodes what trans serves: nulls, int64 strings, RFC 3339, unknown fields', () async {
      final c = newClient(
        httpClient: MockClient(
          (r) async => http.Response(
            jsonEncode({
              'id': 'pay_01',
              'customerId': 'ada',
              'purpose': 'PURPOSE_TOP_UP',
              'flow': 'FLOW_PAYMENT_INTENT',
              'amount': '9007199254740993',
              'currency': 'USD',
              'status': 'PAYMENT_STATUS_SUCCEEDED',
              'description': '',
              'reference': '',
              'metadata': {'k': 'v'},
              'clientSecret': '',
              'checkoutUrl': '',
              'amountRefunded': '0',
              'fee': '30',
              'disputed': false,
              'createTime': '2026-12-16T10:00:00.123456789Z',
              'updateTime': '2026-12-16T18:00:01+08:00',
              'succeedTime': null,
              'addedLater': {'x': 1},
            }),
            200,
          ),
        ),
      );
      final p = await c.getPayment('pay_01');
      expect(p.amount, Int64.parseInt('9007199254740993'));
      expect(p.fee, Int64(30));
      expect(p.status, PaymentStatus.PAYMENT_STATUS_SUCCEEDED);
      expect(p.metadata, {'k': 'v'});
      expect(p.createTime.toDateTime(), DateTime.utc(2026, 12, 16, 10, 0, 0, 123, 456));
      expect(p.updateTime.toDateTime(), DateTime.utc(2026, 12, 16, 10, 0, 1));
      expect(p.hasSucceedTime(), isFalse);
      await c.close();
    });

    test('balance and entries name the user from the token, under a gateway path', () async {
      final c = newClient(baseUrl: Uri.parse('https://api.test/till/'));
      await c.getBalance('usd');
      await c.listEntries('USD', pageSize: 5, pageToken: '');
      expect(fake.requests.map((r) => r.url.toString()), [
        'https://api.test/till/v1/customers/ada/balances/USD',
        'https://api.test/till/v1/customers/ada/balances/USD/entries?pageSize=5',
      ]);
      await c.close();
    });
  });

  group('auth', () {
    test('a 401 refreshes the token once and retries', () async {
      final old = jwt('ada', 'old');
      var current = old;
      var refreshes = 0;
      final c = newClient(
        token: () async => AccessToken(current, DateTime.now().add(const Duration(minutes: 1))),
        reauthenticate: () async {
          refreshes++;
          current = ada;
          return null;
        },
      );
      final b = await c.getBalance('USD');
      expect(b.customerId, 'ada');
      expect(refreshes, 1);
      expect(fake.requests.map((r) => r.headers['Authorization']), ['Bearer $old', 'Bearer $ada']);
      await c.close();
    });

    test('a second 401 is the caller\'s', () async {
      var refreshes = 0;
      final c = newClient(
        token: () async => AccessToken(jwt('ada', 'bad'), DateTime.now()),
        reauthenticate: () async => refreshes++,
      );
      await expectLater(
        c.getBalance('USD'),
        throwsA(
          isA<SailException>()
              .having((e) => e.code, 'code', 'UNAUTHENTICATED')
              .having((e) => e.status, 'status', 401)
              .having((e) => e.message, 'message', 'Sign in again.'),
        ),
      );
      expect(refreshes, 1);
      expect(fake.requests, hasLength(2));
      await c.close();
    });

    test('a refused refresh fails the call', () async {
      final c = newClient(
        token: () async => AccessToken(jwt('ada', 'bad'), DateTime.now()),
        reauthenticate: () async => throw const SailException('INVALID_REFRESH_TOKEN', '', 401),
      );
      await expectLater(
        c.getBalance('USD'),
        throwsA(isA<SailException>().having((e) => e.code, 'code', 'INVALID_REFRESH_TOKEN')),
      );
      await c.close();
    });

    test('Sail wires till to the session', () async {
      final requests = <http.Request>[];
      final tokens = {ada: 'ada'};
      final sail = Sail(
        SailConfig(
          ward: Uri.parse('https://ward.test'),
          appId: 'app-1',
          pier: Uri.parse('tcp://pier.test:7000'),
          lark: Uri.parse('https://lark.test'),
          till: Uri.parse('https://till.test'),
        ),
        httpClient: MockClient((r) async {
          requests.add(r);
          if (r.url.host == 'ward.test') {
            tokens[jwt('ada', 'new')] = 'ada';
            return http.Response(
              jsonEncode({
                'accessToken': jwt('ada', 'new'),
                'accessTokenExpireTime': DateTime.now()
                    .add(const Duration(minutes: 15))
                    .toUtc()
                    .toIso8601String(),
                'refreshToken': 'rt2',
              }),
              200,
            );
          }
          fake.tokens
            ..clear()
            ..addAll(tokens);
          final copy = http.Request(r.method, r.url)
            ..headers.addAll(r.headers)
            ..bodyBytes = r.bodyBytes;
          return http.Response.fromStream(await fake.httpClient().send(copy));
        }),
      );
      await sail.session.start(
        Tokens(
          accessToken: jwt('ada', 'stale'),
          accessTokenExpires: DateTime.now().add(const Duration(minutes: 15)),
          refreshToken: 'rt1',
        ),
      );
      expect((await sail.till.getBalance('USD')).customerId, 'ada');
      expect(requests.map((r) => r.url.host), ['till.test', 'ward.test', 'till.test']);
      expect(sail.session.tokens!.refreshToken, 'rt2');
      expect(
        () => Sail(
          SailConfig(
            ward: Uri.parse('https://ward.test'),
            appId: 'app-1',
            pier: Uri.parse('tcp://pier.test:7000'),
            lark: Uri.parse('https://lark.test'),
          ),
        ).till,
        throwsStateError,
      );
    });
  });

  group('paging', () {
    test('payments and entries walk every page', () async {
      for (var i = 0; i < 5; i++) {
        fake.succeed((await client.topUp(amount: 100 + i, currency: 'USD')).id);
      }
      fake.requests.clear();
      final all = await client.payments(pageSize: 2).toList();
      expect(all.map((p) => p.amount.toInt()), [104, 103, 102, 101, 100]);
      expect(fake.requests.map((r) => r.url.query), [
        'pageSize=2',
        'pageSize=2&pageToken=2',
        'pageSize=2&pageToken=4',
      ]);
      final page = await client.listEntries('USD', pageSize: 3);
      expect(page.entries.map((e) => e.amount.toInt()), [104, 103, 102]);
      expect(page.nextPageToken, '3');
      expect((await client.entries('USD', pageSize: 3).toList()).last.balance, Int64(100));
      final paid = await client.listPayments(status: PaymentStatus.PAYMENT_STATUS_SUCCEEDED);
      expect(fake.requests.last.url.queryParameters['status'], 'PAYMENT_STATUS_SUCCEEDED');
      expect(paid.payments, hasLength(5));
    });
  });

  group('errors', () {
    test('till\'s reasons become codes', () async {
      await expectLater(
        client.getPayment('pay_missing'),
        throwsA(
          isA<SailException>()
              .having((e) => e.code, 'code', 'TILL_NOT_FOUND')
              .having((e) => e.status, 'status', 404),
        ),
      );
      await expectLater(
        client.listPayments(pageToken: 'nope'),
        throwsA(isA<SailException>().having((e) => e.code, 'code', 'TILL_INVALID_PAGE_TOKEN')),
      );
      await client.topUp(amount: 100, currency: 'USD', idempotencyKey: 'k1');
      await expectLater(
        client.topUp(amount: 200, currency: 'USD', idempotencyKey: 'k1'),
        throwsA(
          isA<SailException>()
              .having((e) => e.code, 'code', 'TILL_IDEMPOTENCY_CONFLICT')
              .having((e) => e.status, 'status', 409),
        ),
      );
      fake.failNext.add(
        TillError('TILL_STRIPE_UNAVAILABLE', 503, 'UNAVAILABLE', 'Stripe is unreachable.'),
      );
      final e = await client
          .topUp(amount: 100, currency: 'USD')
          .then<Object>((_) => '', onError: (Object e) => e);
      expect(e, isA<SailException>().having((e) => e.isTransient, 'isTransient', isTrue));
      expect((e as SailException).message, 'Stripe is unreachable.');
      final p = await client.topUp(amount: 300, currency: 'USD');
      fake.succeed(p.id);
      await expectLater(
        client.cancelPayment(p.id),
        throwsA(
          isA<SailException>()
              .having((e) => e.code, 'code', 'TILL_NOT_CANCELABLE')
              .having((e) => e.isTransient, 'isTransient', isFalse),
        ),
      );
      final other = await client.topUp(amount: 400, currency: 'USD');
      expect((await client.cancelPayment(other.id)).status, PaymentStatus.PAYMENT_STATUS_CANCELED);
    });
  });

  group('subscriptions', () {
    test('plans, subscribe, change, cancel, resume and invoices', () async {
      final plans = await client.listPlans();
      expect(plans.map((p) => p.id), ['pro-monthly', 'pro-yearly']);
      expect(plans.first.interval, till.Interval.INTERVAL_MONTH);

      final s = await client.subscribe('pro-monthly', flow: PaymentFlow.checkout);
      final body = jsonDecode(fake.requests.last.body) as Map<String, Object?>;
      expect(body, {
        'planId': 'pro-monthly',
        'flow': 'FLOW_CHECKOUT',
        'idempotencyKey': matches(RegExp(r'^[0-9a-f]{32}$')),
      });
      expect(s.status, SubscriptionStatus.SUBSCRIPTION_STATUS_INCOMPLETE);

      final changed = await client.changePlan(s.id, 'pro-yearly');
      expect(changed.planId, 'pro-yearly');
      expect(fake.requests.last.url.path, '/v1/subscriptions/${s.id}:change');
      expect(jsonDecode(fake.requests.last.body), containsPair('planId', 'pro-yearly'));

      final ending = await client.cancelSubscription(s.id);
      expect(ending.cancelAtPeriodEnd, isTrue);
      expect(jsonDecode(fake.requests.last.body), {'atPeriodEnd': true});
      expect((await client.resumeSubscription(s.id)).cancelAtPeriodEnd, isFalse);

      final invoices = await client.listInvoices(s.id);
      expect(invoices.invoices.single.hostedInvoiceUrl, startsWith('https://invoice.stripe.test/'));
      expect(invoices.invoices.single.status, InvoiceStatus.INVOICE_STATUS_OPEN);

      final now = await client.cancelSubscription(s.id, atPeriodEnd: false);
      expect(now.status, SubscriptionStatus.SUBSCRIPTION_STATUS_CANCELED);
      expect(
        (await client.getSubscription(s.id)).status,
        SubscriptionStatus.SUBSCRIPTION_STATUS_CANCELED,
      );
      expect((await client.listSubscriptions()).subscriptions, hasLength(1));
    });
  });

  group('watch', () {
    test('watchBalance: fetch, pushes, dedupe, reconnect refetch, cancel', () async {
      fake.setBalance('ada', 'USD', 100);
      await conn.open();
      // No polling: what arrives comes by push or by reading on connect.
      await client.close();
      client = newClient(connection: conn, poll: const Duration(hours: 1));
      final seen = <int>[];
      final sub = client.watchBalance('usd').listen((b) => seen.add(b.balance.toInt()));
      await eventually(() => seen.length == 1);
      expect(seen, [100]);

      // A push arrives over pier.
      fake.setBalance('ada', 'USD', 150, push: true);
      await eventually(() => seen.length == 2);
      // The same balance again, and another currency, change nothing.
      fake.setBalance('ada', 'USD', 150, push: true);
      fake.setBalance('ada', 'EUR', 999, push: true);
      await Future<void>.delayed(const Duration(milliseconds: 30));
      expect(seen, [100, 150]);

      // A change while disconnected is read on reconnect.
      final reads = fake.count('/v1/customers/ada/balances/USD');
      pier.offline = true;
      await pier.dropAll();
      fake.setBalance('ada', 'USD', 175, push: true); // lost: nobody is connected
      pier.offline = false;
      await eventually(() => seen.length == 3);
      expect(seen, [100, 150, 175]);
      expect(fake.count('/v1/customers/ada/balances/USD'), greaterThan(reads));

      // A top-up that succeeds pushes the new balance.
      final p = await client.topUp(amount: 25, currency: 'USD');
      fake.succeed(p.id);
      await eventually(() => seen.length == 4);
      expect(seen.last, 200);

      // Canceling stops pushes and reads.
      await sub.cancel();
      final after = fake.count('/v1/customers/ada/balances/USD');
      fake.setBalance('ada', 'USD', 300, push: true);
      await pier.dropAll();
      await eventually(() => conn.isConnected);
      await Future<void>.delayed(const Duration(milliseconds: 100));
      expect(seen, hasLength(4));
      expect(fake.count('/v1/customers/ada/balances/USD'), after);
    });

    test('watchBalance polls while pier is not connected, and stops once it is', () async {
      fake.setBalance('ada', 'USD', 10);
      pier.offline = true;
      unawaited(conn.open().catchError((Object _) {}));
      final seen = <int>[];
      final sub = client.watchBalance('USD').listen((b) => seen.add(b.balance.toInt()));
      await eventually(() => seen.length == 1);
      fake.setBalance('ada', 'USD', 20);
      await eventually(() => seen.length == 2);
      expect(seen, [10, 20]);

      pier.offline = false;
      await eventually(() => conn.isConnected);
      await Future<void>.delayed(const Duration(milliseconds: 20));
      final reads = fake.count('/v1/customers/ada/balances/USD');
      await Future<void>.delayed(const Duration(milliseconds: 200));
      expect(fake.count('/v1/customers/ada/balances/USD'), reads);
      await sub.cancel();
    });

    test('watchBalance without a connection polls, and refetch reads at once', () async {
      fake.setBalance('ada', 'USD', 1);
      final c = TillClient(
        baseUrl: Uri.parse('https://till.test'),
        token: () async => AccessToken(ada, DateTime.now().add(const Duration(minutes: 15))),
        pollInterval: const Duration(hours: 1),
        httpClient: fake.httpClient(),
      );
      final seen = <int>[];
      final sub = c.watchBalance('USD').listen((b) => seen.add(b.balance.toInt()));
      await eventually(() => seen.length == 1);
      fake.setBalance('ada', 'USD', 2);
      c.refetch();
      await eventually(() => seen.length == 2);
      expect(seen, [1, 2]);
      await sub.cancel();
      await c.close();
    });

    test('watch errors: the first failure and lasting ones reach the stream', () async {
      fake.setBalance('ada', 'USD', 5);
      fake.failNext.add(TillError('', 503, 'UNAVAILABLE'));
      final events = <Object>[];
      final sub = client
          .watchBalance('USD')
          .listen(
            (b) => events.add(b.balance.toInt()),
            onError: (Object e) => events.add((e as SailException).code),
          );
      // Not connected: polling recovers.
      await eventually(() => events.length == 2);
      expect(events, ['UNAVAILABLE', 5]);
      fake.failNext.add(TillError('', 503, 'UNAVAILABLE'));
      client.refetch();
      await Future<void>.delayed(const Duration(milliseconds: 20));
      fake.failNext.add(TillError('TILL_FORBIDDEN', 403, 'PERMISSION_DENIED'));
      client.refetch();
      await eventually(() => events.length == 3);
      expect(events, ['UNAVAILABLE', 5, 'TILL_FORBIDDEN']);
      await sub.cancel();
    });

    test('watchPayment ends when the payment succeeds, keeping its client secret', () async {
      await conn.open();
      final p = await client.topUp(amount: 500, currency: 'USD');
      final seen = <Payment>[];
      final done = Completer<void>();
      client.watchPayment(p.id).listen(seen.add, onDone: done.complete);
      await eventually(() => seen.length == 1);
      expect(seen.single.status, PaymentStatus.PAYMENT_STATUS_REQUIRES_PAYMENT);
      fake.succeed(p.id);
      await done.future.timeout(const Duration(seconds: 1));
      expect(seen.map((p) => p.status), [
        PaymentStatus.PAYMENT_STATUS_REQUIRES_PAYMENT,
        PaymentStatus.PAYMENT_STATUS_SUCCEEDED,
      ]);
      expect(seen.last.clientSecret, p.clientSecret);
    });

    test('watchPayment ends at once for a canceled payment', () async {
      final p = await client.topUp(amount: 500, currency: 'USD');
      await client.cancelPayment(p.id);
      final seen = await client.watchPayment(p.id).toList();
      expect(seen.single.status, PaymentStatus.PAYMENT_STATUS_CANCELED);
    });

    test('watchSubscription and watchSubscriptions follow pushes', () async {
      await conn.open();
      final s = await client.subscribe('pro-monthly');
      final one = <SubscriptionStatus>[];
      final lists = <List<String>>[];
      final done = Completer<void>();
      client.watchSubscription(s.id).listen((s) => one.add(s.status), onDone: done.complete);
      final sub = client.watchSubscriptions().listen(
        (l) => lists.add([for (final s in l) '${s.planId}:${s.status.value}']),
      );
      await eventually(() => one.length == 1 && lists.length == 1);

      fake.setSubscription(s.id, SubscriptionStatus.SUBSCRIPTION_STATUS_ACTIVE);
      await eventually(() => one.length == 2 && lists.length == 2);
      expect(lists.last, ['pro-monthly:4']);

      // A subscription made elsewhere arrives by push.
      final other = await client.subscribe('pro-yearly');
      fake.setSubscription(other.id, SubscriptionStatus.SUBSCRIPTION_STATUS_TRIALING);
      await eventually(() => lists.length == 3);
      expect(lists.last, ['pro-yearly:3', 'pro-monthly:4']);

      fake.setSubscription(s.id, SubscriptionStatus.SUBSCRIPTION_STATUS_CANCELED);
      await done.future.timeout(const Duration(seconds: 1));
      expect(one, [
        SubscriptionStatus.SUBSCRIPTION_STATUS_INCOMPLETE,
        SubscriptionStatus.SUBSCRIPTION_STATUS_ACTIVE,
        SubscriptionStatus.SUBSCRIPTION_STATUS_CANCELED,
      ]);
      await eventually(() => lists.length == 4);
      await sub.cancel();
    });

    test('pushesOf filters by service, and lark ignores till', () async {
      await conn.open();
      final tillFrames = <int>[];
      final larkPushes = <LarkPush>[];
      final s1 = conn.pushesOf(16).listen((f) => tillFrames.add(f.command));
      final lark = LarkClient(
        baseUrl: Uri.parse('https://lark.test'),
        token: () async => AccessToken(ada, DateTime.now()),
        connection: conn,
      );
      final s2 = lark.pushes.listen(larkPushes.add);
      fake.setBalance('ada', 'USD', 1, push: true);
      await eventually(() => tillFrames.isNotEmpty);
      expect(tillFrames, [0x00100001]);
      expect(larkPushes, isEmpty);
      expect(TillPush.decode(Frame(FrameKind.push, command: 0x00100009)), isNull);
      await s1.cancel();
      await s2.cancel();
    });

    test('a custom push service', () async {
      fake.service = 0x22;
      final c = TillClient(
        baseUrl: Uri.parse('https://till.test'),
        token: () async => AccessToken(ada, DateTime.now().add(const Duration(minutes: 15))),
        connection: conn,
        pushService: 0x22,
        pollInterval: const Duration(hours: 1),
        httpClient: fake.httpClient(),
      );
      await conn.open();
      final seen = <int>[];
      final sub = c.watchBalance('USD').listen((b) => seen.add(b.balance.toInt()));
      await eventually(() => seen.length == 1);
      fake.setBalance('ada', 'USD', 42, push: true);
      await eventually(() => seen.length == 2);
      expect(seen, [0, 42]);
      await sub.cancel();
      await c.stopWatching();
    });
  });

  group('packs', () {
    test('are listed with the flows of the app\'s till', () async {
      final c = newClient();
      final r = await c.listPacks();
      final p = r.packs.single;
      expect(
        (p.id, p.amount, p.credit, p.userSelectable),
        ('small', Int64(600), Int64(1000), true),
      );
      expect(r.flows.map(PaymentFlow.of), [
        PaymentFlow.checkout,
        PaymentFlow.alipayApp,
        PaymentFlow.wechatApp,
      ]);
      expect(PaymentFlow.of(till.Flow.FLOW_UNSPECIFIED), isNull);
      await c.close();
    });

    test('are bought once per key, with what the flow pays with', () async {
      final c = newClient();
      final a = await c.buyPack('small', flow: PaymentFlow.alipayApp, idempotencyKey: 'k');
      final again = await c.buyPack('small', flow: PaymentFlow.alipayApp, idempotencyKey: 'k');
      expect(again.id, a.id);
      expect(
        (a.orderString, a.amount, a.currency, a.credit),
        ('signed-order-1', Int64(600), 'CNY', Int64(1000)),
      );
      expect(jsonDecode(fake.requests.first.body), {
        'purpose': 'PURPOSE_TOP_UP',
        'flow': 'FLOW_ALIPAY_APP',
        'pack': 'small',
        'idempotencyKey': 'k',
      });
      final w = await c.buyPack('small', flow: PaymentFlow.wechatApp);
      expect(w.wechatApp.prepayId, isNotEmpty);
      final j = await c.buyPack('small', flow: PaymentFlow.wechatJsapi, payerOpenid: 'o1');
      expect(j.jsapi.package, endsWith('/o1'));
      await c.close();
    });

    test('a watched payment keeps what it is paid with', () async {
      final c = newClient(connection: null);
      final p = await c.buyPack('small', flow: PaymentFlow.alipayApp);
      final states = <Payment>[];
      final done = c.watchPayment(p.id).forEach(states.add);
      await Future<void>.delayed(const Duration(milliseconds: 20));
      fake.payments[p.id] = fake.payments[p.id]!.deepCopy()..clearOrderString();
      fake.succeed(p.id);
      c.refetch();
      await done;
      expect(states.map((s) => s.orderString).toSet(), {p.orderString});
      await c.close();
    });
  });

  test('refunds of a payment', () async {
    final c = newClient();
    final p = await c.topUp(amount: 500, currency: 'USD');
    fake.refunds[p.id] = [Refund(id: 're_1', paymentId: p.id, amount: Int64(200))];
    expect((await c.listRefunds(p.id)).single.amount, Int64(200));
    await expectLater(c.listRefunds('pay_other'), throwsA(isA<SailException>()));
    await c.close();
  });

  group('the App Store', () {
    test('says what to sell, to whom, and what is open', () async {
      final c = newClient();
      final a = await c.getAppStoreAccount();
      expect((a.appAccountToken, a.openSubscriptionId), ('token-ada', ''));
      expect(a.environment, AppStoreEnvironment.APP_STORE_ENVIRONMENT_SANDBOX);
      expect(a.products.map((p) => (p.productId, p.pack, p.planId)), [
        ('points.1000', 'small', ''),
        ('pro.month', '', 'pro-monthly'),
      ]);
      final s = await c.subscribe('pro-monthly');
      expect((await c.getAppStoreAccount()).openSubscriptionId, s.id);
      await c.close();
    });

    test('a pack handed in credits once, live, however often', () async {
      await conn.open();
      final credit = <int>[];
      final sub = client.watchBalance('USD').listen((b) => credit.add(b.available.toInt()));
      await eventually(() => credit.isNotEmpty);
      fake.appStore['jws-1'] = (token: 'token-ada', product: 'points.1000');
      fake.failNext.add(TillError('TILL_PROVIDER_UNAVAILABLE', 503, 'UNAVAILABLE'));
      await expectLater(
        client.submitAppStoreTransaction('jws-1'),
        throwsA(isA<SailException>().having((e) => e.isTransient, 'isTransient', isTrue)),
      );
      final first = await client.submitAppStoreTransaction('jws-1');
      final again = await client.submitAppStoreTransaction('jws-1');
      expect(jsonDecode(fake.requests.last.body), {'signedTransaction': 'jws-1'});
      expect((first.hasPayment(), first.hasSubscription()), (true, false));
      expect(again.payment.id, first.payment.id);
      expect(PaymentFlow.of(first.payment.flow), PaymentFlow.appStore);
      await eventually(() => credit.last == 1000);
      await sub.cancel();
    });

    test('a subscription, one of another user, and one too many', () async {
      final c = newClient();
      fake.appStore.addAll({
        'jws-sub': (token: 'token-ada', product: 'pro.month'),
        'jws-bob': (token: 'token-bob', product: 'points.1000'),
        'jws-two': (token: 'token-ada', product: 'pro.month'),
      });
      final s = (await c.submitAppStoreTransaction('jws-sub')).subscription;
      expect(s.provider, PaymentProvider.PROVIDER_APP_STORE);
      expect(s.manageUrl, startsWith('https://apps.apple.com/'));
      for (final (jws, code) in [
        ('jws-bob', 'TILL_FORBIDDEN'),
        ('jws-two', 'TILL_SUBSCRIPTION_EXISTS'),
      ]) {
        await expectLater(
          c.submitAppStoreTransaction(jws),
          throwsA(
            isA<SailException>()
                .having((e) => e.code, 'code', code)
                .having((e) => e.isTransient, 'isTransient', isFalse),
          ),
        );
      }
      await c.close();
    });

    test('starts no payment at till', () async {
      final c = newClient();
      const flow = PaymentFlow.appStore;
      expect(() => c.topUp(amount: 1, currency: 'USD', flow: flow), throwsArgumentError);
      expect(() => c.buyPack('small', flow: flow), throwsArgumentError);
      expect(() => c.subscribe('pro-monthly', flow: flow), throwsArgumentError);
      expect(fake.requests, isEmpty);
      await c.close();
    });
  });
}
