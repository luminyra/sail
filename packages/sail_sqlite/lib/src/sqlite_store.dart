import 'package:sail/sail.dart';
import 'package:sqlite3/sqlite3.dart';

const _schema = '''
CREATE TABLE IF NOT EXISTS sail_meta (
  key TEXT PRIMARY KEY,
  value TEXT
);
CREATE TABLE IF NOT EXISTS sail_conversations (
  id INTEGER PRIMARY KEY,
  update_seconds INTEGER NOT NULL,
  update_nanos INTEGER NOT NULL,
  data BLOB NOT NULL
);
CREATE TABLE IF NOT EXISTS sail_synced (
  conversation_id INTEGER PRIMARY KEY,
  seq INTEGER NOT NULL
);
CREATE TABLE IF NOT EXISTS sail_messages (
  conversation_id INTEGER NOT NULL,
  seq INTEGER NOT NULL,
  data BLOB NOT NULL,
  PRIMARY KEY (conversation_id, seq)
) WITHOUT ROWID;
CREATE TABLE IF NOT EXISTS sail_outbox (
  client_msg_id TEXT PRIMARY KEY,
  created_us INTEGER NOT NULL,
  attempts INTEGER NOT NULL,
  error TEXT,
  request BLOB NOT NULL
);
CREATE INDEX IF NOT EXISTS sail_outbox_created ON sail_outbox (created_us, client_msg_id);
''';

/// The migrations after [_schema], in order: the schema's version, kept in
/// `sail_meta` under `schema`, is how many have run.
const _migrations = <void Function(Database)>[_addAttributes, _addChatList];

/// Version 1: conversations' attributes, indexed for
/// [SqliteStore.conversationsWithAttribute], filled from the conversations
/// already stored.
void _addAttributes(Database db) {
  db.execute('''
CREATE TABLE IF NOT EXISTS sail_attributes (
  conversation_id INTEGER NOT NULL,
  key TEXT NOT NULL,
  value TEXT NOT NULL,
  PRIMARY KEY (conversation_id, key)
) WITHOUT ROWID;
CREATE INDEX IF NOT EXISTS sail_attributes_key_value ON sail_attributes (key, value);
''');
  for (final r in db.select('SELECT data FROM sail_conversations')) {
    _putAttributes(db, Conversation.fromBuffer(r['data'] as List<int>));
  }
}

void _putAttributes(Database db, Conversation c) {
  final id = c.conversationId.toInt();
  db.execute('DELETE FROM sail_attributes WHERE conversation_id = ?', [id]);
  for (final e in c.attributes.entries) {
    db.execute('INSERT INTO sail_attributes (conversation_id, key, value) VALUES (?, ?, ?)', [
      id,
      e.key,
      e.value,
    ]);
  }
}

/// Version 2: what [SqliteStore.chatList] orders and leaves out by.
///
/// A sail before it passed over what it did not know: that the user pinned,
/// marked or cleared a conversation, and reactions to messages. So the sync
/// starts over, which reads every conversation again, and the messages of
/// conversations with reactions go, to be read again from lark.
void _addChatList(Database db) {
  db.execute('''
ALTER TABLE sail_conversations ADD COLUMN pin_us INTEGER NOT NULL DEFAULT 0;
ALTER TABLE sail_conversations ADD COLUMN hidden INTEGER NOT NULL DEFAULT 0;
CREATE INDEX sail_conversations_list ON sail_conversations
  (hidden, pin_us DESC, update_seconds DESC, update_nanos DESC, id DESC);
''');
  for (final r in db.select('SELECT data FROM sail_conversations')) {
    final c = Conversation.fromBuffer(r['data'] as List<int>);
    db.execute('UPDATE sail_conversations SET pin_us = ?, hidden = ? WHERE id = ?', [
      _pinned(c),
      _hidden(c),
      c.conversationId.toInt(),
    ]);
  }
  final stale = <int>{};
  final st = db.prepare('SELECT conversation_id, data FROM sail_messages');
  final rows = st.selectCursor();
  while (rows.moveNext()) {
    final id = rows.current['conversation_id'] as int;
    if (stale.contains(id)) continue;
    final m = Message.fromBuffer(rows.current['data'] as List<int>);
    if (m.kind == MessageKind.MESSAGE_KIND_REACTION) stale.add(id);
  }
  st.close();
  for (final id in stale) {
    db.execute('DELETE FROM sail_messages WHERE conversation_id = ?', [id]);
    db.execute('DELETE FROM sail_synced WHERE conversation_id = ?', [id]);
  }
  db.execute("DELETE FROM sail_meta WHERE key = 'cursor'");
}

/// When a conversation was pinned, in microseconds, 0 for not.
int _pinned(Conversation c) =>
    c.membership.hasPinTime() ? c.membership.pinTime.toDateTime().microsecondsSinceEpoch : 0;

