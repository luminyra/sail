import 'dart:io';

import 'package:sail_sqlite/sail_sqlite.dart';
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
}
