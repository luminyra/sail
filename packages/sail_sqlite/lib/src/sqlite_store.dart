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

/// A [Store] in a SQLite database: a file on native platforms, as
/// `SqliteStore.open('chat.db')`, or any [Database] of package:sqlite3,
/// such as one in memory or, on the web, in IndexedDB through sqlite3's
/// WebAssembly build.
///
/// Conversations and messages are kept as their protobuf encoding, keyed by
/// what sail looks them up by, so that lark's new fields survive without a
/// schema change. The tables are prefixed `sail_`, so the database can hold
/// the app's own tables too.
class SqliteStore implements Store {
  /// Uses [db], creating sail's tables if missing.
  SqliteStore(this.db) {
    db.execute('PRAGMA journal_mode = WAL');
    db.execute(_schema);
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
  Future<void> putConversation(Conversation conversation) async {
    db.execute(
      'INSERT INTO sail_conversations (id, update_seconds, update_nanos, data) VALUES (?, ?, ?, ?) '
      'ON CONFLICT (id) DO UPDATE SET update_seconds = excluded.update_seconds, '
      'update_nanos = excluded.update_nanos, data = excluded.data',
      [
        conversation.conversationId.toInt(),
        conversation.updateTime.seconds.toInt(),
        conversation.updateTime.nanos,
        conversation.writeToBuffer(),
      ],
    );
  }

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
  Future<void> deleteConversation(Int64 id) async {
    _tx(() {
      db.execute('DELETE FROM sail_conversations WHERE id = ?', [id.toInt()]);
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
      for (final t in [
        'sail_meta',
        'sail_conversations',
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
