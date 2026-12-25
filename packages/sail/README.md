# sail

The client SDK of the [Luminyra](https://github.com/luminyra) chat platform, in pure Dart for Flutter, the web, servers and command-line tools. It signs users in with [ward](https://github.com/luminyra/ward), keeps a connection to [pier](https://github.com/luminyra/pier) open, and keeps [lark](https://github.com/luminyra/lark)'s conversations in sync in a local store, with an outbox that sends every message exactly once, takes [till](https://github.com/luminyra/till)'s payments and subscriptions, and reads [bell](https://github.com/luminyra/bell)'s inbox and [mast](https://github.com/luminyra/mast)'s feature flags, uploads files with [crate](https://github.com/luminyra/crate) and posts to [murmur](https://github.com/luminyra/murmur)'s feed, directly or behind one gateway such as [quay](https://github.com/luminyra/quay).

```dart
import 'package:sail/sail.dart';

final sail = Sail(SailConfig.gateway(
  Uri.parse('https://api.example.com'), // lark at /lark, pier at /pier, and so on
  ward: Uri.parse('https://auth.example.com'),
  appId: 'app-id',
  device: Device(deviceId: installationId, platform: 'android'),
));
await sail.signIn('ada', 'correct horse battery');
await sail.start();
sail.sync.events.listen(print);
await sail.sync.sendText(conversationId, 'hi');
```

- `PierConnection`: pier's frames over TCP, TLS or WebSocket, pings, in-band token refresh, and reconnects as each close reason says.
- `SailConfig` and `Sail.upgrades`: each service at an address or prefix of its own, typed errors whoever reports them, and "upgrade required" or "recommended" from the gateway.
- `WardClient` and `Session`: sign-in by password, code, passkey and second factor, single-flight token refresh, push tokens. `AccountClient`: the user's profile, password, second factor, passkeys, devices, organizations and machines.
- `LarkClient`: every lark method with its protobuf types, over the socket when connected and HTTP otherwise.
- `SyncEngine`: cursor sync, gap filling, recalls, edits, reactions, pins, marks and unread counts on all of the user's devices, and an offline outbox.
- `BellClient`: the inbox, unread count, read marks and preferences. `MastClient`: feature flags with `ETag`, and events in batches.
- `CrateClient`: files of any size straight to the storage, in parts, with progress and canceling. `MurmurClient`: posts, reactions, comments, following and reports.
- `TillClient`: till's top-ups, credit packs, prepaid credit and subscriptions for the signed-in user, with `watchBalance`, `watchPayment` and `watchSubscriptions` live from till's pushes. The app pays with Stripe's SDK or Checkout; sail depends on neither.
- `Store` and `MemoryStore`; see [sail_sqlite](https://pub.dev/packages/sail_sqlite) for SQLite and [sail_flutter](https://pub.dev/packages/sail_flutter) for Flutter.

The full guide is in the [repository's README](https://github.com/luminyra/sail#readme).
