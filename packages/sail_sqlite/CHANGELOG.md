## 0.5.0

- Requires sail 0.5.0.
- `chatList` and `deleteMessages`; schema version 2, to which a database of sail 0.4 is migrated.

## 0.4.0

- `conversationsWithAttribute`, on a new `sail_attributes` table. Opening a database of sail 0.3 migrates it; the schema's version is kept in `sail_meta`.

## 0.3.0

- Requires sail 0.3.0.

## 0.2.0

- Requires sail 0.2.0.

## 0.1.0

- First release: `SqliteStore`, a sail `Store` on package:sqlite3.
