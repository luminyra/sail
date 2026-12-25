import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sail/sail.dart';
import 'package:sail_example/delete_account_page.dart';
import 'package:sail_example/feed_page.dart';
import 'package:sail_example/inbox_page.dart';
import 'package:sail_flutter/sail_flutter.dart';

/// The services behind one gateway, answering with [routes] by the method
/// and path of a call.
class Platform {
  final calls = <String>[];
  final routes = <String, Object? Function(http.Request r)>{};

  Future<Sail> signedIn() async {
    final sub = base64Url.encode(utf8.encode('{"sub":"ada"}')).replaceAll('=', '');
    final sail = Sail(
      SailConfig.gateway(
        Uri.parse('https://api.test'),
        ward: Uri.parse('https://ward.test'),
        appId: 'app',
        device: const Device(deviceId: 'd'),
      ),
      httpClient: MockClient((r) async {
        final call = '${r.method} ${r.url.path}';
        calls.add(r.body.isEmpty ? call : '$call ${r.body}');
        final answer = routes[call]?.call(r) ?? const <String, Object?>{};
        if (answer is http.Response) return answer;
        return http.Response.bytes(utf8.encode(jsonEncode(answer)), 200);
      }),
    );
    await sail.session.start(
      Tokens(
        accessToken: 'h.$sub.s',
        accessTokenExpires: DateTime.now().add(const Duration(hours: 1)),
        refreshToken: 'r',
      ),
    );
    return sail;
  }
}

http.Response problem(int status, String reason) => http.Response(
  jsonEncode({
    'details': [
      {'reason': reason},
    ],
  }),
  status,
);

