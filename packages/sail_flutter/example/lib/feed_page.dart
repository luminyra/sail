import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:sail/sail.dart';
import 'package:sail_flutter/sail_flutter.dart';

import 'report_sheet.dart';
import 'words.dart';

/// The newest posts of murmur's feed, or with [post] that post and its
/// comments. What others wrote can be reported.
class FeedPage extends StatefulWidget {
  /// Creates the page.
  const FeedPage({super.key, required this.murmur, required this.userId, this.post});

  /// murmur's client.
  final MurmurClient murmur;

  /// The signed-in user, who does not report their own.
  final String? userId;

  /// The post whose comments to show.
  final Post? post;

  @override
  State<FeedPage> createState() => _FeedPageState();
}

class _FeedPageState extends State<FeedPage> {
  final _text = TextEditingController();
  List<Post> _posts = const [];
  List<Comment> _comments = const [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    String? error;
    try {
      if (widget.post case final p?) {
        _comments = await widget.murmur.comments(p.id).take(100).toList();
      } else {
        _posts = (await widget.murmur.listPosts()).posts;
      }
    } on Exception catch (e) {
      error = failure(e);
    }
    if (!mounted) return;
    setState(() {
      _loading = false;
      _error = error;
    });
  }

  Future<void> _write() async {
    final text = _text.text.trim();
    if (text.isEmpty) return;
    try {
      if (widget.post case final p?) {
        await widget.murmur.addComment(p.id, text);
      } else {
        await widget.murmur.createPost(PostContent(text: text));
      }
      _text.clear();
    } on Exception catch (e) {
      if (mounted) setState(() => _error = failure(e));
      return;
    }
    await _load();
  }

  Widget _entry(
    String author,
    String text,
    String what,
    ReportForm Function() report, {
    VoidCallback? onTap,
  }) => ListTile(
    title: Text(text),
    subtitle: Text(author),
    onTap: onTap,
    trailing: author == widget.userId
        ? null
        : IconButton(
            tooltip: 'Report this $what',
            icon: const Icon(Icons.flag_outlined),
            onPressed: () => unawaited(showReportSheet(context, form: report(), what: what)),
          ),
  );

  Widget _postEntry(Post p, {VoidCallback? onTap}) => _entry(
    p.author,
    p.content.text,
    'post',
    () => ReportForm.post(widget.murmur, p.id),
    onTap: onTap,
  );

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final post = widget.post;
    return Scaffold(
      appBar: AppBar(title: Text(post == null ? 'Feed' : 'Post')),
      body: Column(
        children: [
          Expanded(
            child: RefreshIndicator(
              onRefresh: _load,
              child: ListView(
                children: [
                  if (post != null) ...[_postEntry(post), const Divider(height: 1)],
                  if (_loading)
                    const Padding(
                      padding: EdgeInsets.all(24),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                  if (_error case final e?)
                    Padding(
                      padding: const EdgeInsets.all(24),
                      child: Center(child: Text(e)),
                    ),
                  for (final p in _posts)
                    _postEntry(
                      p,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              FeedPage(murmur: widget.murmur, userId: widget.userId, post: p),
                        ),
                      ),
                    ),
                  for (final c in _comments)
                    _entry(
                      c.author,
                      c.text,
                      'comment',
                      () => ReportForm.comment(widget.murmur, post!.id, c.id),
                    ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _text,
                    decoration: InputDecoration(hintText: post == null ? 'Post' : 'Comment'),
                    onSubmitted: (_) => _write(),
                  ),
                ),
                IconButton(onPressed: _write, icon: const Icon(Icons.send)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
