// A headless-SDK demo: sign in with ward, list lark conversations, chat, read
// bell's inbox and murmur's feed, report what others wrote, and delete the
// account.
//
// flutter run -d macos \
//   --dart-define=WARD=http://127.0.0.1:18080 --dart-define=APP=<app id> \
//   --dart-define=GATEWAY=http://127.0.0.1:18000
//
// The gateway serves lark at /lark, pier at /pier, and so on. PIER and LARK name
// addresses of their own instead. tool/e2e.sh with KEEP=1 leaves such a
// stack running.
import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:sail/sail.dart';
import 'package:sail_flutter/sail_flutter.dart';

import 'delete_account_page.dart';
import 'feed_page.dart';
import 'inbox_page.dart';
import 'report_sheet.dart';

const _ward = String.fromEnvironment('WARD', defaultValue: 'http://127.0.0.1:18080');
const _app = String.fromEnvironment('APP');
const _gateway = String.fromEnvironment('GATEWAY', defaultValue: 'http://127.0.0.1:18000');
const _pier = String.fromEnvironment('PIER');
const _lark = String.fromEnvironment('LARK');

void main() => runApp(const ChatApp());

/// The demo app.
class ChatApp extends StatefulWidget {
  /// Creates the app.
  const ChatApp({super.key});

  @override
  State<ChatApp> createState() => _ChatAppState();
}

class _ChatAppState extends State<ChatApp> {
  final sail = Sail(
    SailConfig.gateway(
      Uri.parse(_gateway),
      ward: Uri.parse(_ward),
      appId: _app,
      pier: _pier.isEmpty ? null : Uri.parse(_pier),
      lark: _lark.isEmpty ? null : Uri.parse(_lark),
      device: const Device(deviceId: 'sail-example', platform: 'other', name: 'sail example'),
      client: const ClientInfo(platform: 'other', version: '1.0.0'),
    ),
  );
  SailLifecycle? _lifecycle;
  StreamSubscription<Upgrade>? _upgrades;
  Upgrade? _upgrade;
  bool _signedIn = false;

  @override
  void initState() {
    super.initState();
    // The gateway says each once: too old to go on, or a newer version.
    _upgrades = sail.upgrades.notices.listen((u) => setState(() => _upgrade = u));
  }

  Future<void> _started() async {
    _lifecycle = SailLifecycle(sail.connection, bell: sail.bell);
    unawaited(sail.start().catchError((Object _) {}));
    setState(() => _signedIn = true);
  }

  void _deleted() {
    _lifecycle?.dispose();
    _lifecycle = null;
    setState(() => _signedIn = false);
  }

  @override
  void dispose() {
    _lifecycle?.dispose();
    unawaited(_upgrades?.cancel());
    unawaited(sail.connection.close());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'sail',
    theme: ThemeData(colorSchemeSeed: const Color(0xFFE0785A)),
    builder: (context, page) => switch (_upgrade) {
      UpgradeRequired(:final message) => Scaffold(body: Center(child: Text(message))),
      UpgradeRecommended(:final recommendedVersion) => Column(
        children: [
          MaterialBanner(
            content: Text('Version $recommendedVersion is available.'),
            actions: [
              TextButton(
                onPressed: () => setState(() => _upgrade = null),
                child: const Text('Later'),
              ),
            ],
          ),
          Expanded(child: page!),
        ],
      ),
      null => page!,
    },
    home: _signedIn
        ? ConversationsPage(sail: sail, onDeleted: _deleted)
        : SignInPage(sail: sail, onSignedIn: _started),
  );
}

/// Signs up or in with a username and password.
class SignInPage extends StatefulWidget {
  /// Creates the page.
  const SignInPage({super.key, required this.sail, required this.onSignedIn});

  /// The client.
  final Sail sail;

  /// Called once signed in.
  final Future<void> Function() onSignedIn;

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final _user = TextEditingController();
  final _password = TextEditingController();
  String? _error;