int _hidden(Conversation c) => c.membership.hidden ? 1 : 0;

/// A [Store] in a SQLite database: a file on native platforms, as
/// `SqliteStore.open('chat.db')`, or any [Database] of package:sqlite3,
/// such as one in memory or, on the web, in IndexedDB through sqlite3's
/// WebAssembly build.
///
/// Conversations and messages are kept as their protobuf encoding, keyed by
/// what sail looks them up by, so that lark's new fields survive without a
/// schema change. What lists are made by is also kept beside it: attributes
/// in a table of their own, for [conversationsWithAttribute], and pins for
/// [chatList]. The tables are prefixed `sail_`, so
/// the database can hold the app's own tables too.
///
/// Opening a database of an older sail migrates it; the schema's version is
/// in `sail_meta` under `schema`.
class SqliteStore implements Store {
  /// Uses [db], creating sail's tables if missing and migrating those of an
  /// older sail.
  SqliteStore(this.db) {
    db.execute('PRAGMA journal_mode = WAL');
    db.execute(_schema);
    _migrate();
  }

  /// The schema version this store writes.
  static int get schemaVersion => _migrations.length;

  void _migrate() {
    _tx(() {
      final r = db.select("SELECT value FROM sail_meta WHERE key = 'schema'");
      final from = r.isEmpty ? 0 : int.parse(r.first['value'] as String);
      if (from > _migrations.length) {
        throw StateError('the database has sail schema $from, newer than this sail\'s');
      }
      for (var v = from; v < _migrations.length; v++) {
        _migrations[v](db);
      }
      db.execute(
        "INSERT INTO sail_meta (key, value) VALUES ('schema', ?) "
        'ON CONFLICT (key) DO UPDATE SET value = excluded.value',
        ['${_migrations.length}'],
      );
    });
  }

  /// Opens or creates the database file at [path].
  factory SqliteStore.open(String path) => SqliteStore(sqlite3.open(path));

  /// Creates a store in memory, which forgets on close.
  factory SqliteStore.inMemory() => SqliteStore(sqlite3.openInMemory());

  /// The database.
  final Database db;

  /// Closes the database.
  void close() => db.close();

  @override
  Future<String?> cursor() async {
    final r = db.select("SELECT value FROM sail_meta WHERE key = 'cursor'");
    return r.isEmpty ? null : r.first['value'] as String?;
  }

  @override
  Future<void> setCursor(String? cursor) async {
    if (cursor == null) {
      db.execute("DELETE FROM sail_meta WHERE key = 'cursor'");
    } else {
      db.execute(
        "INSERT INTO sail_meta (key, value) VALUES ('cursor', ?) "
        'ON CONFLICT (key) DO UPDATE SET value = excluded.value',
        [cursor],
      );
    }
  }

  @override
  Future<void> putConversation(Conversation conversation) async => _tx(() {
    db.execute(
      'INSERT INTO sail_conversations (id, update_seconds, update_nanos, pin_us, hidden, data) '
      'VALUES (?, ?, ?, ?, ?, ?) '
      'ON CONFLICT (id) DO UPDATE SET update_seconds = excluded.update_seconds, '
      'update_nanos = excluded.update_nanos, pin_us = excluded.pin_us, '
      'hidden = excluded.hidden, data = excluded.data',
      [
        conversation.conversationId.toInt(),
        conversation.updateTime.seconds.toInt(),
        conversation.updateTime.nanos,
        _pinned(conversation),
        _hidden(conversation),
        conversation.writeToBuffer(),
      ],
    );
    _putAttributes(db, conversation);
  });

  @override
  Future<Conversation?> conversation(Int64 id) async {
    final r = db.select('SELECT data FROM sail_conversations WHERE id = ?', [id.toInt()]);
    return r.isEmpty ? null : Conversation.fromBuffer(r.first['data'] as List<int>);
  }

  @override
  Future<List<Conversation>> conversations() async => [
    for (final r in db.select(
      'SELECT data FROM sail_conversations ORDER BY update_seconds DESC, update_nanos DESC, id DESC',
    ))
      Conversation.fromBuffer(r['data'] as List<int>),
  ];

  @override
  Future<List<Conversation>> conversationsWithAttribute(String key, String value) async => [
    for (final r in db.select(
      'SELECT c.data FROM sail_conversations c '
      'JOIN sail_attributes a ON a.conversation_id = c.id AND a.key = ? AND a.value = ? '
      'ORDER BY c.update_seconds DESC, c.update_nanos DESC, c.id DESC',
      [key, value],
    ))
      Conversation.fromBuffer(r['data'] as List<int>),
  ];

  @override
  Future<List<Conversation>> chatList({bool includeHidden = false}) async => [
    for (final r in db.select(
      'SELECT data FROM sail_conversations ${includeHidden ? '' : 'WHERE hidden = 0 '}'
      'ORDER BY pin_us DESC, update_seconds DESC, update_nanos DESC, id DESC',
    ))
      Conversation.fromBuffer(r['data'] as List<int>),
  ];

