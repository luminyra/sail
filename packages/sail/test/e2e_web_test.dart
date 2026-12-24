@Tags(['e2e'])
@TestOn('browser')
library;

import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:sail/sail.dart';
import 'package:test/test.dart';

/// A page against the real services through a real quay, for what only a
/// browser enforces: cross-origin requests and ward's cookie. Run by
/// tool/e2e.sh with E2E_WEB=1.
void main() {
  test('a page signs in, chats, reads flags and resumes', () async {
    final channel = spawnHybridUri('support/hybrid_env.dart');
    channel.sink.add(Uri.base.origin);
    final env = (await channel.stream.first)! as Map<Object?, Object?>;
    expect(env['status'], 200);
    final run = DateTime.now().microsecondsSinceEpoch.toRadixString(36);
    const password = 'correct horse battery staple';

    Sail page(String version) => Sail(
      SailConfig.gateway(
        Uri.parse(env['GATEWAY']! as String),
        ward: Uri.parse(env['WARD']! as String),
        appId: env['APP']! as String,
        device: Device(deviceId: 'web-$run', platform: 'web'),
        client: ClientInfo(platform: 'e2e', version: version),
      ),
    );
    final s = page('2.5.0');
    final notices = <Upgrade>[];
    s.upgrades.notices.listen(notices.add);
    await s.ward.register(username: 'web$run', password: password);
    await s.signIn('web$run', password);
    expect(s.session.tokens!.refreshToken, isEmpty, reason: 'it is in ward\'s cookie');
    await s.start();
    final g = await s.sync.createGroup('page', []);
    await s.sync.sendText(g.conversationId, 'from a page');
    await s.sync.flush();
    expect((await s.store.messages(g.conversationId)).last.text, 'from a page');

    // Over HTTP too, with every header that sail sends.
    await s.connection.close();
    expect((await s.lark.getConversation(g.conversationId)).name, 'page');
    expect(await s.bell.getUnreadCount(), 0);
    expect((await s.till.listPacks()).packs, isNotEmpty);
    expect((await s.mast.getFlags()).value('theme', ''), 'dark');
    expect(await s.mast.getFlags(), isNotNull);

    // Writes, which the services take from another origin only through a
    // gateway that is set up for it.
    await s.lark.markRead(g.conversationId, Int64.ONE);
    expect(await s.bell.markAllRead(), 0);
    expect((await s.till.topUp(amount: 500, currency: 'USD')).clientSecret, isNotEmpty);

    if (env['CRATE'] != '') {
      // Across origins twice: to the gateway, and to the storage, in parts.
      final bytes = Uint8List(6 * 1024 * 1024)..fillRange(100, 200, 7);
      final f = await s.crate.upload(
        UploadSource.bytes(bytes),
        purpose: 'picture',
        contentType: 'image/png',
      );
      final d = (await s.crate.getDownloadUrls([f.key])).single;
      expect(await http.readBytes(Uri.parse(d.url)), bytes);
      await s.crate.deleteFile(f.key);
    }
    if (env['MURMUR'] != '') {
      final p = (await s.murmur.createPost(PostContent(text: 'from a page'))).post;
      expect((await s.murmur.addReaction(p.id, 'like')).mine, isTrue);
      await s.murmur.deletePost(p.id);
    }

    // A reloaded page resumes from the cookie.
    final reloaded = page('2.5.0');
    expect(await reloaded.restore(), isTrue);
    expect(reloaded.userId, s.userId);

    if (env['VERSIONS'] != '') {
      expect((notices.single as UpgradeRecommended).recommendedVersion, '3.0.0');
      final old = page('1.0.0');
      expect(await old.restore(), isTrue);
      // The page's WebSocket says nothing; the gateway, asked, does.
      await expectLater(old.connection.open(), throwsA(isA<UpgradeRequiredException>()));
    }
    await reloaded.signOut();
  });
}
