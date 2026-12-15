<img align="right" src="https://images.luminyra.dev/luminyra/github/sail/logo-v5.webp" alt="A paper sail with a coral pennant." width="96" height="96">

# sail

sail is the client SDK of the Luminyra chat platform, for Flutter and every other Dart program. It signs users in with [ward](https://github.com/luminyra/ward), keeps one connection to [pier](https://github.com/luminyra/pier) open for hours, and keeps the user's [lark](https://github.com/luminyra/lark) conversations in a local store that stays in step with the server. The app draws the screens; sail does the rest.

- **One code base, every platform.** Pure Dart: iOS, Android, macOS, Windows, Linux and the web. Native apps reach pier over TCP with TLS, browsers over WebSocket, and the API is the same.
- **pier's protocol, exactly.** The 16-byte frames, the Auth frame first, pings at a third of the idle timeout and only when nothing else was sent, the token refreshed in band before it expires, and the reconnect rule of every close reason: back off with jitter after `overloaded`, come back at once after `reconnect`, stop and ask the user to sign in after `session ended`. The codec is checked against vectors written by [moor](https://github.com/luminyra/moor)'s own.
- **ward's sessions.** Password, one-time code and second-factor sign-in, the device that pier keys connections by, tokens refreshed one at a time shortly before they expire, and push tokens registered for the session.
- **All of lark's API, typed.** The protobuf messages of lark's own `.proto` files. The seven chat commands go over the socket while it is up and over HTTP otherwise; conversations, groups, members and uploads go over HTTP.
- **Sync that does not lose messages.** On every connect and every notice, sail asks for what changed since its cursor, fetches what each active conversation has beyond what it holds, and fills any gap in the message numbers. A cursor too old starts over.
- **Sent once, even offline.** Messages wait in an outbox with their own client IDs and go when lark is reachable, by socket or HTTP. A send repeated after a lost answer returns the first message instead of posting again.
- **Offline first.** The store is an interface: in memory, or SQLite with `sail_sqlite`, so conversations, messages, the cursor and the outbox survive restarts.
- **Almost no dependencies.** The core uses only the Dart team's `protobuf`, `http`, `fixnum` and `web` packages. SQLite is a separate package.

<p align="center"><img src="https://images.luminyra.dev/luminyra/github/sail/cover.webp" alt="A paper boat with a coral sail leaves a pier along a dotted route." width="640"></p>

## Contents

- [Status](#status) · [Packages](#packages) · [Quick start](#quick-start) · [Connecting](#connecting) · [Signing in](#signing-in) · [Sync](#sync) · [Sending](#sending)
- [lark's API](#larks-api) · [Storage](#storage) · [Flutter](#flutter) · [Errors](#errors) · [Testing](#testing) · [Limitations](#limitations) · [Development](#development)

## Status

v0.2.0. The API may change before 1.0. Tested with ward v0.12, pier v0.5 and lark v0.10.

## Packages

| Package | What it is |
|---|---|
| [`sail`](packages/sail) | The client: pier's protocol, ward's sessions, lark's API, the sync engine and the in-memory store. Pure Dart. |
| [`sail_sqlite`](packages/sail_sqlite) | A SQLite store, on [`sqlite3`](https://pub.dev/packages/sqlite3). |
| [`sail_flutter`](packages/sail_flutter) | Flutter glue: background state, secure token storage, push tokens. With a demo app in [`example`](packages/sail_flutter/example). |

```yaml
dependencies:
  sail: ^0.2.0
  sail_sqlite: ^0.2.0   # to keep chats offline
  sail_flutter: ^0.2.0  # in a Flutter app
```

## Quick start

```dart
import 'package:sail/sail.dart';
import 'package:sail_sqlite/sail_sqlite.dart';

final sail = Sail(
  SailConfig(
    ward: Uri.parse('https://auth.example.com'),
    appId: '01J9ZQ4M3V6B7N8P9R0S1T2U3W',
    pier: Uri.parse('tls://pier.example.com:7000'), // wss://pier.example.com/ in a browser
    lark: Uri.parse('https://chat.example.com'),
    device: Device(deviceId: installationId, platform: 'ios', name: "Ada's iPhone"),
  ),
  store: SqliteStore.open('${documents.path}/chat.db'),
);

if (!await sail.restore()) await sail.signIn('ada', 'correct horse battery');
await sail.start();

sail.sync.events.listen((event) => switch (event) {
  ConversationsChanged() => redrawList(),
  MessagesChanged(:final conversationId) => redrawChat(conversationId),
  _ => null,
});

final chats = await sail.store.conversations();
final chat = await sail.lark.createDirectConversation('bob');
await sail.sync.sendText(chat.conversationId, 'hi');
```

<p align="center"><a href="https://images.luminyra.dev/luminyra/github/sail/demo.webp"><img src="https://images.luminyra.dev/luminyra/github/sail/demo.webp" alt="ada sends while bob is offline; bob reconnects, syncs from his cursor, pulls messages 3 to 7 and holds 1 to 8 without gaps." width="960"></a></p>

## Connecting

`PierConnection` is the socket. `Sail` makes one; you can use it alone with any token source:

```dart
final conn = PierConnection(uri: Uri.parse('tls://pier.example.com:7000'), token: session.accessToken);
conn.states.listen(print); // Connecting(0), Connected(sess-…), Waiting(…), Stopped(session-ended, …)
await conn.open();
final reply = await conn.request(0x00010004, SyncRequest().writeToBuffer());
conn.pushes.listen((frame) => …);
```

- **Addresses.** `tcp://host:port` and `tls://host:port` for native apps; `ws://` and `wss://` for browsers, or for native apps behind an HTTP-only proxy.
- **States.** `Connecting`, `Connected` with pier's welcome (idle timeout, server time, session), `Waiting` before the next attempt with the reason the last one ended, and `Stopped` for good. `open` completes when connected and fails with `DisconnectedException` when pier refuses for good.
- **Reconnecting.** After `expired`, `reconnect` (at once, with up to a second of jitter), `overloaded`, `idle`, application reasons 100 to 499, and a dropped socket: with `Backoff`, 0.5 s doubled up to 30 s, each scaled by a random factor between 0.5 and 1. Every other reason stops: `unauthorized`, `replaced`, `kicked`, `protocol`, and pier's `session ended`, `user deleted` and `user disabled`, whose `needsSignIn` is true. `reconnectNow` skips the wait, such as when the network comes back.
- **Keeping alive.** A ping when nothing was sent for a third of the idle timeout. pier never pings, so the radio sleeps.
- **Refreshing.** A Refresh frame one minute before the token's expiry, with a fresh token from the token source. A refused refresh keeps the connection, and sail tries once more halfway to the expiry.
- **Requests.** `request` matches the response by ID and fails after `requestTimeout`, 15 s, with `SAIL_TIMEOUT`; the request may still have been processed. Requests fail at once with `DisconnectedException` while not connected, and pending ones fail when the connection drops.
- **Background.** `setBackground(true)` tells pier the app went to the background with the socket still open, so that lark sends push notifications instead of frames. sail repeats it after reconnecting.

## Signing in

`WardClient` calls ward's HTTP/JSON API for one app; `Session` keeps the tokens.

```dart
try {
  await sail.signIn('ada@example.com', password);
} on SecondFactorRequired catch (c) {
  await sail.session.start(await sail.ward.verifyFactor(c.challengeId, totpCode));
}

final sent = await sail.ward.sendCode('+8613800138000');   // sign in by code
await sail.session.start(await sail.ward.signInWithCode(sent.challengeId, code, device: config.device));

await sail.ward.register(username: 'ada', password: password); // sign up
```

`Session.accessToken` returns a token valid for at least 90 more seconds, refreshing first, and concurrent callers share one refresh, since each refresh token works once. A refresh that ward refuses with 401 clears the tokens and fires `signedOut`. Tokens are kept by a `TokenStore`: in memory by default, in the platform's secure storage with `sail_flutter`.

In a browser, ward keeps the refresh token in an HttpOnly cookie that Dart code cannot read. sail's default client there sends credentials, as `fetch` does with `credentials: "include"`, so the cookie travels with sign-in, refresh and sign-out: `Tokens.refreshToken` is empty, `Session` refreshes with the cookie, and `restore`, `Session.resume`, signs a reloaded page back in from it. Two things on ward's side make that work: the page's origin must be one of the app's allowed origins (`origins` on the app, such as `https://chat.example.com` or `http://localhost:5173` while developing), and the page must be on the same site as ward, such as `chat.example.com` next to `auth.example.com`, because the cookie is `SameSite=Strict`. Pages elsewhere sign in with ward's OpenID Connect login instead.

## Sync

`SyncEngine`, `sail.sync`, keeps the `Store` in step with lark:

1. **First start.** A `Sync` with an empty cursor returns a cursor of the present. Then sail lists the conversations and fetches the newest `initialMessages`, 20, of each. Older ones load on demand with `history`.
2. **Every connect, and every `ChangeNotice`.** `Sync(cursor)` returns the user's changes (joined, left, removed, role changed, muted, read, hidden, disbanded) and the conversations with activity. sail applies the changes, and for each active conversation fetches from the last number it holds up to `max_seq`, in pages of `pageSize`, 100. A gap larger than `maxCatchUp`, 1000, fetches only the newest and leaves the rest to `history`.
3. **Pushes.** A `MessagePush` with the next number is stored; one further ahead fetches the gap first. A `ConversationNotice`, which large groups get instead of messages, fetches up to its `max_seq`. Recall and edit events change their target message. Read receipts and typing notices pass through as `ReadBy` and `Typing` events.
4. **An expired cursor**, `LARK_CURSOR_EXPIRED`, starts over from step 1.

Unread counts follow lark's: messages from others, of text to custom kinds, after the read position. `markRead` moves it on lark and in the store.

`events` tells the app what changed: `ConversationsChanged`, `MessagesChanged`, `OutboxChanged`, `ReadBy` and `Typing`.

## Sending

```dart
final pending = await sail.sync.sendText(conversationId, 'hi', mentions: ['bob']);
await sail.sync.send(SendMessageRequest(peerId: 'bob', kind: MessageKind.MESSAGE_KIND_TEXT, text: 'hi'));
```

`send` gives the message a random 128-bit `clientMsgId`, unless it has one, stores it in the outbox and sends the outbox in order: over the socket when connected, over HTTP otherwise. lark answers a repeated `clientMsgId` with the first message, so a retry after a lost answer never posts twice. A failure that may pass (no connection, a timeout, `PIER_*`, 5xx, 429) stops the flush and retries after 2, 4, … up to 60 seconds, and on the next connect. A failure that will not, such as `NOT_FOUND` or `PERMISSION_DENIED`, marks the message with its code and moves on; the app shows it and calls `retry` or `discard`.

## lark's API

`LarkClient`, `sail.lark`, has every method of lark's `ChatService`, with the generated protobuf types, which `package:sail/sail.dart` exports:

Every method goes over the socket while it is connected and over HTTP otherwise: `sendMessage`, `markRead`, `typing`, `sync`, `pullMessages`, `recallMessage`, `editMessage`, `createDirectConversation`, `createGroup`, `getConversation`, `listConversations` and `conversations()`, `updateGroup`, `disbandGroup`, `hideConversation`, `setMuted`, `listMembers`, `addMembers`, `removeMember`, `leaveConversation`, `setMemberRole`, `transferOwnership`, `createUpload` and `getDownloadUrl`. lark 0.10 serves them all over pier; an older lark answers the conversation and member methods with `LARK_UNKNOWN_COMMAND`, and sail asks it over HTTP instead.

`pushes` decodes lark's push frames into `MessagePushed`, `ConversationNoticed`, `ReadReceipted`, `TypingNoticed` and `ChangeNoticed`. To send a file, `sendAttachment` does the three steps: it asks lark for a presigned PUT, sends the bytes straight to the store with the signed headers, reporting progress, and sends the message with the key, under a `clientMsgId` that makes a retry post once. `upload` does the first two for a stream of known size and returns the `Attachment`, for messages the app builds itself:

```dart
await sail.lark.sendAttachment(conversationId, clientMsgId, MessageKind.MESSAGE_KIND_IMAGE, 'image/png', bytes,
    width: 1200, height: 800, onProgress: (sent, total) => print('$sent / $total'));
final link = await sail.lark.getDownloadUrl(conversationId, key); // a short-lived GET URL
```

The store must answer CORS for browsers: allow `PUT` and the signed headers from the app's origins.

## Storage

```dart
abstract interface class Store {
  Future<String?> cursor();                 Future<void> setCursor(String? cursor);
  Future<void> putConversation(Conversation c);  Future<List<Conversation>> conversations(); …
  Future<void> putMessages(List<Message> m);     Future<List<Message>> messages(Int64 id, {Int64? beforeSeq, int limit}); …
  Future<Int64> syncedSeq(Int64 id);         Future<void> setSyncedSeq(Int64 id, Int64 seq);
  Future<void> putPending(PendingMessage p); Future<List<PendingMessage>> outbox(); …
}
```

- `MemoryStore` keeps everything in memory.
- `SqliteStore` from `sail_sqlite` keeps it in SQLite: `SqliteStore.open(path)`, `SqliteStore.inMemory()`, or any `Database` of package:sqlite3, including its WebAssembly build in the browser. Conversations and messages are stored as their protobuf encoding, keyed by what sail looks them up by, so new lark fields need no schema change. Tables are prefixed `sail_`. sqlite3 is the most used SQLite binding for Dart, maintained with drift, and bundles SQLite for every platform; it is the only third-party package in sail, and it stays out of the core.

A store of your own should pass the conformance suite in [`packages/sail/test/support/store_conformance.dart`](packages/sail/test/support/store_conformance.dart), as both stores do.

## Flutter

```dart
import 'package:sail_flutter/sail_flutter.dart';

final sail = Sail(config, tokens: SecureTokenStore(MySecureStorage()));
final lifecycle = SailLifecycle(sail.connection); // background state and quick reconnects
await registerPushToken(sail, PushProvider.fcm, await FirebaseMessaging.instance.getToken() ?? '');
```

- `SailLifecycle` follows `AppLifecycleListener`: paused or hidden tells pier the app is in the background, resumed brings it back and reconnects at once.
- `SecureTokenStore` keeps the session in any `SecureKeyValue`; adapt the plugin you use, such as flutter_secure_storage, in six lines (see its doc comment). sail_flutter depends on no plugin.
- `registerPushToken` hands an APNs, FCM or WNS token to ward for the session, which lark reads to reach the device when it is not connected.
- [`example`](packages/sail_flutter/example) is a chat app on the headless SDK: sign up or in, the conversation list with unread counts, a chat with the outbox state.

Flutter's `ConnectionState` is a different type from sail's `PierState`.

## Errors

Every failure a server reports is a `SailException` with the server's `code`: pier's (`PIER_TIMEOUT`, `PIER_RATE_LIMITED`, …), lark's reasons (`LARK_CURSOR_EXPIRED`, `NOT_FOUND`, …), ward's reasons (`INVALID_LOGIN`, `INVALID_REFRESH_TOKEN`, …), a `message` meant for users when the server gave one, and the HTTP `status` for HTTP calls. sail's own are `SAIL_TIMEOUT` and `SAIL_DISCONNECTED` (`DisconnectedException`, with the close reason). `isTransient` says whether retrying later may help.

## Testing

- **Frames** against `test/vectors.json`, which [`tool/vectors`](tool/vectors) writes with moor's Go codec.
- **Protocol** against a fake pier in process: authentication, pings, refresh, every close reason, backoff, dropped connections, background state.
- **Sync** against the fake pier and a fake lark: bootstrap, pushes, gaps, offline catch-up, expired cursors, the outbox, duplicates, recall, notices.
- **Transports** over real TCP and WebSocket sockets, and in Chrome against a fake pier on the VM.
- **Stores** with the conformance suite, for memory and SQLite, in memory and in a file across a restart.
- **End to end** against real ward, pier and lark: [`tool/e2e.sh`](tool/e2e.sh) builds them from the Luminyra workspace, starts PostgreSQL, Redis, NATS and Mailpit with Compose, signs up two users and chats, with one going offline and catching up.

## Limitations

- No UI: sail is headless. The example app is a demo, not a kit.
- In a browser, sessions need the page on ward's site; see [Signing in](#signing-in).
- Passkeys need the platform's credential API; sail passes ward's options and answers through but does not call it.
- Uploads use presigned PUTs; lark's presigned POST forms are left to the app. In a browser, the bytes are buffered before they leave, so progress reports what was handed over.
- `history` loads older messages from lark when the store has fewer or a gap; it does not prefetch.

## Development

Flutter 3.38 or later (Dart 3.10). From the repository root:

```sh
flutter pub get
flutter analyze
dart format --set-exit-if-changed .
(cd packages/sail && dart test && dart test -p chrome test/web_test.dart)
(cd packages/sail_sqlite && dart test)
(cd packages/sail_flutter && flutter test)
tool/e2e.sh                  # real ward, pier and lark; needs the Luminyra workspace, Go and Docker
tool/generate.sh             # regenerate lark's Dart bindings from ../lark/api
```

## License

[MIT](LICENSE)
