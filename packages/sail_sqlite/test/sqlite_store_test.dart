import 'dart:io';

import 'package:protobuf/well_known_types/google/protobuf/timestamp.pb.dart';
import 'package:sail/sail.dart';
import 'package:sail_sqlite/sail_sqlite.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:test/test.dart';

// The conformance suite of sail's own tests.
import '../../sail/test/support/store_conformance.dart';

void main() {
  group('in memory', () => storeConformance(() async => SqliteStore.inMemory()));

  group('in a file', () {
    late Directory dir;
    setUp(() => dir = Directory.systemTemp.createTempSync('sail_sqlite'));
    tearDown(() => dir.deleteSync(recursive: true));
    storeConformance(
      () async => SqliteStore.open('${dir.path}/chat.db'),
      reopen: (s) async {
        (s as SqliteStore).close();
        return SqliteStore.open('${dir.path}/chat.db');
      },
    );
  });

  test('a database of sail 0.3 is migrated, with its attributes', () async {
    final db = sqlite3.openInMemory();
    // sail 0.3's schema, which had no version and no attribute table.
    db.execute('''
CREATE TABLE sail_meta (key TEXT PRIMARY KEY, value TEXT);
CREATE TABLE sail_conversations (
  id INTEGER PRIMARY KEY, update_seconds INTEGER NOT NULL, update_nanos INTEGER NOT NULL,
  data BLOB NOT NULL
);
''');
    final c = Conversation(
      conversationId: Int64(7),
      name: 'help',
      attributes: {'agent': 'helper'}.entries,
    );
    db.execute('INSERT INTO sail_conversations VALUES (7, 0, 0, ?)', [c.writeToBuffer()]);
    db.execute("INSERT INTO sail_meta VALUES ('cursor', 'c1')");
    final store = SqliteStore(db);
    String schema() =>
        db.select("SELECT value FROM sail_meta WHERE key = 'schema'").single['value'] as String;
    expect(schema(), '2');
    expect(SqliteStore.schemaVersion, 2);
    expect(await store.cursor(), isNull, reason: 'syncs anew');
    expect((await store.conversationsWithAttribute('agent', 'helper')).single.name, 'help');
    // Opening again migrates nothing more.
    SqliteStore(db);
    expect((await store.conversationsWithAttribute('agent', 'helper')).length, 1);
    // Clearing keeps the schema's version.
    await store.clear();
    expect(schema(), '2');
    store.close();
  });

  test('a database of sail 0.4 is migrated, with pins and without stale reactions', () async {
    final db = sqlite3.openInMemory();
    // sail 0.4's schema, version 1.
    db.execute('''
CREATE TABLE sail_meta (key TEXT PRIMARY KEY, value TEXT);
CREATE TABLE sail_conversations (
  id INTEGER PRIMARY KEY, update_seconds INTEGER NOT NULL, update_nanos INTEGER NOT NULL,
  data BLOB NOT NULL
);
CREATE TABLE sail_synced (conversation_id INTEGER PRIMARY KEY, seq INTEGER NOT NULL);
CREATE TABLE sail_messages (
  conversation_id INTEGER NOT NULL, seq INTEGER NOT NULL, data BLOB NOT NULL,
  PRIMARY KEY (conversation_id, seq)
) WITHOUT ROWID;
CREATE TABLE sail_outbox (
  client_msg_id TEXT PRIMARY KEY, created_us INTEGER NOT NULL, attempts INTEGER NOT NULL,
  error TEXT, request BLOB NOT NULL
);
CREATE TABLE sail_attributes (
  conversation_id INTEGER NOT NULL, key TEXT NOT NULL, value TEXT NOT NULL,
  PRIMARY KEY (conversation_id, key)
) WITHOUT ROWID;
INSERT INTO sail_meta VALUES ('schema', '1'), ('cursor', 'c1');
INSERT INTO sail_synced VALUES (1, 2), (2, 1), (3, 1);
''');
    for (final (id, membership) in [
      (1, Membership()),
      (2, Membership(pinTime: Timestamp(seconds: Int64(9)))),
      (3, Membership(hidden: true)),
    ]) {
      final c = Conversation(conversationId: Int64(id), membership: membership);
      db.execute('INSERT INTO sail_conversations VALUES (?, ?, 0, ?)', [
        id,
        10 - id,
        c.writeToBuffer(),
      ]);
    }
    for (final m in [
      Message(conversationId: Int64.ONE, seq: Int64.ONE, text: 'hi'),
      Message(
        conversationId: Int64.ONE,
        seq: Int64.TWO,
        kind: MessageKind.MESSAGE_KIND_REACTION,
        targetSeq: Int64.ONE,
      ),
      Message(conversationId: Int64.TWO, seq: Int64.ONE, text: 'kept'),
    ]) {
      db.execute('INSERT INTO sail_messages VALUES (?, ?, ?)', [
        m.conversationId.toInt(),
        m.seq.toInt(),
        m.writeToBuffer(),
      ]);
    }
    final p = SendMessageRequest(clientMsgId: 'x', text: 'queued');
    db.execute("INSERT INTO sail_outbox VALUES ('x', 1, 0, NULL, ?)", [p.writeToBuffer()]);

    final store = SqliteStore(db);
    expect((await store.chatList()).map((c) => c.conversationId.toInt()), [2, 1]);
    expect(await store.cursor(), isNull, reason: 'syncs anew');
    expect(await store.messages(Int64.ONE), isEmpty, reason: 'read again from lark');
    expect(await store.syncedSeq(Int64.ONE), Int64.ZERO);
    expect((await store.messages(Int64.TWO)).single.text, 'kept');
    expect(await store.syncedSeq(Int64.TWO), Int64.ONE);
    expect((await store.outbox()).single.request.text, 'queued');
    // Opening again migrates nothing more.
    await store.setCursor('c2');
    expect(await SqliteStore(db).cursor(), 'c2');
    store.close();
  });

  test('a database of a newer sail is refused', () {
    final db = sqlite3.openInMemory();
    SqliteStore(db);
    db.execute("UPDATE sail_meta SET value = '99' WHERE key = 'schema'");
    expect(() => SqliteStore(db), throwsStateError);
    db.close();
  });
}