  Future<void> _go({required bool register}) async {
    try {
      if (register) {
        await widget.sail.ward.register(username: _user.text, password: _password.text);
      }
      await widget.sail.signIn(_user.text, _password.text);
      await widget.onSignedIn();
    } on SailException catch (e) {
      setState(() => _error = e.message.isEmpty ? e.code : e.message);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Sign in')),
    body: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          TextField(
            controller: _user,
            decoration: const InputDecoration(labelText: 'Username'),
          ),
          TextField(
            controller: _password,
            obscureText: true,
            decoration: const InputDecoration(labelText: 'Password'),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              FilledButton(onPressed: () => _go(register: false), child: const Text('Sign in')),
              const SizedBox(width: 12),
              OutlinedButton(onPressed: () => _go(register: true), child: const Text('Sign up')),
            ],
          ),
          if (_error != null) Text(_error!, style: const TextStyle(color: Colors.red)),
        ],
      ),
    ),
  );
}

/// The user's conversations, from the store, redrawn on sync events.
class ConversationsPage extends StatefulWidget {
  /// Creates the page.
  const ConversationsPage({super.key, required this.sail, required this.onDeleted});

  /// The client.
  final Sail sail;

  /// Called once the user deleted their account.
  final VoidCallback onDeleted;

  @override
  State<ConversationsPage> createState() => _ConversationsPageState();
}

class _ConversationsPageState extends State<ConversationsPage> {
  List<Conversation> _list = const [];
  PierState _state = const Idle();
  late final _inbox = InboxNotifier(widget.sail.bell);
  final _subs = <StreamSubscription<Object?>>[];

  @override
  void initState() {
    super.initState();
    _subs
      ..add(widget.sail.connection.states.listen((s) => setState(() => _state = s)))
      ..add(
        widget.sail.sync.events.listen((e) {
          if (e is ConversationsChanged) unawaited(_load());
        }),
      );
    unawaited(_load());
  }

  Future<void> _load() async {
    final list = await widget.sail.store.chatList();
    if (mounted) setState(() => _list = list);
  }

  Future<void> _newChat() async {
    final peer = TextEditingController();
    final id = await showDialog<String>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Chat with user ID'),
        content: TextField(controller: peer),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, peer.text), child: const Text('Start')),
        ],
      ),
    );
    if (id == null || id.isEmpty) return;
    await widget.sail.sync.createDirectConversation(id);
  }

  void _show(Widget page) =>
      unawaited(Navigator.push(context, MaterialPageRoute<void>(builder: (_) => page)));

  void _deleteAccount() => _show(
    DeleteAccountPage(
      sail: widget.sail,
      onDeleted: () {
        Navigator.popUntil(context, (route) => route.isFirst);
        widget.onDeleted();
      },
    ),
  );

  @override
  void dispose() {
    for (final s in _subs) {
      unawaited(s.cancel());
    }
    _inbox.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text('Chats · ${widget.sail.userId}'),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(20),
        child: Text('$_state', style: Theme.of(context).textTheme.bodySmall),
      ),
      actions: [
        IconButton(
          tooltip: 'Feed',
          icon: const Icon(Icons.dynamic_feed),
          onPressed: () => _show(FeedPage(murmur: widget.sail.murmur, userId: widget.sail.userId)),
        ),
        ListenableBuilder(
          listenable: _inbox,
          builder: (context, _) => IconButton(
            tooltip: 'Inbox',
            icon: Badge(
              isLabelVisible: _inbox.unreadCount > 0,
              label: Text('${_inbox.unreadCount}'),
              child: const Icon(Icons.notifications_outlined),
            ),
            onPressed: () => _show(InboxPage(inbox: _inbox)),
          ),
        ),
        PopupMenuButton<VoidCallback>(
          onSelected: (action) => action(),
          itemBuilder: (_) => [
            PopupMenuItem(value: _deleteAccount, child: const Text('Delete account')),
          ],
        ),
      ],
    ),
    floatingActionButton: FloatingActionButton(onPressed: _newChat, child: const Icon(Icons.add)),
    body: ListView(
      children: [
        for (final c in _list)
          ListTile(
            title: Text(c.name.isNotEmpty ? c.name : c.peerId),
            subtitle: Text('${c.maxSeq} messages'),
            leading: c.membership.hasPinTime() ? const Icon(Icons.push_pin_outlined) : null,
            trailing: c.membership.unreadCount > 0
                ? Badge(label: Text('${c.membership.unreadCount}'))
                : c.membership.markedUnread
                ? const Badge()
                : null,
            onLongPress: () =>
                widget.sail.sync.setPinned(c.conversationId, !c.membership.hasPinTime()).ignore(),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (_) => ChatPage(sail: widget.sail, conversation: c),
              ),
            ),
          ),
      ],
    ),
  );
}

