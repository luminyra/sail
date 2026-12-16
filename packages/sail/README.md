# sail

The client SDK of the [Luminyra](https://github.com/luminyra) chat platform, in pure Dart for Flutter, the web, servers and command-line tools. It signs users in with [ward](https://github.com/luminyra/ward), keeps a connection to [pier](https://github.com/luminyra/pier) open, and keeps [lark](https://github.com/luminyra/lark)'s conversations in sync in a local store, with an outbox that sends every message exactly once, and takes [till](https://github.com/luminyra/till)'s payments and subscriptions.

```dart
import 'package:sail/sail.dart';

final sail = Sail(SailConfig(
  ward: Uri.parse('https://auth.example.com'),
  appId: 'app-id',
  pier: Uri.parse('tls://pier.example.com:7000'),
  lark: Uri.parse('https://chat.example.com'),
  device: Device(deviceId: installationId, platform: 'android'),
));
await sail.signIn('ada', 'correct horse battery');
await sail.start();
sail.sync.events.listen(print);
await sail.sync.sendText(conversationId, 'hi');
```

- `PierConnection`: pier's frames over TCP, TLS or WebSocket, pings, in-band token refresh, and reconnects as each close reason says.
- `WardClient` and `Session`: sign-in by password, code and second factor, single-flight token refresh, push tokens.
- `LarkClient`: every lark method with its protobuf types, over the socket when connected and HTTP otherwise.
- `SyncEngine`: cursor sync, gap filling, recall and edit events, unread counts, and an offline outbox.
- `TillClient`: till's top-ups, prepaid credit and subscriptions for the signed-in user, with `watchBalance`, `watchPayment` and `watchSubscriptions` live from till's pushes. The app pays with Stripe's SDK or Checkout; sail depends on neither.
- `Store` and `MemoryStore`; see [sail_sqlite](https://pub.dev/packages/sail_sqlite) for SQLite and [sail_flutter](https://pub.dev/packages/sail_flutter) for Flutter.

The full guide is in the [repository's README](https://github.com/luminyra/sail#readme).