void main() {
  late Platform platform;
  setUp(() => platform = Platform());

  String at(Duration d) => DateTime.now().add(d).toUtc().toIso8601String();
  Finder button(String text) => find.ancestor(
    of: find.text(text),
    matching: find.byWidgetPredicate((w) => w is ButtonStyleButton),
  );
  bool enabled(WidgetTester tester, String text) =>
      tester.widget<ButtonStyleButton>(button(text)).enabled;

  testWidgets('the inbox shows what is open, over and settled', (tester) async {
    Map<String, Object?> item(String id, String title, [Map<String, Object?> more = const {}]) => {
      'id': id,
      'title': title,
      'createTime': at(const Duration(hours: -2)),
      'data': {'url': 'https://coffer.test/$id'},
      ...more,
    };
    platform.routes['GET /bell/v1/inbox'] = (_) => {
      'items': [
        item('open', 'Approve a deploy', {'expireTime': at(const Duration(hours: 1))}),
        item('over', 'Approve a refund', {'expireTime': at(const Duration(hours: -1))}),
        item('settled', 'Approved: a query', {
          'expireTime': at(const Duration(hours: 1)),
          'closeTime': at(const Duration(minutes: -5)),
          'outcome': 'approved',
        }),
        item('gone', 'Not yours: a query', {
          'closeTime': at(const Duration(minutes: -5)),
          'outcome': 'withdrawn',
        }),
        item('news', 'Order 7 shipped'),
      ],
      'unreadCount': '5',
    };
    final copied = <Object?>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (
      call,
    ) async {
      if (call.method == 'Clipboard.setData') copied.add((call.arguments as Map)['text']);
      return null;
    });
    final sail = await platform.signedIn();
    final inbox = InboxNotifier(sail.bell);
    await tester.pumpWidget(MaterialApp(home: InboxPage(inbox: inbox)));
    await tester.pumpAndSettle();

    expect(find.textContaining('Answer by'), findsOneWidget);
    expect(find.textContaining('Time ran out'), findsOneWidget);
    expect(find.textContaining('Approved ·'), findsOneWidget);
    expect(find.textContaining('No longer yours to decide'), findsOneWidget);
    for (final (title, open) in [
      ('Approve a deploy', true),
      ('Approve a refund', false),
      ('Approved: a query', false),
      ('Not yours: a query', false),
      ('Order 7 shipped', true),
    ]) {
      final tile = tester.widget<ListTile>(find.widgetWithText(ListTile, title));
      expect((tile.enabled, tile.onTap != null), (open, open), reason: title);
    }
    await tester.tap(find.text('Approved: a query'));
    await tester.pump();
    expect(platform.calls.where((c) => c.contains('markRead')), isEmpty);
    inbox.dispose();
    await sail.bell.close();
  });

  testWidgets('a post and a comment are reported, what is mine is not', (tester) async {
    platform.routes['GET /murmur/v1/feed/posts'] = (_) => {
      'posts': [
        {
          'id': 'p1',
          'author': 'bob',
          'content': {'text': 'Buy this'},
        },
        {
          'id': 'p2',
          'author': 'ada',
          'content': {'text': 'Mine'},
        },
      ],
    };
    platform.routes['GET /murmur/v1/feed/posts/p1/comments'] = (_) => {
      'comments': [
        {'id': 'c1', 'author': 'carol', 'text': 'And this'},
      ],
    };
    var tries = 0;
    platform.routes['POST /murmur/v1/feed/posts/p1/reports'] = (_) =>
        ++tries == 1 ? problem(429, 'MURMUR_RATE_LIMITED') : const <String, Object?>{};
    platform.routes['POST /murmur/v1/feed/posts/p1/comments/c1/reports'] = (_) => {
      'duplicate': true,
    };
    final sail = await platform.signedIn();
    await tester.pumpWidget(
      MaterialApp(
        home: FeedPage(murmur: sail.murmur, userId: 'ada'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byTooltip('Report this post'), findsOneWidget);

    await tester.tap(find.byTooltip('Report this post'));
    await tester.pumpAndSettle();
    expect(enabled(tester, 'Report'), isFalse, reason: 'no kind yet');
    await tester.tap(find.text('Spam or a scam'));
    await tester.enterText(find.byType(TextField).last, 'x' * 501);
    await tester.pump();
    expect(enabled(tester, 'Report'), isFalse, reason: 'too long');
    await tester.enterText(find.byType(TextField).last, 'ads');
    await tester.pump();
    await tester.tap(button('Report'));
    await tester.pumpAndSettle();
    expect(find.text('MURMUR_RATE_LIMITED'), findsOneWidget);
    await tester.tap(button('Report'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Thank you.'), findsOneWidget);
    expect(
      platform.calls.last,
      'POST /murmur/v1/feed/posts/p1/reports {"kind":"spam","note":"ads"}',
    );
    await tester.pumpAndSettle(const Duration(seconds: 5));

    await tester.tap(find.text('Buy this'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Report this comment'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Something else'));
    await tester.pump();
    await tester.tap(button('Report'));
    await tester.pumpAndSettle();
    expect(find.textContaining('You reported this before'), findsOneWidget);
    sail.murmur.close();
  });

  group('deleting the account', () {
    late bool renews;
    late int deleted;
    late Sail sail;

    Future<void> open(WidgetTester tester) async {
      renews = true;
      deleted = 0;
      platform.routes['GET /till/v1/subscriptions'] = (_) => {
        'subscriptions': [
          {
            'id': 'sub_1',
            'planId': 'pro-monthly',
            'status': 'SUBSCRIPTION_STATUS_ACTIVE',
            'provider': 'PROVIDER_APP_STORE',
            'manageUrl': 'https://apps.apple.com/account/subscriptions',
            'currentPeriodEnd': at(const Duration(days: 9)),
            if (!renews) 'cancelAtPeriodEnd': true,
          },
        ],
      };
      sail = await platform.signedIn();
      await tester.pumpWidget(
        MaterialApp(
          home: DeleteAccountPage(sail: sail, onDeleted: () => deleted++),
        ),
      );
      await tester.enterText(find.byType(TextField), 'pw');
      await tester.tap(button('Delete account'));
      await tester.pumpAndSettle();
      expect(find.text('Cancel your subscription first'), findsOneWidget);
      expect(find.textContaining('Renews'), findsOneWidget);
      expect(button('Cancel at Apple'), findsOneWidget);
      expect(platform.calls.any((c) => c.contains('me:delete')), isFalse);
    }

    testWidgets('waits for the user to cancel at Apple', (tester) async {
      await open(tester);
      await tester.tap(button('I canceled it, delete my account'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Apple has not told us yet'), findsOneWidget);
      expect(deleted, 0);
      renews = false;
      await tester.tap(button('I canceled it, delete my account'));
      await tester.pumpAndSettle();
      expect(platform.calls, contains('POST /v1/me:delete {"password":"pw"}'));
      expect((deleted, sail.session.isSignedIn), (1, false));
    });

    testWidgets('goes on without, when the user says so', (tester) async {
      await open(tester);
      platform.routes['POST /v1/me:delete'] = (_) => problem(400, 'INVALID_PASSWORD');
      await tester.tap(button('Delete and keep paying Apple'));
      await tester.pumpAndSettle();
      expect(find.text('INVALID_PASSWORD'), findsOneWidget);
      expect(deleted, 0);
      platform.routes.remove('POST /v1/me:delete');
      await tester.tap(button('Delete and keep paying Apple'));
      await tester.pumpAndSettle();
      expect(deleted, 1);
    });
  });
}
