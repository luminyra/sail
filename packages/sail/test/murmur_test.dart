import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:sail/murmur.dart' as murmur;
import 'package:sail/sail.dart';
import 'package:test/test.dart';

/// What murmur would do for the user ada, answering with its JSON.
class FakeMurmur {
  final requests = <http.Request>[];
  final posts = <Map<String, Object?>>[]; // the newest first
  final comments = <Map<String, Object?>>[];
  final byRequest = <String, Map<String, Object?>>{};
  final reactions = <String, Set<String>>{};
  final following = <String>[];
  final reports = <String, Map<String, Object?>>{};

  /// Failures that come after the call took effect, in turn; 0 loses the
  /// answer on the way.
  final failAfter = <(int, String)>[];
  int _n = 0;

  List<String> get calls => [
    for (final r in requests) '${r.method} ${r.url.path}${r.url.hasQuery ? '?${r.url.query}' : ''}',
  ];

  Map<String, Object?> _summary(String post, String reaction) {
    final who = reactions['$post/$reaction'] ?? const {};
    return {
      'reaction': reaction,
      if (who.isNotEmpty) 'count': '${who.length}',
      if (who.contains('ada')) 'mine': true,
    };
  }

  static http.Response _problem(int status, String reason) => http.Response(
    jsonEncode({
      'status': status,
      'code': 'X',
      'details': [
        {
          '@type': 'type.googleapis.com/google.rpc.ErrorInfo',
          'reason': reason,
          'domain': 'murmur.luminyra.dev',
        },
      ],
    }),
    status,
  );

  Map<String, Object?> _page(String field, List<Object?> all, Map<String, String> q) {
    final from = int.parse(q['pageToken'] ?? '0'), size = int.parse(q['pageSize'] ?? '20');
    return {
      field: all.skip(from).take(size).toList(),
      if (all.length > from + size) 'nextPageToken': '${from + size}',
    };
  }

  late final http.Client client = MockClient((r) async {
    requests.add(r);
    final res = _answer(r);
    if (failAfter.isNotEmpty && r.method == 'POST') {
      final (status, reason) = failAfter.removeAt(0);
      if (status == 0) throw http.ClientException('connection lost', r.url);
      return _problem(status, reason);
    }
    return res is http.Response ? res : http.Response(jsonEncode(res), 200);
  });

  Object _once(String request, String field, Map<String, Object?> Function() make) {
    final first = byRequest['$field/$request'];
    if (first != null) return {field: first, 'duplicate': true};
    return {field: byRequest['$field/$request'] = make()};
  }

  Object _answer(http.Request r) {
    final q = r.url.queryParameters;
    final body = r.body.isEmpty ? const <String, Object?>{} : jsonDecode(r.body) as Map;
    switch ((r.method, r.url.pathSegments.sublist(2))) {
      case ('POST', ['feed', 'posts']):
        return _once(body['requestId']! as String, 'post', () {
          final p = {'id': 'pst_${++_n}', 'author': 'ada', 'content': body['content']};
          posts.insert(0, p);
          return p;
        });
      case ('GET', ['feed', 'posts']):
        return _page('posts', posts, q);
      case ('GET', ['feed', 'posts', final id]):
        final p = posts.where((p) => p['id'] == id).firstOrNull;
        return p == null
            ? _problem(404, 'MURMUR_NOT_FOUND')
            : {
                ...p,
                'reactions': [_summary(id, 'like')],
                'commentCount': '${comments.length}',
              };
      case ('DELETE', ['feed', 'posts', final id]):
        posts.removeWhere((p) => p['id'] == id);
        return const <String, Object?>{};
      case ('PUT', ['feed', 'posts', final id, 'reactions', final reaction]):
        (reactions['$id/$reaction'] ??= {}).add('ada');
        return _summary(id, reaction);
      case ('DELETE', ['feed', 'posts', final id, 'reactions', final reaction]):
        reactions['$id/$reaction']?.remove('ada');
        return _summary(id, reaction);
      case ('GET', ['feed', 'posts', final id, 'reactions', final reaction]):
        return _page('userIds', [...?reactions['$id/$reaction']], q);
      case ('POST', ['feed', 'posts', final id, 'comments']):
        return _once(body['requestId']! as String, 'comment', () {
          final c = {
            'id': 'cmt_${++_n}',
            'postId': id,
            'author': 'ada',
            'text': body['text'],
            'replyTo': body['replyTo'],
          };
          comments.add(c);
          return c;
        });
      case ('GET', ['feed', 'posts', _, 'comments']):
        return _page('comments', [
          for (final c in comments)
            if ((q['topLevel'] != 'true' || c['replyTo'] == '') &&
                (q['replyTo'] == null || c['replyTo'] == q['replyTo']))
              c,
        ], q);
      case ('DELETE', ['feed', 'posts', _, 'comments', final id]):
        comments.removeWhere((c) => c['id'] == id);
        return const <String, Object?>{};
      case ('POST', ['feed', 'posts', ...final of, 'reports']):
        final open = reports[of.join('/')];
        if (open != null) return {'report': open, 'duplicate': true};
        final kind = body['kind'];
        if (kind == null) return _problem(400, 'MURMUR_INVALID_ARGUMENT');
        return {
          'report': reports[of.join('/')] = {
            'id': 'rpt_${++_n}',
            'kind': kind,
            'createTime': '2026-12-24T08:00:00Z',
          },
        };
      case ('PUT', ['feed', 'subscriptions', final id]):
        following.insert(0, id);
        return {'userId': id, 'createTime': '2026-12-24T08:00:00Z', 'subscribed': true};
      case ('DELETE', ['feed', 'subscriptions', final id]):
        following.remove(id);
        return const <String, Object?>{};
      case ('GET', ['feed', 'subscriptions']):
        return _page('subscriptions', [
          for (final u in following) {'userId': u, 'subscribed': true},
        ], q);
      case ('GET', ['feed', 'subscribers']):
        return _page('subscribers', [
          for (final u in ['bob', 'carol', 'dave']) {'userId': u},
        ], q);
      case ('GET', ['feed', 'people', final id]):
        return {'userId': id, 'postCount': '10000', 'subscriberCount': '3', 'subscribed': true};
      default:
        return _problem(404, 'NO_ROUTE ${r.method} ${r.url}');
    }
  }
}