  @override
  Future<void> deleteMessages(Int64 conversationId, Int64 throughSeq) async {
    db.execute('DELETE FROM sail_messages WHERE conversation_id = ? AND seq <= ?', [
      conversationId.toInt(),
      throughSeq.toInt(),
    ]);
  }

  @override
  Future<void> deleteConversation(Int64 id) async {
    _tx(() {
      db.execute('DELETE FROM sail_conversations WHERE id = ?', [id.toInt()]);
      db.execute('DELETE FROM sail_attributes WHERE conversation_id = ?', [id.toInt()]);
      db.execute('DELETE FROM sail_messages WHERE conversation_id = ?', [id.toInt()]);
      db.execute('DELETE FROM sail_synced WHERE conversation_id = ?', [id.toInt()]);
    });
  }

  @override
  Future<void> putMessages(List<Message> messages) async {
    if (messages.isEmpty) return;
    _tx(() {
      final st = db.prepare(
        'INSERT INTO sail_messages (conversation_id, seq, data) VALUES (?, ?, ?) '
        'ON CONFLICT (conversation_id, seq) DO UPDATE SET data = excluded.data',
      );
      try {
        for (final m in messages) {
          st.execute([m.conversationId.toInt(), m.seq.toInt(), m.writeToBuffer()]);
        }
      } finally {
        st.close();
      }
    });
  }

  @override
  Future<Message?> message(Int64 conversationId, Int64 seq) async {
    final r = db.select('SELECT data FROM sail_messages WHERE conversation_id = ? AND seq = ?', [
      conversationId.toInt(),
      seq.toInt(),
    ]);
    return r.isEmpty ? null : Message.fromBuffer(r.first['data'] as List<int>);
  }

  @override
  Future<List<Message>> messages(Int64 conversationId, {Int64? beforeSeq, int limit = 50}) async {
    final rows = db.select(
      'SELECT data FROM sail_messages WHERE conversation_id = ? AND seq < ? ORDER BY seq DESC LIMIT ?',
      [conversationId.toInt(), (beforeSeq ?? Int64.MAX_VALUE).toInt(), limit],
    );
    return [for (final r in rows.reversed) Message.fromBuffer(r['data'] as List<int>)];
  }

  @override
  Future<Int64> syncedSeq(Int64 conversationId) async {
    final r = db.select('SELECT seq FROM sail_synced WHERE conversation_id = ?', [
      conversationId.toInt(),
    ]);
    return r.isEmpty ? Int64.ZERO : Int64(r.first['seq'] as int);
  }

  @override
  Future<void> setSyncedSeq(Int64 conversationId, Int64 seq) async {
    db.execute(
      'INSERT INTO sail_synced (conversation_id, seq) VALUES (?, ?) '
      'ON CONFLICT (conversation_id) DO UPDATE SET seq = excluded.seq',
      [conversationId.toInt(), seq.toInt()],
    );
  }

  @override
  Future<void> putPending(PendingMessage pending) async {
    db.execute(
      'INSERT INTO sail_outbox (client_msg_id, created_us, attempts, error, request) VALUES (?, ?, ?, ?, ?) '
      'ON CONFLICT (client_msg_id) DO UPDATE SET attempts = excluded.attempts, '
      'error = excluded.error, request = excluded.request',
      [
        pending.clientMsgId,
        pending.created.toUtc().microsecondsSinceEpoch,
        pending.attempts,
        pending.error,
        pending.request.writeToBuffer(),
      ],
    );
  }

  @override
  Future<List<PendingMessage>> outbox() async => [
    for (final r in db.select(
      'SELECT created_us, attempts, error, request FROM sail_outbox ORDER BY created_us, client_msg_id',
    ))
      PendingMessage(
        request: SendMessageRequest.fromBuffer(r['request'] as List<int>),
        created: DateTime.fromMicrosecondsSinceEpoch(r['created_us'] as int, isUtc: true),
        attempts: r['attempts'] as int,
        error: r['error'] as String?,
      ),
  ];

  @override
  Future<void> removePending(String clientMsgId) async {
    db.execute('DELETE FROM sail_outbox WHERE client_msg_id = ?', [clientMsgId]);
  }

  @override
  Future<void> clear() async {
    _tx(() {
      db.execute("DELETE FROM sail_meta WHERE key <> 'schema'");
      for (final t in [
        'sail_conversations',
        'sail_attributes',
        'sail_synced',
        'sail_messages',
        'sail_outbox',
      ]) {
        db.execute('DELETE FROM $t');
      }
    });
  }

  void _tx(void Function() f) {
    db.execute('BEGIN IMMEDIATE');
    try {
      f();
      db.execute('COMMIT');
    } catch (_) {
      db.execute('ROLLBACK');
      rethrow;
    }
  }
}
