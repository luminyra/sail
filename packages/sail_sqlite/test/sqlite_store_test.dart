import 'dart:io';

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
    expect(schema(), '1');
    expect(SqliteStore.schemaVersion, 1);
    expect(await store.cursor(), 'c1');
    expect((await store.conversationsWithAttribute('agent', 'helper')).single.name, 'help');
    // Opening again migrates nothing more.
    SqliteStore(db);
    expect((await store.conversationsWithAttribute('agent', 'helper')).length, 1);
    // Clearing keeps the schema's version.
    await store.clear();
    expect(schema(), '1');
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