void main() {
  late FakeMurmur fake;
  late MurmurClient client;

  setUp(() {
    fake = FakeMurmur();
    client = MurmurClient(
      baseUrl: Uri.parse('https://api.test/murmur'),
      token: () async => AccessToken('at', DateTime.now()),
      retryDelay: const Duration(milliseconds: 2),
      httpClient: fake.client,
    );
  });
  tearDown(() => client.close());

  test('a post with all it can say, by its fields\' JSON', () async {
    final content = PostContent(
      text: 'Hello',
      attachments: [FeedAttachment(key: 'ada/f1', contentType: 'image/webp')],
      tags: ['news'],
      place: 'Here',
      refs: [FeedRef(kind: 'event', id: 'e1', title: 'Party')],
      attributes: {'mood': 'good'}.entries,
      visibility: FeedVisibility.VISIBILITY_AUDIENCES,
      audiences: ['team:7'],
    );
    final p = (await client.createPost(content, requestId: 'r-1')).post;
    expect(p.content, content);
    expect(jsonDecode(fake.requests.single.body), {
      'requestId': 'r-1',
      'content': {
        'text': 'Hello',
        'attachments': [
          {'key': 'ada/f1', 'contentType': 'image/webp'},
        ],
        'tags': ['news'],
        'place': 'Here',
        'refs': [
          {'kind': 'event', 'id': 'e1', 'title': 'Party'},
        ],
        'attributes': {'mood': 'good'},
        'visibility': 'VISIBILITY_AUDIENCES',
        'audiences': ['team:7'],
      },
    });
    final again = await client.createPost(content, requestId: 'r-1');
    expect((again.duplicate, again.post.id), (true, p.id));
    final read = await client.getPost(p.id);
    expect(read.reactions.single.reaction, 'like');
    await client.deletePost(p.id);
    expect(fake.requests.last.body, isEmpty);
    await expectLater(
      client.getPost(p.id),
      throwsA(
        isA<SailException>()
            .having((e) => e.code, 'code', 'MURMUR_NOT_FOUND')
            .having((e) => e.domain, 'domain', 'murmur.luminyra.dev')
            .having((e) => e.kind, 'kind', ErrorKind.notFound),
      ),
    );
  });

  test('a lost answer posts once, under an ID of sail\'s', () async {
    fake.failAfter.addAll([(0, ''), (503, 'UNAVAILABLE')]);
    final r = await client.createPost(PostContent(text: 'once'));
    expect(r.duplicate, isTrue);
    expect(fake.posts.length, 1);
    final ids = {for (final q in fake.requests) (jsonDecode(q.body) as Map)['requestId']};
    expect(ids.single, matches(RegExp(r'^[0-9a-f]{32}$')));
    fake.failAfter.add((0, ''));
    final c = await client.addComment(r.post.id, 'me too');
    expect((c.duplicate, fake.comments.length), (true, 1));
    await client.createPost(PostContent(text: 'once'));
    expect(fake.posts.length, 2, reason: 'another post, another ID');
  });

  test('only what may pass is tried again, and not for ever', () async {
    for (final (status, reason, tries) in [
      (400, 'MURMUR_CONTENT_REJECTED', 1),
      (429, 'MURMUR_RATE_LIMITED', 1),
      (503, 'UNAVAILABLE', 3),
    ]) {
      fake.requests.clear();
      fake.failAfter.addAll([for (var i = 0; i < tries; i++) (status, reason)]);
      await expectLater(
        client.createPost(PostContent(text: 'x')),
        throwsA(isA<SailException>().having((e) => e.code, 'code', reason)),
      );
      expect(fake.requests.length, tries, reason: reason);
    }
  });

  test('lists by every filter, page after page', () async {
    for (var i = 0; i < 5; i++) {
      await client.createPost(PostContent(text: '$i'));
    }
    fake.requests.clear();
    final all = await client.posts(following: true, tags: ['a b', 'ü'], pageSize: 2).toList();
    expect(all.map((p) => p.content.text), ['4', '3', '2', '1', '0']);
    expect(fake.requests.length, 3);
    final first = fake.requests.first.url;
    expect(first.queryParametersAll, {
      'following': ['true'],
      'tags': ['a b', 'ü'],
      'pageSize': ['2'],
    });
    expect(fake.requests.last.url.queryParameters['pageToken'], '4');
    fake.requests.clear();
    // No more is asked for than is listened to.
    await client.posts(author: 'bob', pageSize: 2).take(2).toList();
    await client.listPosts(audience: 'team:7');
    await client.listPosts(reaction: 'save', pageToken: '3');
    await client.listPosts();
    expect(fake.calls, [
      'GET /murmur/v1/feed/posts?pageSize=2&author=bob',
      'GET /murmur/v1/feed/posts?audience=team%3A7',
      'GET /murmur/v1/feed/posts?pageToken=3&reaction=save',
      'GET /murmur/v1/feed/posts',
    ]);
  });

  test('reactions', () async {
    final id = (await client.createPost(PostContent(text: 'x'))).post.id;
    fake.reactions['$id/like'] = {'bob', 'carol'};
    final added = await client.addReaction(id, 'like');
    expect((added.count, added.mine), (Int64(3), true));
    expect(await client.reactors(id, 'like', pageSize: 2).toList(), ['bob', 'carol', 'ada']);
    final removed = await client.removeReaction(id, 'like');
    expect((removed.count, removed.mine), (Int64(2), false));
    expect(fake.calls.where((c) => !c.startsWith('GET')).skip(1), [
      'PUT /murmur/v1/feed/posts/$id/reactions/like',
      'DELETE /murmur/v1/feed/posts/$id/reactions/like',
    ]);
  });

  test('comments and replies', () async {
    final id = (await client.createPost(PostContent(text: 'x'))).post.id;
    final c = (await client.addComment(id, 'first')).comment;
    await client.addComment(id, 'answer', replyTo: c.id);
    await client.addComment(id, 'second');
    Future<List<String>> texts({bool topLevel = false, String replyTo = ''}) => client
        .comments(id, topLevel: topLevel, replyTo: replyTo, pageSize: 1)
        .map((c) => c.text)
        .toList();
    expect(await texts(), ['first', 'answer', 'second']);
    expect(await texts(topLevel: true), ['first', 'second']);
    expect(await texts(replyTo: c.id), ['answer']);
    await client.deleteComment(id, c.id);
    expect(await texts(), ['answer', 'second']);
  });

  test('reports of posts and comments, once also when the answer is lost', () async {
    final r = await client.reportPost('pst_1', kind: 'spam', note: 'ads');
    expect((r.report.kind, r.duplicate), ('spam', false));
    expect(r.report.createTime.toDateTime(), DateTime.utc(2026, 12, 24, 8));
    expect(fake.calls.single, 'POST /murmur/v1/feed/posts/pst_1/reports');
    expect(jsonDecode(fake.requests.single.body), {'kind': 'spam', 'note': 'ads'});
    final again = await client.reportPost('pst_1', kind: 'other');
    expect((again.report, again.duplicate), (r.report, true));

    fake.requests.clear();
    fake.failAfter.add((0, ''));
    final c = await client.reportComment('pst_1', 'cmt_2', kind: 'abuse');
    expect((c.report.kind, fake.reports.length), ('abuse', 2));
    expect(fake.calls.toSet(), {'POST /murmur/v1/feed/posts/pst_1/comments/cmt_2/reports'});
    fake.failAfter.add((400, 'MURMUR_REPORTS_OFF'));
    await expectLater(
      client.reportPost('pst_3', kind: 'spam'),
      throwsA(isA<SailException>().having((e) => e.code, 'code', 'MURMUR_REPORTS_OFF')),
    );
  });

  test('people', () async {
    final s = await client.subscribe('agent:helper');
    expect((s.userId, s.subscribed), ('agent:helper', true));
    expect(fake.requests.last.url.path, '/murmur/v1/feed/subscriptions/agent%3Ahelper');
    await client.subscribe('bob');
    expect((await client.subscriptions().toList()).map((s) => s.userId), ['bob', 'agent:helper']);
    await client.unsubscribe('bob');
    expect((await client.listSubscriptions()).subscriptions.length, 1);
    expect((await client.subscribers(pageSize: 2).toList()).length, 3);
    final p = await client.getPerson('bob');
    expect((p.postCount, p.subscriberCount, p.subscribed), (Int64(10000), Int64(3), true));
    // The whole of murmur's types is in a library of its own.
    expect(murmur.Subscription(), isA<FeedSubscription>());
  });
}