/// One conversation: its messages, the outbox and a composer.
class ChatPage extends StatefulWidget {
  /// Creates the page.
  const ChatPage({super.key, required this.sail, required this.conversation});

  /// The client.
  final Sail sail;

  /// The conversation.
  final Conversation conversation;

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final _text = TextEditingController();
  List<Message> _messages = const [];
  List<PendingMessage> _pending = const [];
  StreamSubscription<SyncEvent>? _sub;
  // Answers being written, such as an agent's, which grow in place.
  late final _streams = LiveStreamsNotifier(widget.sail.sync, _id);

  Int64 get _id => widget.conversation.conversationId;

  @override
  void initState() {
    super.initState();
    _sub = widget.sail.sync.events.listen((e) {
      if (e is MessagesChanged && e.conversationId == _id || e is OutboxChanged) unawaited(_load());
    });
    unawaited(_load());
  }

  Future<void> _load() async {
    final messages = await widget.sail.sync.history(_id, limit: 100);
    final pending = [
      for (final p in await widget.sail.store.outbox())
        if (p.request.conversationId == _id) p,
    ];
    if (!mounted) return;
    setState(() {
      _messages = messages;
      _pending = pending;
    });
    if (messages.isNotEmpty) {
      unawaited(widget.sail.sync.markRead(_id, messages.last.seq).catchError((Object _) {}));
    }
  }

  Future<void> _send() async {
    final t = _text.text.trim();
    if (t.isEmpty) return;
    _text.clear();
    await widget.sail.sync.sendText(_id, t);
  }

  void _report(Message m) => unawaited(
    showReportSheet(
      context,
      form: ReportForm.messages(widget.sail.lark, _id, [m.seq]),
      what: 'message',
    ),
  );

  @override
  void dispose() {
    unawaited(_sub?.cancel());
    _streams.dispose();
    super.dispose();
  }

  Widget _bubble(
    String sender,
    String text, {
    bool live = false,
    List<ReactionCount> reactions = const [],
    VoidCallback? onReport,
  }) {
    final me = widget.sail.userId;
    return Align(
      alignment: sender == me ? Alignment.centerRight : Alignment.centerLeft,
      child: Chip(
        onDeleted: onReport,
        deleteIcon: const Icon(Icons.flag_outlined, size: 18),
        deleteButtonTooltipMessage: 'Report this message',
        // Bots and agents, by lark's machine prefixes.
        avatar: widget.sail.isMachine(sender) ? const Icon(Icons.smart_toy_outlined) : null,
        label: Text(
          [live ? '$text …' : text, for (final r in reactions) '${r.emoji} ${r.count}'].join('  '),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.conversation.peerId.isNotEmpty
              ? widget.conversation.peerId
              : widget.conversation.name,
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(12),
              children: [
                for (final m in _messages)
                  if (m.isShown)
                    _bubble(
                      m.senderId,
                      m.recalled ? '(recalled)' : '${m.seq}. ${m.text}',
                      reactions: m.reactions,
                      onReport: m.canReport(widget.sail.userId) ? () => _report(m) : null,
                    ),
                ValueListenableBuilder(
                  valueListenable: _streams,
                  builder: (context, live, _) => Column(
                    children: [for (final s in live) _bubble(s.senderId, s.text, live: true)],
                  ),
                ),
                for (final p in _pending)
                  Align(
                    alignment: Alignment.centerRight,
                    child: Chip(
                      label: Text(
                        '${p.request.text} · ${p.failed ? 'failed: ${p.error}' : 'sending'}',
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(controller: _text, onSubmitted: (_) => _send()),
                ),
                IconButton(onPressed: _send, icon: const Icon(Icons.send)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
