<img align="right" src="https://images.luminyra.dev/luminyra/github/sail/logo-v5.webp" alt="A paper boat with a coral pennant." width="96" height="96">

# sail

sail is the client SDK of the Luminyra chat platform, for Flutter and every other Dart program. It signs users in with [ward](https://github.com/luminyra/ward), keeps one connection to [pier](https://github.com/luminyra/pier) open for hours, and keeps the user's [lark](https://github.com/luminyra/lark) conversations in a local store that stays in step with the server. With [till](https://github.com/luminyra/till) it tops up the user's credit and manages their subscriptions, with the balance live. The app draws the screens; sail does the rest.

- **One code base, every platform.** Pure Dart: iOS, Android, macOS, Windows, Linux and the web. Native apps reach pier over TCP with TLS, browsers over WebSocket, and the API is the same.
- **pier's protocol, exactly.** The 16-byte frames, the Auth frame first, pings at a third of the idle timeout and only when nothing else was sent, the token refreshed in band before it expires, and the reconnect rule of every close reason: back off with jitter after `overloaded`, come back at once after `reconnect`, stop and ask the user to sign in after `session ended`. The codec is checked against vectors written by [moor](https://github.com/luminyra/moor)'s own.
- **ward's sessions.** Password, one-time code and second-factor sign-in, the device that pier keys connections by, tokens refreshed one at a time shortly before they expire, and push tokens registered for the session.
- **All of lark's API, typed.** The protobuf messages of lark's own `.proto` files. The seven chat commands go over the socket while it is up and over HTTP otherwise; conversations, groups, members and uploads go over HTTP.
- **Sync that does not lose messages.** On every connect and every notice, sail asks for what changed since its cursor, fetches what each active conversation has beyond what it holds, and fills any gap in the message numbers. A cursor too old starts over.
- **Sent once, even offline.** Messages wait in an outbox with their own client IDs and go when lark is reachable, by socket or HTTP. A send repeated after a lost answer returns the first message instead of posting again.
- **Streams, attributes and agents.** lark's streaming messages grow in place as their sender writes them, such as an agent's answer, and give way to the message that finishes them. Conversation attributes, the backend's metadata such as which agent answers, stay in step in order with the messages. Machines' IDs are told from people's.
- **Offline first.** The store is an interface: in memory, or SQLite with `sail_sqlite`, so conversations, messages, the cursor and the outbox survive restarts.
- **Payments without a payment SDK.** [till](https://github.com/luminyra/till)'s top-ups, prepaid credit and subscriptions for the signed-in user, typed from till's `.proto`. The app pays with Stripe's own SDK or a Checkout page; sail shows the balance, payments and subscriptions live from till's pushes over the same pier connection.
- **Almost no dependencies.** The core uses only the Dart team's `protobuf`, `http`, `fixnum` and `web` packages. SQLite is a separate package.

<p align="center"><img src="https://images.luminyra.dev/luminyra/github/sail/cover.webp" alt="A paper boat with a coral sail rides a blue wave, trailing a dotted line." width="640"></p>

## Contents

- [Status](#status) · [Packages](#packages) · [Quick start](#quick-start) · [Connecting](#connecting) · [Signing in](#signing-in) · [Sync](#sync) · [Sending](#sending)
- [Attributes](#attributes) · [Streaming messages](#streaming-messages) · [Machines](#machines) · [lark's API](#larks-api) · [Payments and subscriptions](#payments-and-subscriptions) · [Storage](#storage) · [Flutter](#flutter) · [Errors](#errors) · [Testing](#testing) · [Limitations](#limitations) · [Development](#development)

## Status

v0.4.0. The API may change before 1.0. Conversation attributes and streaming messages need lark v0.13 or later; till's API is supported with subscriptions and pushes. The end-to-end tests (`tool/e2e.sh`) run against the ward, pier and lark of the Luminyra workspace.

## Packages

| Package | What it is |
|---|---|
| [`sail`](packages/sail) | The client: pier's protocol, ward's sessions, lark's API, the sync engine, the in-memory store and till's payment API. Pure Dart. |
| [`sail_sqlite`](packages/sail_sqlite) | A SQLite store, on [`sqlite3`](https://pub.dev/packages/sqlite3). |
| [`sail_flutter`](packages/sail_flutter) | Flutter glue: background state, secure token storage, push tokens. With a demo app in [`example`](packages/sail_flutter/example). |

```yaml
dependencies:
  sail: ^0.4.0
  sail_sqlite: ^0.4.0   # to keep chats offline
  sail_flutter: ^0.4.0  # in a Flutter app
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
    till: Uri.parse('https://pay.example.com'), // optional: payments and subscriptions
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

`events` tells the app what changed: `ConversationsChanged`, `MessagesChanged`, `OutboxChanged`, `ReadBy`, `Typing` and `StreamsChanged`.

The store keeps every message lark sends, events included. `Message.isShown` tells a chat which are entries of their own: not `RECALL` and `EDIT`, which sail applies to their targets, nor attribute changes.

## Sending

```dart
final pending = await sail.sync.sendText(conversationId, 'hi', mentions: ['bob']);
await sail.sync.send(SendMessageRequest(peerId: 'bob', kind: MessageKind.MESSAGE_KIND_TEXT, text: 'hi'));
```

`send` gives the message a random 128-bit `clientMsgId`, unless it has one, stores it in the outbox and sends the outbox in order: over the socket when connected, over HTTP otherwise. lark answers a repeated `clientMsgId` with the first message, so a retry after a lost answer never posts twice. A failure that may pass (no connection, a timeout, `PIER_*`, 5xx, 429) stops the flush and retries after 2, 4, … up to 60 seconds, and on the next connect. A failure that will not, such as `NOT_FOUND` or `PERMISSION_DENIED`, marks the message with its code and moves on; the app shows it and calls `retry` or `discard`.

## Attributes

lark's conversations have attributes: string keys and values that the app's backend sets with lark's `AdminService`, such as `agent=helper`. Members read them and cannot change them.

```dart
final c = await sail.store.conversation(id);
final agent = c?.attributes['agent'];
final helped = await sail.lark.listConversations(attributeKey: 'agent', attributeValue: 'helper');
final offline = await sail.store.conversationsWithAttribute('agent', 'helper');
```

- The store keeps `Conversation.attributes`, and sync takes `ConversationActivity.attributes`.
- Each change is an `ATTRIBUTES_CHANGED` system message, pushed or pulled with the others. sail replaces the stored attributes with its `SystemEvent.attributes`, all of them after the change, in seq order: an older change that arrives again does not undo a newer one. The message counts as unread for nobody, shows no hidden conversation again, and `isShown` is false for it. A `ConversationsChanged` event follows.
- `listConversations` and `conversations` filter by one attribute: `attributeKey` and `attributeValue` go together, and the same filter goes with each page. `Store.conversationsWithAttribute` filters what the store has.

## Streaming messages

A stream is a text that its sender writes a piece at a time, such as an agent's answer as a model generates it. It has no seq and counts as unread for nobody until the sender finishes it, which posts an ordinary `TEXT` message naming it in `streamId`.

**Showing them.** `SyncEngine` keeps the streams being written, per conversation, in memory:

```dart
// When the chat opens: read its streams now and on every reconnect.
await sail.sync.openConversation(id);
StreamBuilder<List<LiveStream>>(
  stream: sail.sync.watchStreams(id),
  builder: (context, snap) => Column(
    children: [for (final s in snap.data ?? const <LiveStream>[]) Text('${s.text} …')],
  ),
);
// When it closes:
sail.sync.closeConversation(id);
```

In Flutter, `LiveStreamsNotifier(sail.sync, id)` from sail_flutter does both as a `ValueListenable`. `streams(id)` returns them now, the oldest first, and `StreamsChanged` events tell of each change.

- **Deltas.** A `StreamDelta` frame, `0x00018006`, appends its `text`, or with `replace` is the whole text, which lark's word filter rewrote. An index already seen is a repeat. An index that skips one, or a delta of a stream this device came into mid-way, reads the stream with `GetStream`.
- **Notices.** A `StreamNotice` frame, `0x00018007`, tells that a stream started, with no text yet, or ended. `FINISHED` comes after the `MessagePush` of its message; sail makes sure the store has the message up to the stream's `seq`, then drops the stream. Any message with a `streamId` drops its stream too, as it is stored, so the bubble is replaced, never doubled. `ABORTED`, `EXPIRED` and `REJECTED` drop it. A stream that ended is not brought back by a late delta or a `ListStreams` answer in flight.
- **Coming back.** sail reads streams with `ListStreams` when a conversation is opened, and on every connect and reconnect for the open conversations and those whose streams it follows; streams that ended meanwhile leave the list. It does not list every conversation's streams on connect; streams of others start with a notice anyway.
- **Large groups.** Groups beyond lark's `delivery.full_push_limit` get the notices but no deltas, so the stream shows with no text. `readStream(id, streamId)` reads it with `GetStream`; call it when the stream is on screen, or on a timer while it is.

**Writing them.** `StreamWriter` writes a stream, such as from a bot in Dart:

```dart
final w = await StreamWriter.start(sail.lark, conversationId, replyToSeq: question.seq);
await for (final piece in model.generate(prompt)) {
  await w.append(piece);
}
final message = await w.finish(); // or w.abort()
```

- It numbers the pieces from the stream's `next_index`. A failure that may pass, such as a timeout, is retried with the same index, which lark applies once. When the retries run out, the next `append` or `finish` first reads the stream to find out whether the piece landed, and sends it again if not.
- `LARK_STREAM_OUT_OF_ORDER` never reaches the app: the writer reads the stream again and continues from its `next_index`, as it does when another writer of the same stream appended first. `finish` sends `next_index`.
- `StreamWriter.start` with the `clientMsgId` of a stream started before returns that stream, `duplicate` set, and carries on after its pieces, such as after a crash.
- The codes that reach the app are in `StreamErrors`: `LARK_TOO_MANY_STREAMS` (lark's `streams.max_active`: finish or abort one first), `LARK_STREAM_ENDED` (it expired idle, or the word filter rejected it) and `LARK_STREAM_NOT_FOUND`.

`LarkClient` has the six methods themselves: `startStream`, `appendStream`, `finishStream`, `abortStream`, `listStreams` and `getStream`. `package:sail/sail.dart` exports lark's `Stream` message as `LarkStream`, since Dart has a `Stream`; `package:sail/lark.dart` has every lark type under its own name.

## Machines

lark's members may be machines: ward's `machine_<UUID>` subjects and the IDs a backend gives its agents, such as `agent:helper`. lark tells them apart by the prefixes in its `users.machine_prefixes`; give sail the same, so a chat can mark bots:

```dart
final sail = Sail(SailConfig(/* … */ machinePrefixes: const ['machine_', 'agent:']));
if (sail.isMachine(message.senderId)) showBotBadge();
```

`machinePrefixes` is `['machine_']` by default, as lark's is. `MachineIds` does the same without a `Sail`.

## lark's API

`LarkClient`, `sail.lark`, has every method of lark's `ChatService`, with the generated protobuf types, which `package:sail/sail.dart` exports:

Every method goes over the socket while it is connected and over HTTP otherwise: `sendMessage`, `markRead`, `typing`, `sync`, `pullMessages`, `recallMessage`, `editMessage`, `createDirectConversation`, `createGroup`, `getConversation`, `listConversations` and `conversations()`, `updateGroup`, `disbandGroup`, `hideConversation`, `setMuted`, `listMembers`, `addMembers`, `removeMember`, `leaveConversation`, `setMemberRole`, `transferOwnership`, `createUpload`, `getDownloadUrl`, and the streams' `startStream`, `appendStream`, `finishStream`, `abortStream`, `listStreams` and `getStream`. lark 0.10 serves them all over pier; an older lark answers the conversation and member methods with `LARK_UNKNOWN_COMMAND`, and sail asks it over HTTP instead.

`pushes` decodes lark's push frames into `MessagePushed`, `ConversationNoticed`, `ReadReceipted`, `TypingNoticed`, `ChangeNoticed`, `StreamDeltaPushed` and `StreamNoticed`. To send a file, `sendAttachment` does the three steps: it asks lark for a presigned PUT, sends the bytes straight to the store with the signed headers, reporting progress, and sends the message with the key, under a `clientMsgId` that makes a retry post once. `upload` does the first two for a stream of known size and returns the `Attachment`, for messages the app builds itself:

```dart
await sail.lark.sendAttachment(conversationId, clientMsgId, MessageKind.MESSAGE_KIND_IMAGE, 'image/png', bytes,
    width: 1200, height: 800, onProgress: (sent, total) => print('$sent / $total'));
final link = await sail.lark.getDownloadUrl(conversationId, key); // a short-lived GET URL
```

The store must answer CORS for browsers: allow `PUT` and the signed headers from the app's origins.

## Payments and subscriptions

`TillClient`, `sail.till`, is [till](https://github.com/luminyra/till)'s API for the signed-in user: top-ups of their prepaid credit, their payments, their balance and its entries, the app's plans and their subscriptions. Set `SailConfig.till` to till's address, or to a gateway's route to it such as `https://api.example.com/till`; calls carry the user's ward access token, and a 401 refreshes it once and retries. Users cannot refund, grant or spend: those stay with the app's backend.

sail takes no payment itself and depends on no Stripe package. A top-up or a subscription returns what the app needs to pay with Stripe:

```dart
// In the app, which depends on flutter_stripe; sail does not.
final payment = await sail.till.topUp(amount: 500, currency: 'USD'); // 5.00 USD, in cents
await Stripe.instance.initPaymentSheet(
  paymentSheetParameters: SetupPaymentSheetParameters(
    paymentIntentClientSecret: payment.clientSecret,
    merchantDisplayName: 'Example',
  ),
);
await Stripe.instance.presentPaymentSheet();
await for (final p in sail.till.watchPayment(payment.id)) {
  if (p.status == PaymentStatus.PAYMENT_STATUS_SUCCEEDED) showPaid(); // the stream ends here
}

// Or without a Stripe SDK, such as on the web or the desktop: Stripe Checkout.
final checkout = await sail.till.topUp(
  amount: 500,
  currency: 'USD',
  flow: PaymentFlow.checkout,
  successUrl: 'https://app.example.com/paid',
  cancelUrl: 'https://app.example.com/topup',
);
await launchUrl(Uri.parse(checkout.checkoutUrl));
```

- **Charged once.** Every top-up, subscription and plan change carries an idempotency key; sail makes a random one unless you pass `idempotencyKey`. Pass the same key to retry after a lost answer, and till returns the first payment instead of charging again.
- **Live balance.** `watchBalance('USD')` emits the balance, then each change:

  ```dart
  sail.till.watchBalance('USD').listen((b) => setState(() => credit = b.available));
  ```

- **Subscriptions.** `listPlans` returns the app's plans; users subscribe to those with `userSelectable`. `subscribe(planId)` returns a `Subscription` whose first invoice is paid as a top-up is: its `clientSecret` with the PaymentSheet, or its `checkoutUrl` with `flow: PaymentFlow.checkout`; a plan with a trial needs no payment yet. `changePlan`, `cancelSubscription` (at the end of the period by default, `atPeriodEnd: false` for now), `resumeSubscription` and `listInvoices` do the rest; an open invoice's `hostedInvoiceUrl` is Stripe's page to pay it, such as after a failed renewal. `watchSubscription(id)` and `watchSubscriptions()` follow them live.
- **Lists.** `listPayments`, `listEntries`, `listSubscriptions` and `listInvoices` return a page and its `nextPageToken`; `payments()`, `entries(currency)` and `subscriptions()` walk every page.

How the watches stay right: till pushes `BalancePush`, `PaymentPush` and `SubscriptionPush` to the user's connected devices through pier, with commands `service << 16 | 1`, `2` and `3`, where the service is till's `push.service`, 16 unless `SailConfig.tillPushService` says otherwise. Pushes come at most once, so each watch also reads the state again whenever pier connects, when `refetch` is called, which `SailLifecycle` does when the app returns to the foreground, and every `pollInterval`, 30 s, while pier is not connected. A read that a push overtook is read again, older payments and subscriptions never replace newer ones, and equal values are emitted once. `watchPayment` closes after `SUCCEEDED` or `CANCELED`, `watchSubscription` after `CANCELED` or `INCOMPLETE_EXPIRED`. The first error, and errors that will not pass, such as `TILL_NOT_FOUND`, reach the stream; the watch goes on until it is canceled or `signOut` ends it. `pushes` decodes till's frames for apps that want them raw, and `PierConnection.pushesOf(service)` gives any backend's.

`package:sail/sail.dart` exports till's types except `Flow` and `Interval`, whose names Flutter uses; `import 'package:sail/till.dart' as till;` has those, as `till.Flow` and `till.Interval`.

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
- `SqliteStore` from `sail_sqlite` keeps it in SQLite: `SqliteStore.open(path)`, `SqliteStore.inMemory()`, or any `Database` of package:sqlite3, including its WebAssembly build in the browser. Conversations and messages are stored as their protobuf encoding, keyed by what sail looks them up by, so new lark fields need no schema change; conversations' attributes are also kept in `sail_attributes`, indexed by key and value, for `conversationsWithAttribute`. Tables are prefixed `sail_`. The schema's version is in `sail_meta` under `schema`: opening a database of an older sail migrates it, filling `sail_attributes` from the stored conversations, and a database of a newer sail is refused. sqlite3 is the most used SQLite binding for Dart, maintained with drift, and bundles SQLite for every platform; it is the only third-party package in sail, and it stays out of the core.

A store of your own should pass the conformance suite in [`packages/sail/test/support/store_conformance.dart`](packages/sail/test/support/store_conformance.dart), as both stores do.

## Flutter

```dart
import 'package:sail_flutter/sail_flutter.dart';

final sail = Sail(config, tokens: SecureTokenStore(MySecureStorage()));
final lifecycle = SailLifecycle(sail.connection, till: sail.till); // background state, quick reconnects, fresh till state
await registerPushToken(sail, PushProvider.fcm, await FirebaseMessaging.instance.getToken() ?? '');
```

- `SailLifecycle` follows `AppLifecycleListener`: paused or hidden tells pier the app is in the background, resumed brings it back, reconnects at once and, with `till`, reads the state of till's watches again.
- `SecureTokenStore` keeps the session in any `SecureKeyValue`; adapt the plugin you use, such as flutter_secure_storage, in six lines (see its doc comment). sail_flutter depends on no plugin.
- `registerPushToken` hands an APNs, FCM or WNS token to ward for the session, which lark reads to reach the device when it is not connected.
- `LiveStreamsNotifier(sail.sync, conversationId)` is a conversation's [streaming messages](#streaming-messages) as a `ValueListenable`: it opens the conversation for sail, and `dispose` closes it.
- [`example`](packages/sail_flutter/example) is a chat app on the headless SDK: sign up or in, the conversation list with unread counts, a chat with the outbox state, streams as they grow, and machines marked.

Flutter's `ConnectionState` is a different type from sail's `PierState`.

## Errors

Every failure a server reports is a `SailException` with the server's `code`: pier's (`PIER_TIMEOUT`, `PIER_RATE_LIMITED`, …), lark's reasons (`LARK_CURSOR_EXPIRED`, `NOT_FOUND`, the streams' in `StreamErrors`, …), ward's reasons (`INVALID_LOGIN`, `INVALID_REFRESH_TOKEN`, …), till's reasons (`TILL_NOT_FOUND`, `TILL_FORBIDDEN`, `TILL_IDEMPOTENCY_CONFLICT`, `TILL_NOT_CANCELABLE`, `TILL_STRIPE_REJECTED`, `TILL_STRIPE_UNAVAILABLE`, …), a `message` meant for users when the server gave one, and the HTTP `status` for HTTP calls. sail's own are `SAIL_TIMEOUT` and `SAIL_DISCONNECTED` (`DisconnectedException`, with the close reason). `isTransient` says whether retrying later may help.

## Testing

- **Frames** against `test/vectors.json`, which [`tool/vectors`](tool/vectors) writes with moor's Go codec.
- **Protocol** against a fake pier in process: authentication, pings, refresh, every close reason, backoff, dropped connections, background state.
- **Sync** against the fake pier and a fake lark: bootstrap, pushes, gaps, offline catch-up, expired cursors, the outbox, duplicates, recall, notices, attribute changes pushed and pulled, and streams: deltas, replaced text, missed deltas, finishing, aborts and expiry, `ListStreams` on open and reconnect, large groups without deltas, and `StreamWriter`'s retries, resumption and out-of-order recovery, over pier and HTTP.
- **Payments** against a fake till over HTTP and the fake pier: the JSON that till's gateway reads and writes, gateway paths, token refresh on 401, paging, error reasons, and the watches: pushes, reads on reconnect, polling while disconnected, deduplication, cancellation and terminal payments and subscriptions.
- **Transports** over real TCP and WebSocket sockets, and in Chrome against a fake pier on the VM.
- **Stores** with the conformance suite, for memory and SQLite, in memory and in a file across a restart, attributes included, and the SQLite migration from sail 0.3's schema.
- **End to end** against real ward, pier and lark: [`tool/e2e.sh`](tool/e2e.sh) builds them from the Luminyra workspace, starts PostgreSQL, Redis, NATS and Mailpit with Compose, signs up two users and chats, with one going offline and catching up.

## Limitations

- No UI: sail is headless. The example app is a demo, not a kit.
- No payment UI either: confirming a `clientSecret` needs Stripe's SDK in the app, such as flutter_stripe, or a browser for `checkoutUrl`. The end-to-end suite does not cover till, which needs a Stripe account.
- In a browser, sessions need the page on ward's site; see [Signing in](#signing-in).
- Passkeys need the platform's credential API; sail passes ward's options and answers through but does not call it.
- Uploads use presigned PUTs; lark's presigned POST forms are left to the app. In a browser, the bytes are buffered before they leave, so progress reports what was handed over.
- `history` loads older messages from lark when the store has fewer or a gap; it does not prefetch.
- Streams being written are kept in memory, not in the store: after a restart they come back with `ListStreams`. sail lists the streams of the open conversations and of those it follows, not of every conversation.
- Attributes are changed only by the app's backend, with lark's `AdminService`, which sail does not call.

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
tool/generate.sh             # regenerate lark's and till's Dart bindings from ../lark/api and ../till/api
```

## License

[MIT](LICENSE)
