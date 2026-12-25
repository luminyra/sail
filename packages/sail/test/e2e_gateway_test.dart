@Tags(['e2e'])
@TestOn('vm')
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:sail/sail.dart';
import 'package:test/test.dart';

/// What sail does with the real services through a real quay, beyond the
/// chat of e2e_test.dart; see tool/e2e.sh.
void main() {
  final env = Platform.environment;
  String need(String k) => env[k] ?? (throw StateError('$k is not set; run tool/e2e.sh'));
  final run = Random().nextInt(1 << 30).toRadixString(36);
  const password = 'correct horse battery staple';
  final versions = env['SAIL_E2E_VERSIONS'] ?? '';

  Uri gateway([String path = '']) => Uri.parse('${need('SAIL_E2E_GATEWAY')}$path');

  Sail client(
    String device, {
    Uri? ward,
    Uri? lark,
    Uri? bell,
    String version = '',
    Set<SailService> hears = ClientInfo.defaultServices,
    http.Client? httpClient,
  }) => Sail(
    SailConfig.gateway(
      gateway(),
      ward: ward ?? Uri.parse(need('SAIL_E2E_WARD')),
      appId: need('SAIL_E2E_APP'),
      lark: lark,
      bell: bell,
      device: Device(deviceId: '$device-$run', platform: 'macos', name: device),
      client: version.isEmpty ? null : ClientInfo(platform: 'e2e', version: version),
      clientHeaders: hears,
    ),
    httpClient: httpClient,
    backoff: const Backoff(initial: Duration(milliseconds: 100), max: Duration(milliseconds: 500)),
  );

  Future<Sail> signUp(String name, {Uri? ward, Uri? bell, String version = ''}) async {
    final s = client('phone-$name', ward: ward, bell: bell, version: version);
    await s.ward.register(username: '$name$run', password: password);
    await s.signIn('$name$run', password);
    return s;
  }

  Future<void> eventually(FutureOr<bool> Function() ok, String what) async {
    for (var i = 0; i < 150; i++) {
      if (await ok()) return;
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }
    fail('timed out waiting for $what');
  }

  Future<Map<String, Object?>> backend(String url, String key, Object body) async {
    final r = await http.post(
      Uri.parse(url),
      headers: {'Authorization': 'Bearer $key', 'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );
    expect(r.statusCode, 200, reason: r.body);
    return jsonDecode(r.body) as Map<String, Object?>;
  }

  Matcher fails(ErrorKind kind, {String? code}) => throwsA(
    isA<SailException>()
        .having((e) => e.kind, 'kind', kind)
        .having((e) => e.code, 'code', code ?? anything),
  );

  group('ward', () {
    test('behind a prefix too: sign in, refresh, sign out', () async {
      final s = await signUp('pre', ward: Uri(path: 'ward'));
      expect(s.config.ward.path, '/ward');
      final first = s.session.tokens!.accessToken;
      await s.session.refresh();
      expect(s.session.tokens!.accessToken, isNot(first));
      expect((await s.account.getProfile()).userId, s.userId);
      await s.signOut();
    });

    test('the account: profile, password, second factor and devices', () async {
      final s = await signUp('acc');
      final a = s.account;
      expect((await a.updateProfile(displayName: 'Ada')).displayName, 'Ada');
      expect((await a.setUsername('acd$run', password: password)).username, 'acd$run');
      await expectLater(
        a.setUsername('ace$run', password: 'not it at all'),
        fails(ErrorKind.refused, code: 'INVALID_PASSWORD'),
      );

      final laptop = client('laptop');
      await laptop.signIn('acd$run', password);
      final sessions = await a.listSessions();
      expect(sessions.map((x) => x.device.name), unorderedEquals(['phone-acc', 'laptop']));
      final other = sessions.singleWhere((x) => !x.current);
      await a.revokeSession(other.sessionId);
      expect((await a.listSessions()).single.current, isTrue);
      await expectLater(laptop.session.refresh(), fails(ErrorKind.unauthenticated));
      expect(laptop.session.isSignedIn, isFalse);

      const better = 'an even better battery staple';
      await a.changePassword(password, better);
      expect((await a.getFactors()).totp, isFalse);
      final totp = await a.enrollTotp(password: better);
      expect(totp.uri, startsWith('otpauth://totp/'));
      await expectLater(a.confirmTotp('000000'), fails(ErrorKind.refused, code: 'INVALID_CODE'));

      expect(await a.listPasskeys(), isEmpty);
      await expectLater(
        a.beginPasskeyRegistration(password: better),
        fails(ErrorKind.refused, code: 'SIGN_IN_METHOD_OFF'),
      );
      expect(await a.listIdentities(), isEmpty);
      expect(await a.listOrganizations(), isEmpty);
      final events = await a.events(pageSize: 3).map((e) => e.type).toList();
      expect(events, containsAll(['registered', 'signed_in', 'password_changed']));

      await a.deleteAccount(password: better);
      await expectLater(client('x').signIn('acd$run', better), fails(ErrorKind.unauthenticated));
      await s.signOut();
    });

    test('organizations and machines that the backend gave the user', () async {
      final s = await signUp('org');
      final base = need('SAIL_E2E_BACKEND_WARD'), key = need('SAIL_E2E_SECRET_KEY');
      final org = await backend('$base/v1/organizations', key, {'name': 'Acme'});
      final id = org['organizationId']! as String;
      await backend('$base/v1/organizations/$id/members/${s.userId}:set', key, {
        'roles': ['owner'],
      });
      await backend('$base/v1/machines', key, {
        'kind': 'agent',
        'displayName': 'Helper',
        'ownerUserId': s.userId,
      });
      final m = (await s.account.listOrganizations()).single;
      expect(
        [m.name, m.roles],
        [
          'Acme',
          ['owner'],
        ],
      );
      await s.session.switchOrganization(id);
      final claims = jsonDecode(
        utf8.decode(
          base64Url.decode(base64Url.normalize(s.session.tokens!.accessToken.split('.')[1])),
        ),
      );
      expect((claims as Map<String, Object?>)['org_id'], id);
      final machine = (await s.account.machines().toList()).single;
      expect(machine.displayName, 'Helper');
      expect((await s.account.disableMachine(machine.machineId)).disabled, isTrue);
      await s.account.deleteMachine(machine.machineId);
      expect(await s.account.machines().toList(), isEmpty);
      await s.signOut();
    });
  });

  group('lark', () {
    test('pins, marks, reactions, clearing and search, on two devices', () async {
      final phone = await signUp('pia');
      final laptop = client('laptop-pia');
      await laptop.signIn('pia$run', password);
      final bob = await signUp('ben');
      await phone.start();
      await laptop.start();
      await bob.start();
      final c = (await bob.sync.createDirectConversation(phone.userId!)).conversationId;
      final g = (await phone.sync.createGroup('crew', [
        bob.userId!,
      ], clientGroupId: 'g-$run')).conversationId;
      Future<Membership?> on(Sail s) async => (await s.store.conversation(c))?.membership;

      await bob.sync.sendText(c, 'the boat leaves at nine');
      await bob.sync.sendText(c, 'bring rope');
      for (final s in [phone, laptop]) {
        await eventually(() async => (await on(s))?.unreadCount == 2, 'both messages');
      }

      // Pinned here, first there.
      await phone.sync.setPinned(g, true);
      await eventually(
        () async => (await laptop.store.chatList()).firstOrNull?.conversationId == g,
        'the pin on the laptop',
      );
      final listed = await phone.lark.listConversations(pinnedFirst: true, includeSummary: true);
      expect(listed.conversations.map((x) => x.conversationId), [g, c]);
      expect(listed.conversations.last.summary.lastMessage.text, 'bring rope');

      // A reaction shows on every device, and counts as no message.
      final boat = (await phone.store.messages(c)).firstWhere((m) => m.text.contains('boat'));
      await phone.sync.addReaction(c, boat.seq, '👍');
      for (final s in [phone, laptop, bob]) {
        await eventually(
          () async => (await s.store.message(c, boat.seq))?.reactions.singleOrNull?.count == 1,
          'the reaction',
        );
      }
      expect((await laptop.store.message(c, boat.seq))!.reactions.single.mine, isTrue);
      expect((await bob.store.message(c, boat.seq))!.reactions.single.mine, isFalse);
      expect((await phone.lark.reactions(c, boat.seq).toList()).single.userId, phone.userId);
      await phone.sync.removeReaction(c, boat.seq, '👍');
      await eventually(
        () async => (await bob.store.message(c, boat.seq))!.reactions.isEmpty,
        'the reaction to go',
      );

      // Read, then marked unread again.
      await phone.sync.markRead(c);
      await eventually(() async => (await on(laptop))!.unreadCount == 0, 'read on the laptop');
      try {
        await phone.sync.markUnread(c);
        await eventually(() async => (await on(laptop))!.markedUnread, 'the mark');
        await laptop.sync.markRead(c);
        await eventually(() async => !(await on(phone))!.markedUnread, 'the mark to go');
        // Hidden, and put back on both devices, without a new message.
        Future<bool> listed(Sail s) async =>
            (await s.store.chatList()).any((x) => x.conversationId == c);
        await phone.sync.hideConversation(c);
        await eventually(() async => !await listed(laptop), 'hidden on the laptop');
        await laptop.sync.unhideConversation(c);
        await eventually(() => listed(phone), 'back on the phone');
        expect((await phone.lark.listConversations()).conversations.length, 2);
        final again = await phone.lark.createGroup('crew', [bob.userId!], clientGroupId: 'g-$run');
        expect(again.conversationId, g);
      } on SailException catch (e) {
        expect(e.code, unsupportedCode);
        markTestSkipped('this lark has no MarkUnread or UnhideConversation');
      }

      final hit = (await phone.lark.search('boat', conversationId: c).toList()).single;
      expect(hit.message.seq, boat.seq);
      final h = hit.highlights.single;
      expect(hit.message.text.substring(h.start, h.end), 'boat');

      await phone.sync.clearHistory(c);
      await eventually(() async => (await laptop.store.messages(c)).isEmpty, 'nothing left');
      expect(await phone.lark.search('boat').toList(), isEmpty);
      expect((await bob.store.messages(c)).length, greaterThan(1));

      // The owner silences the group, then bob alone.
      await phone.sync.setGroupSilence(g, true);
      await eventually(
        () async => (await bob.store.conversation(g))?.silenceAll ?? false,
        'silence',
      );
      final p = await bob.sync.sendText(g, 'hello?');
      await eventually(
        () async =>
            (await bob.store.outbox()).any((x) => x.clientMsgId == p.clientMsgId && x.failed),
        'the refusal',
      );
      await phone.sync.setGroupSilence(g, false);
      final until = DateTime.now().add(const Duration(hours: 1));
      await phone.lark.setMemberSilence(g, bob.userId!, until);
      await eventually(
        () async => (await bob.store.conversation(g))!.membership.hasSilenceUntil(),
        'silenced',
      );
      await phone.lark.setMemberSilence(g, bob.userId!, null);
      await eventually(
        () async => !(await bob.store.conversation(g))!.membership.hasSilenceUntil(),
        'speaking again',
      );
      await phone.sync.disbandGroup(g);
      await eventually(() async => await bob.store.conversation(g) == null, 'no group');
      for (final s in [phone, laptop, bob]) {
        await s.signOut();
      }
    });

    test('over HTTP alone, with a path that needs encoding', () async {
      final s = await signUp('htt');
      final g = await s.lark.createGroup('solo', []);
      await s.lark.addMembers(g.conversationId, ['agent:helper']);
      expect((await s.lark.members(g.conversationId).toList()).length, 2);
      await s.lark.removeMember(g.conversationId, 'agent:helper');
      expect((await s.lark.members(g.conversationId).toList()).length, 1);
      await expectLater(
        s.lark.getConversation(Int64(1)),
        throwsA(
          isA<SailException>()
              .having((e) => e.code, 'code', 'LARK_CONVERSATION_NOT_FOUND')
              .having((e) => e.domain, 'domain', 'lark.luminyra.dev'),
        ),
      );
      await s.signOut();
    });
  });

  test('till: a pack is bought and the credit arrives live', () async {
    final s = await signUp('tia');
    await s.start();
    final offer = await s.till.listPacks();
    expect(offer.packs.single.id, 'small');
    expect(offer.flows.map(PaymentFlow.of), contains(PaymentFlow.paymentIntent));
    final credit = <int>[];
    final watch = s.till.watchBalance('PTS').listen((b) => credit.add(b.available.toInt()));
    final p = await s.till.buyPack('small', idempotencyKey: 'pack-$run');
    expect((await s.till.buyPack('small', idempotencyKey: 'pack-$run')).id, p.id);
    final paid = s.till.watchPayment(p.id).last;
    final r = await http.post(
      Uri.parse(
        '${need('SAIL_E2E_STRIPE')}/fake/payment_intents/'
        '${Uri.encodeComponent(p.clientSecret)}/confirm',
      ),
    );
    expect(r.statusCode, lessThan(300), reason: r.body);
    expect((await paid).status, PaymentStatus.PAYMENT_STATUS_SUCCEEDED);
    await eventually(() => credit.lastOrNull == 1000, 'the credit');
    expect((await s.till.entries('PTS').toList()).single.amount, Int64(1000));
    expect(await s.till.listRefunds(p.id), isEmpty);
    await expectLater(
      s.till.getPayment('pay_00000000000000000000000000'),
      fails(ErrorKind.notFound, code: 'TILL_NOT_FOUND'),
    );
    await watch.cancel();
    await s.signOut();
  });

  // What the services that are not released yet serve; tool/e2e.sh says when
  // it leaves one out.
  bool has(String k) => (env[k] ?? '').isNotEmpty;

  if (has('SAIL_E2E_APPSTORE')) {
    test('till: what StoreKit sold is handed in once, and only by its buyer', () async {
      final s = await signUp('sto');
      final other = await signUp('stp');
      final account = await s.till.getAppStoreAccount();
      expect(account.environment, AppStoreEnvironment.APP_STORE_ENVIRONMENT_SANDBOX);
      expect(account.openSubscriptionId, isEmpty);
      final pack = account.products.singleWhere((p) => p.pack == 'small');
      final plan = account.products.singleWhere((p) => p.planId == 'pro-monthly');
      expect(pack.credit, Int64(1000));

      // As StoreKit does, with the account's token.
      Future<String> buy(AppStoreProduct p) async {
        final r = await http.post(
          Uri.parse('${need('SAIL_E2E_APPSTORE')}/fake/purchases'),
          body: {'product': p.productId, 'token': account.appAccountToken},
        );
        expect(r.statusCode, 200, reason: r.body);
        return (jsonDecode(r.body) as Map<String, Object?>)['signed_transaction']! as String;
      }

      final bought = await buy(pack);
      await expectLater(
        other.till.submitAppStoreTransaction(bought),
        fails(ErrorKind.forbidden, code: 'TILL_FORBIDDEN'),
      );
      final first = await s.till.submitAppStoreTransaction(bought);
      final again = await s.till.submitAppStoreTransaction(bought);
      expect(again.payment.id, first.payment.id);
      expect(PaymentFlow.of(first.payment.flow), PaymentFlow.appStore);
      expect((await s.till.getBalance('PTS')).available, Int64(1000));

      final sub = (await s.till.submitAppStoreTransaction(await buy(plan))).subscription;
      expect(sub.provider, PaymentProvider.PROVIDER_APP_STORE);
      expect(sub.manageUrl, startsWith('https://'));
      expect((await s.till.getAppStoreAccount()).openSubscriptionId, sub.id);
      await expectLater(
        s.till.cancelSubscription(sub.id),
        fails(ErrorKind.refused, code: 'TILL_APP_STORE_MANAGED'),
      );

      // Apple goes on charging after the account is gone: the user hears of
      // it first, until they turned the renewal off.
      final continues = throwsA(
        isA<SubscriptionsContinue>().having((e) => e.subscriptions.single.id, 'id', sub.id),
      );
      await expectLater(s.deleteAccount(password: password), continues);
      expect((await s.account.getProfile()).userId, s.userId);
      expect(await other.till.subscriptionsToCancel(), isEmpty);
      await s.deleteAccount(password: password, acknowledged: [sub.id]);
      expect(s.session.isSignedIn, isFalse);
      await expectLater(
        client('gone').signIn('sto$run', password),
        fails(ErrorKind.unauthenticated),
      );
      await other.signOut();
    });
  }

  if (has('SAIL_E2E_CRATE')) {
    test('crate: files go to the storage whole and in parts, and come back', () async {
      final ada = await signUp('cra', version: '3.0.0');
      final bob = await signUp('crb');
      final small = Uint8List.fromList(List.generate(70000, (i) => i * 7 % 251));
      final a = await ada.crate.upload(
        UploadSource.bytes(small),
        purpose: 'picture',
        contentType: 'image/png',
        name: 'small.png',
      );
      expect((a.uploader, a.status), (ada.userId, FileStatus.FILE_STATUS_READY));

      // Three parts, from a file on disk. The store of E2E_LOCAL fails one.
      final large = Uint8List(12 * 1024 * 1024 + 5);
      for (var i = 0; i < large.length; i++) {
        large[i] = (i ^ (i >> 11)) & 0xff;
      }
      final dir = Directory.systemTemp.createTempSync('sail');
      addTearDown(() => dir.deleteSync(recursive: true));
      final file = File('${dir.path}/large.png')..writeAsBytesSync(large);
      var sent = 0;
      final b = await ada.crate.upload(
        UploadSource(await file.length(), file.openRead),
        purpose: 'picture',
        contentType: 'image/png',
        onProgress: (s, _) => sent = s,
      );
      expect(sent, large.length);
      expect((await ada.crate.files(pageSize: 1).toList()).map((f) => f.key), [b.key, a.key]);

      // Whoever holds the key of a picture may read it; a contract is its
      // uploader's.
      final c = await ada.crate.upload(
        UploadSource.bytes(small),
        purpose: 'contract',
        contentType: 'application/pdf',
      );
      final seen = await bob.crate.getDownloadUrls([a.key, c.key, b.key]);
      expect(seen.map((d) => d.file.key), [a.key, b.key]);
      for (final (d, want) in [(seen.first, small), (seen.last, large)]) {
        final got = await http.get(Uri.parse(d.url));
        expect((got.statusCode, got.headers['content-type']), (200, 'image/png'));
        expect(got.bodyBytes, want);
      }
      await expectLater(
        bob.crate.deleteFile(a.key),
        fails(ErrorKind.forbidden, code: 'CRATE_NOT_YOURS'),
      );
      await expectLater(
        ada.crate.upload(
          UploadSource(200 << 20, (_, _) => const Stream.empty()),
          purpose: 'picture',
          contentType: 'image/png',
        ),
        fails(ErrorKind.refused, code: 'CRATE_TOO_LARGE'),
      );

      // Canceled half way: nothing is left, at crate either.
      final cancel = Completer<void>();
      await expectLater(
        ada.crate.upload(
          UploadSource(large.length, (from, to) {
            return Stream.fromFuture(
              Future.delayed(const Duration(milliseconds: 50), () => large.sublist(from, to)),
            );
          }),
          purpose: 'picture',
          contentType: 'image/png',
          parallel: 1,
          onProgress: (s, _) {
            if (s > 5 << 20 && !cancel.isCompleted) cancel.complete();
          },
          cancel: cancel.future,
        ),
        throwsA(isA<UploadCanceledException>()),
      );
      expect((await ada.crate.files().toList()).length, 3);
      await ada.crate.deleteFile(a.key);
      expect(await bob.crate.getDownloadUrls([a.key]), isEmpty);
      await ada.signOut();
      await bob.signOut();
    });

    test('crate and murmur: what is for backends is not behind the gateway', () async {
      final s = await signUp('bac');
      final token = (await s.session.accessToken()).value;
      for (final path in ['/crate/v1/backend/files', '/murmur/v1/backend/posts/x']) {
        final r = await http.get(gateway(path), headers: {'Authorization': 'Bearer $token'});
        expect(r.statusCode, 404, reason: path);
        expect(r.body, isNot(contains('_FORBIDDEN')), reason: 'the gateway\'s, not the service\'s');
      }
      await s.signOut();
    });
  }

  if (has('SAIL_E2E_MURMUR')) {
    test('murmur: posts, reactions, comments and following', () async {
      final ada = await signUp('mua');
      final bob = await signUp('mub');
      final tag = 'boats $run';
      final content = PostContent(
        text: 'The boat is in.',
        tags: ['#$tag'],
        refs: [FeedRef(kind: 'boat', id: '7', title: 'Seven')],
        attachments: [FeedAttachment(key: '${ada.userId}/x1', contentType: 'image/png')],
      );
      final post = (await ada.murmur.createPost(content, requestId: 'p-$run')).post;
      final again = await ada.murmur.createPost(content, requestId: 'p-$run');
      expect((again.duplicate, again.post.id), (true, post.id));
      // The app lets users post files of their own alone.
      await expectLater(bob.murmur.createPost(content), fails(ErrorKind.refused));

      final found = await bob.murmur.posts(tags: [tag, 'other $run'], pageSize: 1).toList();
      expect(found.single.id, post.id);
      expect(found.single.reactions.map((r) => r.reaction), ['like', 'save']);

      expect((await bob.murmur.addReaction(post.id, 'like')).count, Int64.ONE);
      expect((await bob.murmur.addReaction(post.id, 'save')).mine, isTrue);
      expect(await ada.murmur.reactors(post.id, 'like').toList(), [bob.userId]);
      expect((await bob.murmur.posts(reaction: 'save').toList()).single.id, post.id);
      expect((await bob.murmur.removeReaction(post.id, 'like')).count, Int64.ZERO);

      final c = (await bob.murmur.addComment(post.id, 'Which one?')).comment;
      final r = (await ada.murmur.addComment(post.id, 'Seven', replyTo: c.id)).comment;
      expect(r.replyToAuthor, bob.userId);
      expect((await bob.murmur.comments(post.id, pageSize: 1).toList()).map((x) => x.id), [
        c.id,
        r.id,
      ]);
      expect((await bob.murmur.comments(post.id, topLevel: true).toList()).single.id, c.id);
      await ada.murmur.deleteComment(post.id, c.id);
      expect((await ada.murmur.getPost(post.id)).commentCount, Int64.ONE);

      final report = await bob.murmur.reportPost(post.id, kind: 'spam', note: 'A leak.');
      expect((report.report.kind, report.duplicate), ('spam', false));
      final reported = await bob.murmur.reportPost(post.id, kind: 'other');
      expect((reported.report, reported.duplicate), (report.report, true));
      expect((await bob.murmur.reportComment(post.id, r.id, kind: 'other')).duplicate, isFalse);
      await expectLater(
        bob.murmur.reportPost(post.id, kind: 'boredom'),
        fails(ErrorKind.refused, code: 'MURMUR_INVALID_ARGUMENT'),
      );

      await bob.murmur.subscribe(ada.userId!);
      expect((await bob.murmur.posts(following: true).toList()).single.id, post.id);
      expect((await ada.murmur.subscribers().toList()).single.userId, bob.userId);
      final p = await bob.murmur.getPerson(ada.userId!);
      expect((p.postCount, p.subscriberCount, p.subscribed), (Int64.ONE, Int64.ONE, true));
      await bob.murmur.unsubscribe(ada.userId!);
      expect(await bob.murmur.subscriptions().toList(), isEmpty);

      await ada.murmur.deletePost(post.id);
      await expectLater(
        bob.murmur.getPost(post.id),
        fails(ErrorKind.notFound, code: 'MURMUR_NOT_FOUND'),
      );
      await ada.signOut();
      await bob.signOut();
    });
  }

  test('lark: messages are reported, over pier and HTTP', () async {
    final ada = await signUp('rpa');
    final bob = await signUp('rpb');
    await ada.start();
    final c = (await ada.sync.createDirectConversation(bob.userId!)).conversationId;
    final sent = await bob.lark.sendMessage(
      SendMessageRequest(
        conversationId: c,
        clientMsgId: 'm-$run',
        kind: MessageKind.MESSAGE_KIND_TEXT,
        text: 'Buy this.',
      ),
    );
    final seq = sent.message.seq;
    expect(sent.message.canReport(ada.userId), isTrue);
    final first = await ada.lark.reportMessages(c, [seq], kind: 'spam', note: 'Ads.');
    expect(first.duplicate, isFalse);
    await ada.connection.close();
    final again = await ada.lark.reportMessages(c, [seq], kind: 'other');
    expect((again.reportId, again.duplicate), (first.reportId, true));
    await expectLater(
      bob.lark.reportMessages(c, [seq], kind: 'spam'),
      fails(ErrorKind.refused, code: 'LARK_NOT_REPORTABLE'),
    );
    await ada.signOut();
    await bob.signOut();
  });

  test('bell: the inbox, read marks and preferences', () async {
    final s = await signUp('bel');
    final counts = <int>[];
    final watch = s.bell.watchUnreadCount().listen(counts.add);
    await eventually(() => counts.isNotEmpty, 'the first count');
    for (final order in ['17', '18']) {
      await backend(
        '${need('SAIL_E2E_BACKEND_BELL')}/v1/notifications',
        need('SAIL_E2E_BELL_KEY'),
        {
          'recipient': {'userId': s.userId},
          'template': 'order.shipped',
          'data': {'order': order},
        },
      );
    }
    await eventually(() async => await s.bell.getUnreadCount() == 2, 'both');
    s.bell.refetch();
    await eventually(() => counts.last == 2, 'the watch');
    final items = await s.bell.inbox(pageSize: 1).toList();
    expect(items.map((i) => i.title), ['Order 18 shipped', 'Order 17 shipped']);
    expect(await s.bell.markRead([items.first.id]), 1);
    await eventually(() => counts.last == 1, 'the watch after reading');
    expect(await s.bell.markAllRead(before: items.last.createTime.toDateTime()), 0);
    final p = await s.bell.getPreferences();
    p
      ..timeZone = 'Asia/Shanghai'
      ..quietHours = QuietHours(start: '22:00', end: '07:00')
      ..optOuts.add(OptOut(category: 'orders', channel: Channel.CHANNEL_EMAIL));
    expect(await s.bell.updatePreferences(p), p);
    expect(await s.bell.getPreferences(), p);
    await watch.cancel();
    await s.signOut();
  });

  test('mast: flags for the platform, not again unchanged, and events', () async {
    // Before anybody signed in, by the platform the client names.
    final guest = client('guest', version: '3.0.0');
    final f = await guest.mast.getFlags();
    expect(f.isOn('new-editor'), isTrue);
    expect(f.value('theme', 'light'), 'dark');
    expect(await guest.mast.getFlags(), same(f), reason: 'a 304 through the gateway');
    await guest.mast.track('opened', properties: {'n': 1});
    await guest.mast.exposure('new-editor');
    final r = await guest.mast.flush();
    expect((r.accepted, r.rejected), (2, 0));
    // Signed in, the platform is the token's.
    final s = await signUp('mas');
    expect((await s.mast.getFlags()).isOn('new-editor'), isFalse);
    await s.mast.track('bought', value: 9.5);
    expect((await s.mast.flush()).accepted, 1);
    await s.signOut();
  });

  group('mast: no event is lost, or another user\'s,', () {
    // Whose the events called [prefix] and a letter are at mast, by letter.
    Future<Map<String, String>> stored(String prefix) async {
      final r = await http.get(
        Uri.parse(
          '${need('SAIL_E2E_BACKEND_MAST')}/v1/apps/${need('SAIL_E2E_APP')}/events?env=prod&pageSize=200',
        ),
        headers: {'Authorization': 'Bearer ${need('SAIL_E2E_MAST_KEY')}'},
      );
      expect(r.statusCode, 200, reason: r.body);
      final events = ((jsonDecode(r.body) as Map<String, Object?>)['events']! as List)
          .cast<Map<String, Object?>>()
          .where((e) => '${e['name']}'.startsWith(prefix));
      final by = {
        for (final e in events)
          '${e['name']}'.substring(prefix.length): e['subjectId'] as String? ?? '',
      };
      expect(events.length, by.length, reason: 'each counts once');
      return by;
    }

    Future<(Sail, _Network, String)> start(String name) async {
      final network = _Network();
      final s = client('phone-$name', httpClient: network);
      await s.ward.register(username: '$name$run', password: password);
      await s.signIn('$name$run', password);
      return (s, network, '$name$run.');
    }

    // As when it was got a while ago: the next call needs ward for a new one.
    Future<void> expire(Sail s) {
      final t = s.session.tokens!;
      return s.session.start(
        Tokens(
          accessToken: t.accessToken,
          accessTokenExpires: DateTime.now(),
          refreshToken: t.refreshToken,
          refreshTokenExpires: t.refreshTokenExpires,
        ),
      );
    }

    test('on signing out, with a network and without', () async {
      final (s, network, e) = await start('evo');
      final ada = s.userId!;
      await s.mast.track('${e}a');
      await s.signOut();
      expect(await stored(e), {'a': ada}, reason: 'sent before the session ended');

      await s.signIn('evo$run', password);
      await s.mast.track('${e}b');
      network.down = (r) => r.url.path.startsWith('/mast/');
      await s.signOut();
      network.down = null;
      await s.mast.track('${e}c');
      await s.mast.flush();
      expect(await stored(e), {'a': ada, 'c': ''}, reason: 'b waits for its user');
      await s.signIn('evo$run', password);
      await s.mast.flush();
      expect(await stored(e), {'a': ada, 'b': ada, 'c': ''});
      await s.signOut();
    });

    test('when another user signs in', () async {
      final (s, network, e) = await start('eva');
      final eva = s.userId!;
      await s.ward.register(username: 'evb$run', password: password);
      await s.mast.track('${e}a');
      network.down = (r) => r.url.path.startsWith('/mast/');
      await s.signOut();
      network.down = null;
      await s.signIn('evb$run', password);
      final evb = s.userId!;
      await s.mast.track('${e}b');
      expect((await s.mast.flush()).rejected, 0);
      expect(await stored(e), {'b': evb});
      await s.signOut();
      await s.signIn('eva$run', password);
      s.mast.refetch();
      await eventually(() async => (await stored(e)).length == 2, 'eva\'s event');
      expect(await stored(e), {'a': eva, 'b': evb});
      await s.signOut();
    });

    test('while no token can be had', () async {
      final (s, network, e) = await start('evt');
      final user = s.userId!;
      await expire(s);
      network.down = (r) => r.url.path == '/v1/sessions:refresh';
      await s.mast.track('${e}a');
      await expectLater(s.mast.flush(), throwsA(anything));
      expect(network.refused, greaterThan(0), reason: 'ward was asked');
      expect(s.mast.queued, 1);
      expect(await stored(e), isEmpty);
      network.down = null;
      expect((await s.mast.flush()).accepted, 1);
      expect(await stored(e), {'a': user});
      await s.signOut();
    });

    test('on a 401, with a new token at once and only later', () async {
      final (s, network, e) = await start('evu');
      final user = s.userId!;
      await s.mast.track('${e}a');
      network.spoil = 1;
      expect((await s.mast.flush()).accepted, 1);
      expect(network.unauthorized, 1, reason: 'mast said 401 once');
      await s.mast.track('${e}b');
      network
        ..spoil = 1
        ..down = (r) => r.url.path == '/v1/sessions:refresh';
      await expectLater(s.mast.flush(), throwsA(anything));
      expect((network.unauthorized, s.mast.queued), (2, 1));
      network.down = null;
      expect((await s.mast.flush()).accepted, 1);
      expect(await stored(e), {'a': user, 'b': user});
      // Flags neither: a token that does not hold is not nobody's.
      network.spoil = 1;
      await s.mast.getFlags();
      expect(network.unauthorized, 3);
      await s.signOut();
    });

    test('when the answer is lost, and it is sent again', () async {
      final (s, network, e) = await start('evl');
      final user = s.userId!;
      await s.mast.track('${e}a');
      network.deaf = 1;
      await expectLater(s.mast.flush(), throwsA(anything));
      expect(await stored(e), {'a': user}, reason: 'mast has it');
      expect(s.mast.queued, 1);
      expect((await s.mast.flush()).deduplicated, 1);
      await s.signOut();
      await s.mast.track('${e}b');
      network.deaf = 1;
      await expectLater(s.mast.flush(), throwsA(anything));
      expect((await s.mast.flush()).deduplicated, 1);
      expect(await stored(e), {'a': user, 'b': ''});
    });

    test('while the user\'s token never holds', () async {
      final (s, network, e) = await start('evn');
      final user = s.userId!;
      network.down = (r) => r.url.path.startsWith('/mast/');
      await s.signOut();
      await s.mast.track('${e}a');
      await s.signIn('evn$run', password);
      await s.mast.track('${e}b');
      network
        ..down = null
        ..spoil = 1000;
      await expectLater(s.mast.flush(), throwsA(anything));
      expect(await stored(e), {'a': ''}, reason: 'nobody\'s went all the same');
      network.spoil = 0;
      await s.mast.flush();
      expect(await stored(e), {'a': '', 'b': user});
      await s.signOut();
    });
  });

  group('what the gateway itself says', () {
    test('401 for a token that is not ward\'s', () async {
      final c = BellClient(
        baseUrl: gateway('/bell'),
        token: () async => AccessToken('nobody', DateTime.now()),
      );
      await expectLater(c.getUnreadCount(), fails(ErrorKind.unauthenticated));
      await c.close();
    });

    test('429 past a limit, and 502 or 503 without the service', () async {
      final s = await signUp('lim', bell: Uri(path: 'limited'));
      await s.bell.getUnreadCount();
      await expectLater(s.bell.getUnreadCount(), fails(ErrorKind.rateLimited));
      final down = LarkClient(baseUrl: gateway('/down'), token: s.session.accessToken);
      await expectLater(down.getConversation(Int64.ONE), fails(ErrorKind.unavailable));
      // A prefix that leads nowhere.
      final lost = LarkClient(baseUrl: gateway('/lost'), token: s.session.accessToken);
      await expectLater(
        lost.getConversation(Int64.ONE),
        fails(ErrorKind.refused, code: unsupportedCode),
      );
      await s.signOut();
    });
  });

  // Not a skipped group: the suite runs with --run-skipped.
  if (versions.isEmpty) return;
  group('client versions', () {
    test('below the minimum: every call and pier say to upgrade, once', () async {
      final name = 'old$run';
      await client('setup').ward.register(username: name, password: password);
      final s = client('old', version: '1.9.3+7', hears: {SailService.pier, SailService.lark});
      final notices = <Upgrade>[];
      s.upgrades.notices.listen(notices.add);
      await s.signIn(name, password);
      final tooOld = throwsA(
        isA<UpgradeRequiredException>()
            .having((e) => e.domain, 'domain', 'quay.luminyra.dev')
            .having((e) => e.upgrade.minimumVersion, 'minimum', '2.0.0')
            .having((e) => e.upgrade.platform, 'platform', 'e2e')
            .having((e) => '${e.upgrade.url}', 'url', 'https://example.com/get'),
      );
      await expectLater(s.lark.listConversations(), tooOld);
      await expectLater(s.connection.open(), tooOld);
      expect(s.connection.state, isA<Outdated>());
      await Future<void>.delayed(Duration.zero);
      expect(notices.length, 1);
      // ward, where it hears of the client, refuses too.
      await expectLater(client('old2', version: '1.0.0').signIn(name, password), tooOld);
      await s.signOut();
    });

    test('below the recommended: all works, and the update is told once', () async {
      final name = 'mid$run';
      final s = client('mid', version: '2.10.0');
      final notices = <Upgrade>[];
      s.upgrades.notices.listen(notices.add);
      await s.ward.register(username: name, password: password);
      await s.signIn(name, password);
      await s.start();
      expect(s.connection.isConnected, isTrue);
      final u = notices.single as UpgradeRecommended;
      expect((u.recommendedVersion, '${u.url}'), ('3.0.0', 'https://example.com/get'));
      await s.signOut();
    });

    test('pier alone tells of the update as well', () async {
      final s = client('pie', version: '2.0.0', hears: {SailService.pier});
      final name = 'pie$run';
      await s.ward.register(username: name, password: password);
      await s.signIn(name, password);
      final notice = s.upgrades.notices.first;
      await s.start();
      expect((await notice).recommendedVersion, '3.0.0');
      await s.signOut();
    });
  });
}

/// The device's network, which fails in part.
class _Network extends http.BaseClient {
  final _inner = http.Client();

  /// Which requests do not get through.
  bool Function(http.BaseRequest)? down;

  /// How many of the next requests to mast have a token that does not hold.
  int spoil = 0;

  /// How many of the next answers of mast get lost.
  int deaf = 0;

  /// How many did not get through, and how many mast answered 401.
  int refused = 0, unauthorized = 0;

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    if (down?.call(request) ?? false) {
      refused++;
      throw http.ClientException('no network', request.url);
    }
    final toMast = request.url.path.startsWith('/mast/');
    if (toMast && spoil > 0 && request.headers['Authorization'] != null) {
      spoil--;
      final parts = request.headers['Authorization']!.split('.');
      request.headers['Authorization'] = '${parts[0]}.${parts[1]}.${'A' * parts[2].length}';
    }
    final res = await _inner.send(request);
    if (toMast && res.statusCode == 401) unauthorized++;
    if (toMast && deaf > 0) {
      deaf--;
      await res.stream.drain<void>();
      throw http.ClientException('connection closed', request.url);
    }
    return res;
  }

  /// The clients of a Sail share it, and the test ends with the process.
  @override
  void close() {}
}
