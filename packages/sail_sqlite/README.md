# sail_sqlite

A SQLite store for [sail](https://pub.dev/packages/sail): conversations, messages, the sync cursor and the outbox of unsent messages survive restarts.

```dart
import 'package:sail/sail.dart';
import 'package:sail_sqlite/sail_sqlite.dart';

final sail = Sail(config, store: SqliteStore.open('${documents.path}/chat.db'));
```

`SqliteStore` takes a file path, `inMemory()`, or any `Database` of [package:sqlite3](https://pub.dev/packages/sqlite3), including its WebAssembly build in the browser. Conversations and messages are kept as their protobuf encoding, keyed by conversation and sequence number, so new lark fields need no schema change; tables are prefixed `sail_`, so the database can hold the app's own tables too.

package:sqlite3 is the most widely used SQLite binding for Dart, maintained alongside drift, and bundles SQLite for every platform. It is kept out of sail's core, which depends only on the Dart team's packages.

See the [repository's README](https://github.com/luminyra/sail#storage).
