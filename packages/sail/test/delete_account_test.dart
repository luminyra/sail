import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:sail/sail.dart';
import 'package:test/test.dart';

import 'support/fake_till.dart';

/// Deleting the account, with a till that has subscriptions of the App Store.
void main() {
  late FakeTill till;
  late List<String> ward;
  late Sail sail;
  final ada = 'h.${base64Url.encode(utf8.encode('{"sub":"ada"}')).replaceAll('=', '')}.s';

  /// Answers for till instead of the fake.
  late http.Response? tillAnswers;

  Future<Sail> signedIn({bool withTill = true}) async {
    final fake = till.httpClient();
    final s = Sail(
      SailConfig(
        ward: Uri.parse('https://ward.test'),
        till: withTill ? Uri.parse('https://till.test') : null,
        appId: 'app-1',
        device: const Device(deviceId: 'd'),
      ),
      httpClient: MockClient((r) async {
        if (r.url.host == 'till.test') {
          if (tillAnswers case final a?) return a;
          final copy = http.Request(r.method, r.url)..headers.addAll(r.headers);
          if (r.body.isNotEmpty) copy.body = r.body;
          return http.Response.fromStream(await fake.send(copy));
        }
        ward.add('${r.method} ${r.url.path} ${r.body}');
        if (r.url.path == '/v1/me:delete' && !r.body.contains('"right"')) {
          return http.Response(
            '{"code":"X","details":[{"reason":"INVALID_PASSWORD","domain":"ward.luminyra.dev"}]}',
            400,
          );
        }
        return http.Response('{}', 200);
      }),
    );
    await s.session.start(
      Tokens(
        accessToken: ada,
        accessTokenExpires: DateTime.now().add(const Duration(hours: 1)),
        refreshToken: 'rt',
      ),
    );
    return s;
  }

  bool deleted() => ward.any((c) => c.startsWith('POST /v1/me:delete'));

  Future<Subscription> buy() async {
    till.appStore['jws'] = (token: 'token-ada', product: 'pro.month');
    return (await sail.till.submitAppStoreTransaction('jws')).subscription;
  }

  Matcher continues(List<String> ids) => throwsA(
    isA<SubscriptionsContinue>()
        .having((e) => [for (final s in e.subscriptions) s.id], 'ids', ids)
        .having(
          (e) => e.subscriptions.every((s) => s.manageUrl.startsWith('https://apps.apple.com/')),
          'manageUrl',
          isTrue,
        ),
  );

  setUp(() async {
    till = FakeTill()..tokens[ada] = 'ada';
    tillAnswers = null;
    ward = [];
    sail = await signedIn();
  });

  test('tells of an App Store subscription first, then goes on', () async {
    final s = await buy();
    await expectLater(sail.deleteAccount(password: 'right'), continues([s.id]));
    expect((deleted(), sail.session.isSignedIn), (false, true));
    // Another that the user has not been told of stops it as well.
    await expectLater(
      sail.deleteAccount(password: 'right', acknowledged: ['sub_other']),
      continues([s.id]),
    );
    expect(deleted(), isFalse);
    await sail.deleteAccount(password: 'right', acknowledged: [s.id]);
    expect(ward, [
      'POST /v1/me:delete {"password":"right"}',
      startsWith('POST /v1/sessions:logout'),
    ]);
    expect(sail.session.isSignedIn, isFalse);
  });

  test('goes on by itself once the subscription will not renew', () async {
    final s = await buy();
    till.subscriptions[s.id]!.cancelAtPeriodEnd = true;
    expect(await sail.till.subscriptionsToCancel(), isEmpty);
    await sail.deleteAccount(password: 'right');
    expect(deleted(), isTrue);
  });

  test('only those that Apple goes on charging count', () async {
    final s = await buy();
    for (final (status, renews) in [
      (SubscriptionStatus.SUBSCRIPTION_STATUS_TRIALING, true),
      (SubscriptionStatus.SUBSCRIPTION_STATUS_PAST_DUE, true),
      (SubscriptionStatus.SUBSCRIPTION_STATUS_UNPAID, true),
      (SubscriptionStatus.SUBSCRIPTION_STATUS_CANCELED, false),
    ]) {
      till.subscriptions[s.id]!.status = status;
      expect((await sail.till.subscriptionsToCancel()).length, renews ? 1 : 0, reason: '$status');
    }
    // till ends Stripe's itself when ward tells it.
    final stripe = await sail.till.subscribe('pro-monthly');
    till.setSubscription(stripe.id, SubscriptionStatus.SUBSCRIPTION_STATUS_ACTIVE);
    expect(await sail.till.subscriptionsToCancel(), isEmpty);
  });

  test('a wrong password deletes nothing', () async {
    await expectLater(
      sail.deleteAccount(password: 'wrong'),
      throwsA(isA<SailException>().having((e) => e.code, 'code', 'INVALID_PASSWORD')),
    );
    expect(sail.session.isSignedIn, isTrue);
  });

  test('a till that does not answer deletes nothing', () async {
    tillAnswers = http.Response('{"code":"UNAVAILABLE"}', 503);
    await expectLater(
      sail.deleteAccount(password: 'right'),
      throwsA(isA<SailException>().having((e) => e.isTransient, 'isTransient', isTrue)),
    );
    expect(deleted(), isFalse);
  });

  test('without a till, or subscriptions there, nothing is asked', () async {
    for (final answer in [
      // quay's, which has no route to a till: no reason.
      http.Response('{"code":"NOT_FOUND","detail":"no route matches the request"}', 404),
      http.Response('{"code":"X","details":[{"reason":"TILL_UNSUPPORTED"}]}', 400),
    ]) {
      ward.clear();
      tillAnswers = answer;
      await (await signedIn()).deleteAccount(password: 'right');
      expect(deleted(), isTrue);
    }
    ward.clear();
    await (await signedIn(withTill: false)).deleteAccount(password: 'right');
    expect(deleted(), isTrue);
  });
}
