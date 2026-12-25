<img align="right" src="https://images.luminyra.dev/luminyra/github/sail/logo-v5.webp" alt="A paper boat with a coral pennant." width="96" height="96">

# sail

sail is the client SDK of the Luminyra chat platform, for Flutter and every other Dart program. It signs users in with [ward](https://github.com/luminyra/ward), keeps one connection to [pier](https://github.com/luminyra/pier) open for hours, and keeps the user's [lark](https://github.com/luminyra/lark) conversations in a local store that stays in step with the server. With [till](https://github.com/luminyra/till) it tops up the user's credit and manages their subscriptions, with the balance live. It reads the user's inbox from [bell](https://github.com/luminyra/bell) and their feature flags from [mast](https://github.com/luminyra/mast), uploads files with [crate](https://github.com/luminyra/crate), and reads and writes the feed of [murmur](https://github.com/luminyra/murmur), all through one gateway, [quay](https://github.com/luminyra/quay), if you like. The app draws the screens; sail does the rest.

- **One code base, every platform.** Pure Dart: iOS, Android, macOS, Windows, Linux and the web. Native apps reach pier over TCP with TLS, browsers over WebSocket, and the API is the same.
- **pier's protocol, exactly.** The 16-byte frames, the Auth frame first, pings at a third of the idle timeout and only when nothing else was sent, the token refreshed in band before it expires, and the reconnect rule of every close reason: back off with jitter after `overloaded`, come back at once after `reconnect`, stop and ask the user to sign in after `session ended`. The codec is checked against vectors written by [moor](https://github.com/luminyra/moor)'s own.
- **One gateway or none.** Every client keeps the path of its address, so services may share a host and differ by a prefix. What the gateway adds, from rate limits to "this app is too old", arrives as typed errors and notices.
- **ward's sessions and accounts.** Password, one-time code, passkey and second-factor sign-in, the device that pier keys connections by, tokens refreshed one at a time shortly before they expire, and push tokens registered for the session. The signed-in user's profile, password, second factor, passkeys, devices, organizations and machines.
- **All of lark's API, typed.** The protobuf messages of lark's own `.proto` files. Every method goes over the socket while it is up and over HTTP otherwise.
- **Sync that does not lose messages.** On every connect and every notice, sail asks for what changed since its cursor, fetches what each active conversation has beyond what it holds, and fills any gap in the message numbers. A cursor too old starts over.
- **Sent once, even offline.** Messages wait in an outbox with their own client IDs and go when lark is reachable, by socket or HTTP. A send repeated after a lost answer returns the first message instead of posting again.
- **Streams, attributes and agents.** lark's streaming messages grow in place as their sender writes them, such as an agent's answer, and give way to the message that finishes them. Conversation attributes, the backend's metadata such as which agent answers, stay in step in order with the messages. Machines' IDs are told from people's.
- **The user's own list.** Pins, marks of unread, mutes, hidden conversations, cleared history and reactions stay in step on all of the user's devices.
- **Offline first.** The store is an interface: in memory, or SQLite with `sail_sqlite`, so conversations, messages, the cursor and the outbox survive restarts.
- **Payments without a payment SDK.** [till](https://github.com/luminyra/till)'s top-ups, prepaid credit and subscriptions for the signed-in user, typed from till's `.proto`. The app pays with Stripe's own SDK or a Checkout page; sail shows the balance, payments and subscriptions live from till's pushes over the same pier connection.
- **Files of any size.** crate's uploads go straight to the storage, a few parts at a time, read as the network takes them. A part that fails goes again alone, addresses that expire are renewed, and an upload can be canceled.
- **A feed.** Posts, reactions, comments and whom one follows, posted once even when the answer is lost.
- **Reports.** Users report messages, posts and comments of others to the people who operate the app.
- **Almost no dependencies.** The core uses only the Dart team's `protobuf`, `http`, `fixnum` and `web` packages. SQLite is a separate package.

<p align="center"><img src="https://images.luminyra.dev/luminyra/github/sail/cover.webp" alt="A paper boat with a coral sail rides a blue wave, trailing a dotted line." width="640"></p>

## Contents

- [Status](#status) · [Packages](#packages) · [Quick start](#quick-start) · [Behind a gateway](#behind-a-gateway) · [Client versions](#client-versions) · [Connecting](#connecting) · [Signing in](#signing-in) · [The account](#the-account) · [Sync](#sync) · [Sending](#sending)
- [The user's list](#the-users-list) · [Reactions and search](#reactions-and-search) · [Attributes](#attributes) · [Streaming messages](#streaming-messages) · [Machines](#machines) · [lark's API](#larks-api) · [Reports](#reports) · [Payments and subscriptions](#payments-and-subscriptions) · [The inbox](#the-inbox) · [Flags and events](#flags-and-events) · [Files](#files) · [The feed](#the-feed) · [Storage](#storage) · [Flutter](#flutter) · [Errors](#errors) · [Testing](#testing) · [Limitations](#limitations) · [Development](#development)

## Status

v0.5.0. The API may change before 1.0. Conversation attributes and streaming messages need lark v0.13 or later; till's API is supported with subscriptions and pushes. Some calls need newer services:

- `markUnread`, `unhideConversation` and `createGroup`'s `clientGroupId` need lark v0.17.0 or later. An older one fails the first two with `SAIL_UNSUPPORTED` and makes a group each time.
- `sail.crate` and `sail.murmur` need crate and murmur, v0.1.0 or later.
- [Reports](#reports), and an inbox item's `expireTime`, `closeTime` and `outcome`, need a lark, murmur and bell newer than v0.17.0, v0.1.0 and v0.11.0. An older lark fails `reportMessages` with `SAIL_UNSUPPORTED`; items of an older bell never ask for anything.
- till's [App Store](#the-app-store) purchases need till v0.13.0 or later.
- [Client versions](#client-versions) need quay v0.18.0 or later. An older one never asks for an upgrade.

The end-to-end tests (`tool/e2e.sh`) run against the services of the Luminyra workspace behind a real quay.

## Packages

| Package | What it is |
|---|---|
| [`sail`](packages/sail) | The client: pier's protocol, ward's sessions and accounts, lark's API, the sync engine, the in-memory store, and till's, bell's, mast's, crate's and murmur's APIs. Pure Dart. |
| [`sail_sqlite`](packages/sail_sqlite) | A SQLite store, on [`sqlite3`](https://pub.dev/packages/sqlite3). |
| [`sail_flutter`](packages/sail_flutter) | Flutter glue: background state, secure token storage, push tokens. With a demo app in [`example`](packages/sail_flutter/example). |

```yaml
dependencies:
  sail: ^0.5.0
  sail_sqlite: ^0.5.0   # to keep chats offline
  sail_flutter: ^0.5.0  # in a Flutter app
```

## Quick start

```dart
import 'package:sail/sail.dart';
import 'package:sail_sqlite/sail_sqlite.dart';

final sail = Sail(
  SailConfig.gateway(
    Uri.parse('https://api.example.com'), // lark at /lark, pier at /pier, and so on
    ward: Uri.parse('https://auth.example.com'),
    appId: '01J9ZQ4M3V6B7N8P9R0S1T2U3W',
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

final chats = await sail.store.chatList(); // the pinned first
final chat = await sail.sync.createDirectConversation('bob');
await sail.sync.sendText(chat.conversationId, 'hi');
```

<p align="center"><a href="https://images.luminyra.dev/luminyra/github/sail/demo.webp"><img src="https://images.luminyra.dev/luminyra/github/sail/demo.webp" alt="ada sends while bob is offline; bob reconnects, syncs from his cursor, pulls messages 3 to 7 and holds 1 to 8 without gaps." width="960"></a></p>

## Behind a gateway

In production an app usually reaches one address, and a gateway such as quay behind it sends each request to its service. `SailConfig.gateway` takes that address and gives every service its default prefix:

| Service | Address with `https://api.example.com` | Another prefix, or address |
|---|---|---|
| ward | none: `ward:` is required | |
| pier | `wss://api.example.com/pier` | `pier: Uri.parse('tls://pier.example.com:7000')` |
| lark | `https://api.example.com/lark` | `lark: Uri(path: 'chat')` |
| till | `https://api.example.com/till` | `till: …` |
| bell | `https://api.example.com/bell` | `bell: …` |
| mast | `https://api.example.com/mast` | `mast: …` |
| crate | `https://api.example.com/crate` | `crate: …` |
| murmur | `https://api.example.com/murmur` | `murmur: …` |

The `SailConfig` constructor names each address itself, as before; leave out the services the app does not use. Clients are made when first used, and one that has no address says so with a `StateError`. An address keeps its path in every call, with or without a slash at its end, and IDs in paths are percent-encoded: lark at `https://api.example.com/lark` is asked for `https://api.example.com/lark/v1/sync`. The gateway takes the prefix off:

```toml
[[routes]]
name = "lark"
match = { hosts = ["api.example.com"], prefix = "/lark" }
rewrite.prefix = "/"
cluster = "lark"
plugins.auth.providers = ["ward"]
# For pages:
plugins.cors.allowed_origins = ["https://app.example.com"]
plugins.cors.allowed_methods = ["GET", "POST", "PUT", "DELETE"]
plugins.cors.allowed_headers = ["Authorization", "Content-Type"]
plugins.cors.exposed_headers = ["Retry-After"]
request_headers.remove = ["Origin", "Sec-Fetch-Site"]
```

- **Keep backends' APIs inside.** crate and murmur serve one under the same address. Route what is for users alone: `prefix = "/crate/v1/files"` with `rewrite.prefix = "/v1/files"`, and `prefix = "/murmur/v1/feed"` with `rewrite.prefix = "/v1/feed"`.
- **Pages that write.** lark, till, bell, crate and murmur answer 403 to a write that a browser says comes from another origin, also when the gateway's `cors` plugin allowed it. The last line of the route keeps that from them. It is safe there: quay has checked the origin, and these routes take a bearer token, which no other page can have the browser send. Leave it off ward's route, which checks origins itself for its cookie, and off pier's.

**What does not go through the prefix:**

- **ward has a host of its own.** Its session cookie is a `__Host-` cookie with `Path=/`, which a browser sends to every path of the host that set it: on a host shared with other services, all of them would get the refresh token. Its login page belongs to its own origin as well. ward behind a prefix works, also in a browser, with `ward: Uri(path: 'ward')`; weigh that first. Either way the page's origin must be among the app's allowed origins, and on the same site as ward, since the cookie is `SameSite=Strict`.
- **ward and mast answer pages themselves.** Leave the `cors` plugin off their routes: two answers to one cross-origin request break it. The others need it for pages, as above; without `Retry-After` exposed, sail cannot honour it there.
- **Files go straight to object storage.** `sail.crate.upload`, `sail.lark.upload`, `sendAttachment` and every download address use what crate or lark signed. sail sends the bytes there past the gateway, without the user's token or any header but the signed ones. The store needs a public address and its own CORS rules.
- **pier's route is public.** pier checks the token itself, in the first frame. Native apps may use its TCP address instead, which a gateway forwards unseen.

A 401 from any service, or from the gateway in front of it, refreshes the token once and tries again.

## Client versions

An app that is too old for its services can be told so at the gateway. **This needs quay v0.18.0 or later, with client policies.** Name the app's platform and version, and listen:

```dart
final sail = Sail(SailConfig.gateway(
  Uri.parse('https://api.example.com'),
  ward: Uri.parse('https://auth.example.com'),
  appId: appId,
  client: const ClientInfo(platform: 'ios', version: '2.6.0+431'),
));

sail.upgrades.notices.listen((u) => switch (u) {
  UpgradeRequired(:final message, :final url) => showBlockingPage(message, url),
  UpgradeRecommended(:final recommendedVersion, :final url) => offerUpdate(recommendedVersion, url),
});
```

- **Required.** The gateway refuses the call with 426. It throws an `UpgradeRequiredException`, whose `upgrade` has the reason, the minimum version and where to get it. `connection` stops as `Outdated`, and `open` and `start` fail with the same exception. Messages in the outbox stay there until the app is upgraded.
- **Recommended.** Calls go through, and the response names a newer version.
- **Once.** However many responses repeat it, `notices` tells each once while the app runs; `upgrades.required` and `upgrades.recommended` keep the last. To offer an update once across restarts, remember its version.
- **pier.** A page cannot set headers on a WebSocket, so the handshake names the client in the query, `client_platform` and `client_version`. Nor does a page learn why a handshake failed, or that an update is there when it succeeds. So sail then asks the same address with an ordinary request, whose answer tells; pages need the `cors` plugin on pier's route for that, with the headers below. A TCP connection says nothing of the client.
- **Which services hear of it.** `clientHeaders` lists them. By default that is every service, but in a browser neither ward nor mast: they refuse a page's request with headers they do not list, and they do not list these yet. The routes of the others must allow them:

  ```toml
  plugins.cors.allowed_headers = ["Authorization", "Content-Type", "X-Client-Platform", "X-Client-Version"]
  plugins.cors.exposed_headers = ["Retry-After", "X-Client-Update-Available", "X-Client-Upgrade-Url"]
  ```

`ClientInfo` takes other names of the headers and parameters if the policy sets them, and `ClientInfo.of(device)` reads both values from the `Device`.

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
- **Refused handshakes.** A WebSocket that the gateway limits, 429 or 503, waits at least as long as `Retry-After` says.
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

A passkey takes the platform's own API, which sail does not call: `beginPasskey` returns the options to hand to it, and `signInWithPasskey` takes its answer, both as JSON. `verifyEmail`, `resendVerificationEmail`, `requestPasswordReset`, `resetPassword` and `confirmEmailChange` are for the pages that ward's mails link to.

`Session.accessToken` returns a token valid for at least 90 more seconds, refreshing first, and concurrent callers share one refresh, since each refresh token works once. A refresh that ward refuses with 401 clears the tokens and fires `signedOut`. Tokens are kept by a `TokenStore`: in memory by default, in the platform's secure storage with `sail_flutter`. ward's HTTP API hands the refresh token to every client in a cookie; outside a browser sail takes it from there into the `TokenStore`.

In a browser, ward keeps the refresh token in an HttpOnly cookie that Dart code cannot read. sail's default client there sends credentials, as `fetch` does with `credentials: "include"`, so the cookie travels with sign-in, refresh and sign-out: `Tokens.refreshToken` is empty, `Session` refreshes with the cookie, and `restore`, `Session.resume`, signs a reloaded page back in from it. Two things on ward's side make that work: the page's origin must be one of the app's allowed origins (`origins` on the app, such as `https://chat.example.com` or `http://localhost:5173` while developing), and the page must be on the same site as ward, such as `chat.example.com` next to `auth.example.com`, because the cookie is `SameSite=Strict`. Pages elsewhere sign in with ward's OpenID Connect login instead.

## The account

`sail.account`, an `AccountClient`, is the signed-in user's own account at ward:

| | |
|---|---|
| Profile | `getProfile`, `updateProfile`, `setUsername`, `changeEmail`, `changePhone` and `confirmPhoneChange`, `changePassword`, `deleteAccount` |
| Second factor | `getFactors`, `enrollTotp` and `confirmTotp`, `disableTotp`, `regenerateRecoveryCodes` |
| Passkeys and providers | `listPasskeys`, `beginPasskeyRegistration` and `createPasskey`, `deletePasskey`; `listIdentities`, `deleteIdentity` |
| Devices | `listSessions`, `revokeSession`, `revokeAllSessions`, `listEvents` and `events()`, `setPushToken` |
| Organizations and machines | `listOrganizations`; `listMachines` and `machines()`, `disableMachine`, `deleteMachine`, `deleteMachineKey` |

**Delete the account with `sail.deleteAccount`**, not with `account.deleteAccount` alone. ward and till end everything themselves but subscriptions in the App Store: Apple lets nobody but the user cancel those, and goes on charging. Afterwards nobody can tell the user, since their address is gone with the account. So `sail.deleteAccount` asks till first, and while there are such subscriptions that the user has not been told of, it deletes nothing and throws `SubscriptionsContinue`:

```dart
try {
  await sail.deleteAccount(password: password); // and signs out
} on SubscriptionsContinue catch (e) {
  // Say that Apple goes on charging, and offer to cancel: open each manageUrl,
  // or StoreKit's AppStore.showManageSubscriptions(in:). Then call it again.
  final goOn = await askToCancel(e.subscriptions);
  if (goOn) {
    await sail.deleteAccount(
      password: password,
      acknowledged: [for (final s in e.subscriptions) s.id], // canceled or not
    );
  }
}
```

Without `acknowledged` it goes on once Apple has told till that the renewal is off, mostly within seconds. It fails, with nothing deleted, when till cannot be asked. `sail.till.subscriptionsToCancel()` lists the subscriptions by itself.

What changes how the user signs in asks for their password again. An account without one leaves it empty and must have signed in within 10 minutes, or the call fails with `REAUTHENTICATION_REQUIRED`. `session.switchOrganization(id)` switches the session to an organization, whose ID and roles the next tokens carry. Connecting a provider such as Google takes ward's login page, so sail only lists and removes them.

## Sync

`SyncEngine`, `sail.sync`, keeps the `Store` in step with lark:

1. **First start.** A `Sync` with an empty cursor returns a cursor of the present. Then sail lists the conversations and fetches the newest `initialMessages`, 20, of each. Older ones load on demand with `history`.
2. **Every connect, and every `ChangeNotice`.** `Sync(cursor)` returns the user's changes (joined, left, removed, role changed, muted, read, marked unread, pinned, hidden, shown again, cleared, silenced, disbanded) and the conversations with activity. sail applies the changes, and for each active conversation fetches from the last number it holds up to `max_seq`, in pages of `pageSize`, 100. A gap larger than `maxCatchUp`, 1000, fetches only the newest and leaves the rest to `history`.
3. **Pushes.** A `MessagePush` with the next number is stored; one further ahead fetches the gap first. A `ConversationNotice`, which large groups get instead of messages, fetches up to its `max_seq`. Recall, edit and reaction events change their target message, and system messages the conversation's name, owner and silence. Read receipts and typing notices pass through as `ReadBy` and `Typing` events.
4. **An expired cursor**, `LARK_CURSOR_EXPIRED`, starts over from step 1.
5. **What goes away meanwhile**, a group that was disbanded or that the user was removed from between two calls, leaves the store, and the rest of the sync goes on. A sync that was limited or found lark down is tried again, after `Retry-After` if there is one.

A newer lark may send kinds of messages, changes and pushes that this sail does not know. They never stop sync: messages are kept as they came, with `isUnknownKind`, and the rest is passed over.

Unread counts follow lark's: messages from others, of text to custom kinds, after the read position.

`events` tells the app what changed: `ConversationsChanged`, `MessagesChanged`, `OutboxChanged`, `ReadBy`, `Typing`, `StreamsChanged`, `HistoryCleared` and `MemberSilenced`.

The store keeps every message lark sends, events included. `Message.isShown` tells a chat which are entries of their own: not `RECALL`, `EDIT` and `REACTION`, which sail applies to their targets, nor attribute changes.

## Sending

```dart
final pending = await sail.sync.sendText(conversationId, 'hi', mentions: ['bob']);
await sail.sync.send(SendMessageRequest(peerId: 'bob', kind: MessageKind.MESSAGE_KIND_TEXT, text: 'hi'));
```

`send` gives the message a random 128-bit `clientMsgId`, unless it has one, stores it in the outbox and sends the outbox in order: over the socket when connected, over HTTP otherwise. lark answers a repeated `clientMsgId` with the first message, so a retry after a lost answer never posts twice. A failure that may pass (no connection, a timeout, `PIER_*`, 5xx, 429, `LARK_RATE_LIMITED`) stops the flush and retries after 2, 4, … up to 60 seconds, or when `Retry-After` says, and on the next connect. A message also waits while the user must sign in again or upgrade the app. A failure that will not, such as `LARK_CONVERSATION_NOT_FOUND` or `LARK_GROUP_SILENCED`, marks the message with its code and moves on; the app shows it and calls `retry` or `discard`.

## The user's list

`Store.chatList` is the user's list of conversations as an app shows it: the pinned first, the most recently pinned before the others, then the rest by their last update, without hidden ones. What the user does to a conversation goes through `sail.sync`, which tells lark and changes the store; lark tells the user's other devices.

```dart
await sail.sync.setPinned(id, true);
await sail.sync.markUnread(id); // until they read it or write in it: membership.markedUnread
await sail.sync.markRead(id);
await sail.sync.setMuted(id, true);
await sail.sync.hideConversation(id); // until its next message
await sail.sync.unhideConversation(id); // or back on the list now
await sail.sync.clearHistory(id); // for this user alone, for good
```

`createGroup`, `createDirectConversation`, `updateGroup`, `setGroupSilence`, `leaveConversation` and `disbandGroup` of `sail.sync` keep the store in step too. `LarkClient` has the same calls without the store. `createGroup` names the group with a `clientGroupId`, so that a retry with the same ID after a lost answer returns the first group.

Silence: the owner and admins silence a member with `sail.lark.setMemberSilence(id, userId, until)`, null to end it. The silenced user reads `membership.silenceUntil`, and they and the admins get a `MemberSilenced` event. `silenceAll` on the conversation leaves speaking to the owner and admins.

`sail.lark.listConversations(pinnedFirst: true, includeSummary: true)` asks lark for the list instead, with each conversation's last message and unread mentions.

## Reactions and search

```dart
await sail.sync.addReaction(id, message.seq, '👍'); // removeReaction takes it back
for (final r in message.reactions) chip('${r.emoji} ${r.count}', selected: r.mine);
await for (final r in sail.lark.reactions(id, message.seq)) print('${r.userId} ${r.emoji}');

await for (final hit in sail.lark.search('boat', conversationId: id)) {
  final h = hit.highlights.first;
  print(hit.message.text.substring(h.start, h.end)); // boat
}
```

The store keeps `Message.reactions` in step from lark's `REACTION` events, which carry totals, so one that comes twice does no harm. They are off in lark unless its `reactions.enabled` is set, as search is without `search.enabled`: the calls then fail with `LARK_REACTIONS_UNAVAILABLE` and `LARK_SEARCH_UNAVAILABLE`.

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

Every method goes over the socket while it is connected and over HTTP otherwise: `sendMessage`, `markRead`, `markUnread`, `clearHistory`, `addReaction`, `removeReaction`, `listReactions` and `reactions()`, `searchMessages` and `search()`, `typing`, `sync`, `pullMessages`, `recallMessage`, `editMessage`, `reportMessages`, `createDirectConversation`, `createGroup`, `getConversation`, `listConversations` and `conversations()`, `updateGroup`, `disbandGroup`, `hideConversation`, `unhideConversation`, `setMuted`, `setPinned`, `listMembers` and `members()`, `addMembers`, `removeMember`, `leaveConversation`, `setMemberRole`, `transferOwnership`, `setMemberSilence`, `setGroupSilence`, `createUpload`, `getDownloadUrl`, and the streams' `startStream`, `appendStream`, `finishStream`, `abortStream`, `listStreams` and `getStream`. lark 0.10 serves them all over pier; an older lark answers the conversation and member methods with `LARK_UNKNOWN_COMMAND`, and sail asks it over HTTP instead. A method that it does not have there either fails with `SAIL_UNSUPPORTED`, `unsupportedCode`.

`pushes` decodes lark's push frames into `MessagePushed`, `ConversationNoticed`, `ReadReceipted`, `TypingNoticed`, `ChangeNoticed`, `StreamDeltaPushed` and `StreamNoticed`. To send a file, `sendAttachment` does the three steps: it asks lark for a presigned PUT, sends the bytes straight to the store with the signed headers, reporting progress, and sends the message with the key, under a `clientMsgId` that makes a retry post once. `upload` does the first two for a stream of known size and returns the `Attachment`, for messages the app builds itself:

```dart
await sail.lark.sendAttachment(conversationId, clientMsgId, MessageKind.MESSAGE_KIND_IMAGE, 'image/png', bytes,
    width: 1200, height: 800, onProgress: (sent, total) => print('$sent / $total'));
final link = await sail.lark.getDownloadUrl(conversationId, key); // a short-lived GET URL
```

The store must answer CORS for browsers: allow `PUT` and the signed headers from the app's origins.

## Reports

Users report what others wrote to the people who operate the app, who settle the reports in lark's and murmur's console API:

```dart
await sail.lark.reportMessages(conversationId, [message.seq], kind: 'spam', note: 'Ads.');
await sail.murmur.reportPost(post.id, kind: 'spam');
await sail.murmur.reportComment(post.id, comment.id, kind: 'other');
```

- **Off by default.** The app's `reports` turns them on, in lark's configuration and in murmur's; until then the calls fail with `LARK_REPORTS_UNAVAILABLE` and `MURMUR_REPORTS_OFF`.
- **Kinds** are those of each service's configuration, which may differ. No call lists them: keep them in the app, with their words.
- **What can be reported.** `message.canReport(userId)` is true of messages that others sent and nobody recalled; up to 20 of a conversation go in one report. Any post or comment that the user sees can be reported.
- **Once.** Reporting the same again while the report is open returns the first one, with `duplicate`. Nobody but the operators hears of a report, and the reporter does not hear what became of it.

In Flutter, `ReportForm` is the state of such a form: `ReportForm.messages(sail.lark, conversationId, seqs)`, `ReportForm.post` or `ReportForm.comment`, with the `kind`, the `note` of at most 500 characters, `canSubmit`, and `submit`, which sends it once and keeps a failure in `error`. The [example](packages/sail_flutter/example) draws it.

## Payments and subscriptions

`TillClient`, `sail.till`, is [till](https://github.com/luminyra/till)'s API for the signed-in user: top-ups of their prepaid credit, their payments, their balance and its entries, the app's plans and their subscriptions. Set `SailConfig.till` to till's address, or to a gateway's route to it such as `https://api.example.com/till`; calls carry the user's ward access token, and a 401 refreshes it once and retries. Users cannot refund, grant or spend: those stay with the app's backend; `listRefunds` shows what was given back.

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

- **Credit packs.** `listPacks` returns the packs the app sells and the flows its till takes; `buyPack('small', flow: …)` buys one as `topUp` does, and its credit arrives once it is paid.
- **Other providers.** `PaymentFlow` names how the customer pays, and what the payment then has to pay with: a `redirectUrl` for Alipay's cashiers and WeChat Pay's H5, a `codeUrl` to show as a QR code, `orderString` for Alipay's SDK, `wechatApp` for WeChat's, `jsapi` for pages in WeChat and Mini Programs. Subscriptions take Stripe's two flows.
- **Charged once.** Every top-up, subscription and plan change carries an idempotency key; sail makes a random one unless you pass `idempotencyKey`. Pass the same key to retry after a lost answer, and till returns the first payment instead of charging again.
- **Live balance.** `watchBalance('USD')` emits the balance, then each change:

  ```dart
  sail.till.watchBalance('USD').listen((b) => setState(() => credit = b.available));
  ```

- **Subscriptions.** `listPlans` returns the app's plans; users subscribe to those with `userSelectable`. `subscribe(planId)` returns a `Subscription` whose first invoice is paid as a top-up is: its `clientSecret` with the PaymentSheet, or its `checkoutUrl` with `flow: PaymentFlow.checkout`; a plan with a trial needs no payment yet. `changePlan`, `cancelSubscription` (at the end of the period by default, `atPeriodEnd: false` for now), `resumeSubscription` and `listInvoices` do the rest; an open invoice's `hostedInvoiceUrl` is Stripe's page to pay it, such as after a failed renewal. `watchSubscription(id)` and `watchSubscriptions()` follow them live.
- **In Apple's App Store**, see [below](#the-app-store).
- **Lists.** `listPayments`, `listEntries`, `listSubscriptions` and `listInvoices` return a page and its `nextPageToken`; `payments()`, `entries(currency)` and `subscriptions()` walk every page.

### The App Store

In an iOS or macOS app, Apple sells credit packs and subscriptions, with StoreKit. sail does not depend on it: the app buys, with a plugin such as in_app_purchase_storekit or code of its own, and hands the signed transaction to till, which reads it from Apple and credits it once.

```dart
final account = await sail.till.getAppStoreAccount(); // right before selling
final open = account.openSubscriptionId;
final mayBuySubscription = open.isEmpty ||
    (await sail.till.getSubscription(open)).provider == PaymentProvider.PROVIDER_APP_STORE;

// Buy with StoreKit: Product.purchase(options: [.appAccountToken(account.appAccountToken)]).
final bought = await sail.till.submitAppStoreTransaction(jwsRepresentation);
await finishTransaction(); // StoreKit's finish(), only now
```

- **Check the open subscription before selling one.** While `openSubscriptionId` names a subscription that the App Store does not bill, do not sell another: Apple would take the money, till would refuse it with `TILL_SUBSCRIPTION_EXISTS`, and only Apple can give it back. Read it when the user is about to buy, not once at the start.
- **Finish a transaction only after till accepted it.** StoreKit offers an unfinished one again at the next start, so nothing is lost when the network fails or the app is closed; a finished one is gone. If `submitAppStoreTransaction` fails, leave it unfinished: hand it in again later after `TILL_PROVIDER_UNAVAILABLE` or without a network; on `TILL_FORBIDDEN` it belongs to another user of the device, who will hand it in.
- **Hand in all of them**, those of `Transaction.updates` and `Transaction.unfinished` too. Again is harmless.
- **Every purchase carries `appAccountToken`**, by which till knows whose it is. Do not sell when the app's `AppTransaction.environment` is not `account.environment`.
- What it bought is in the answer: a `payment` with `PaymentFlow.appStore`, or a `subscription`. The user changes and cancels such a subscription at its `manageUrl`; `cancelSubscription` and the like fail with `TILL_APP_STORE_MANAGED`. Deleting the account does not end it: see [the account](#the-account).

### Live state

How the watches stay right: till pushes `BalancePush`, `PaymentPush` and `SubscriptionPush` to the user's connected devices through pier, with commands `service << 16 | 1`, `2` and `3`, where the service is till's `push.service`, 16 unless `SailConfig.tillPushService` says otherwise. Pushes come at most once, so each watch also reads the state again whenever pier connects, when `refetch` is called, which `SailLifecycle` does when the app returns to the foreground, and every `pollInterval`, 30 s, while pier is not connected. A read that a push overtook is read again, older payments and subscriptions never replace newer ones, and equal values are emitted once. `watchPayment` closes after `SUCCEEDED` or `CANCELED`, `watchSubscription` after `CANCELED` or `INCOMPLETE_EXPIRED`. The first error, and errors that will not pass, such as `TILL_NOT_FOUND`, reach the stream; the watch goes on until it is canceled or `signOut` ends it. `pushes` decodes till's frames for apps that want them raw, and `PierConnection.pushesOf(service)` gives any backend's.

`package:sail/sail.dart` exports till's types except `Flow`, `Interval` and `Provider`, whose names Flutter and its packages use; the last is `PaymentProvider` there. `import 'package:sail/till.dart' as till;` has them, as `till.Flow` and so on.

## The inbox

`BellClient`, `sail.bell`, is the user's inbox at [bell](https://github.com/luminyra/bell): the notifications that the app's backends sent them.

```dart
sail.bell.watchUnreadCount().listen((n) => setState(() => badge = n));
final page = await sail.bell.listInbox(pageSize: 20); // items, nextPageToken, unreadCount
await sail.bell.markRead([item.id]);
await sail.bell.markAllRead(before: newest.createTime.toDateTime()); // what the user has seen
final p = await sail.bell.getPreferences();
await sail.bell.updatePreferences(p..quietHours = QuietHours(start: '22:00', end: '07:00'));
```

`inbox()` walks every page, `unreadOnly` leaves out what was read. **bell does not push to connected devices.** `watchUnreadCount` and `watchInbox` therefore ask: when pier connects, every `pollInterval`, a minute, at once after a read mark of this client, and on `refetch`, which `SailLifecycle` calls when the app returns; call it too when a push notification arrives. `updatePreferences` replaces all of them, so change what `getPreferences` returned.

**Items that ask for something**, such as an approval, have an `expireTime`. Once that is settled, by the user or somebody else, they get a `closeTime` and an `outcome`, such as `approved`, `denied`, `expired`, `superseded` or `withdrawn`, and bell rewords them. `todoState()` says which it is, `open`, `closed` or `expired`, and `isDone()` whether nothing is left to do: show such an item as done and do not let the user act on it. An item becomes `expired` by the clock, with no news from bell; `InboxNotifier` of `sail_flutter` notifies then too.

```dart
ListTile(
  title: Text(item.title),
  subtitle: Text(switch (item.todoState()) {
    TodoState.closed => item.outcome,
    TodoState.expired => 'Time ran out',
    TodoState.open => item.hasExpireTime() ? 'Until ${item.expireTime.toDateTime().toLocal()}' : '',
  }),
  onTap: item.isDone() ? null : () => open(item),
);
```

`package:sail/bell.dart` has every bell type; `package:sail/sail.dart` those above, since names such as `Notification` are Flutter's too.

## Flags and events

`MastClient`, `sail.mast`, is [mast](https://github.com/luminyra/mast)'s edge API, with and without a signed-in user:

```dart
await sail.mast.getFlags();
if (sail.mast.flags.isOn('new-editor')) showNewEditor();
final limit = sail.mast.flags.value('upload-limit', 10); // 10 when mast does not say
await sail.mast.exposure('new-editor'); // where the user meets it, for an experiment
await sail.mast.track('checkout.finished', value: 9.5, properties: {'items': 3});
```

- **Flags** are evaluated by mast for the user, their platform and the version of `SailConfig.client`. `getFlags` sends the last `ETag` and gets no body when nothing changed; `watchFlags` asks when pier connects and every five minutes. A flag that mast does not name, such as one that was killed, has your fallback. For a start without a network, keep `flags.toJson()` and set `mast.flags` to `FlagSnapshot.fromJson` of it.
- **Events** wait up to 10 seconds or until 50 are there, and go in one request; `flush` sends them now, as `SailLifecycle` does when the app goes to the background. Each has an ID, so that one sent again after a lost answer counts once. At most 1000 wait, in memory, and are lost when the app ends. Properties are JSON and are read when `track` is called: one that cannot be sent, such as a `DateTime`, fails there with an `ArgumentError`; give its `toIso8601String()`.
- **Events stay with their user.** `signOut` sends them while the session is there, for three seconds at most. What could not go then waits until the same user signs in again, and is sent neither as the next user's nor as nobody's: mast takes a user's events with that user's token alone. While a token cannot be had, or after a 401, everything waits and is sent again. Call `mast.refetch` after signing in, as for the flags, to send at once what waited; otherwise it goes with the next event, or within five minutes. Events from before anybody signed in are nobody's, and are sent without a token. The two go apart: when the user's token keeps being refused, nobody's events are still sent, and the other way round.
- **Before signing in**, `SailConfig.anonymousId`, by default the device's ID, stands for the installation. Linking it to the user, with mast's `AliasIdentity` and the user's token or from a backend, makes the events that mast has of it by then theirs. **After signing in, send first what waits, and link then:** `await sail.mast.flush()`, and only when that did not fail the call that links. What arrives without a token after the link stays nobody's.

## Files

`CrateClient`, `sail.crate`, is [crate](https://github.com/luminyra/crate)'s files for the signed-in user:

```dart
final cancel = Completer<void>();
final file = await sail.crate.upload(
  UploadSource(await video.length(), video.openRead), // dart:io's File, or image_picker's XFile
  purpose: 'video', // one of those in crate's configuration
  contentType: 'video/mp4',
  name: 'holiday.mp4',
  onProgress: (sent, total) => setState(() => done = sent / total),
  cancel: cancel.future, // cancel.complete() when the user gives up
);
final [there] = await sail.crate.getDownloadUrls([file.key], variants: ['thumb']);
show(there.variantUrls['thumb'] ?? there.url); // until there.expireTime
```

Keep `file.key`, never an address: whoever has an address can read the file.

- **Not in memory.** `UploadSource` reads ranges of the file, as fast as the network takes them. In a browser each part is read whole before it leaves, 16 MiB by crate's default or up to 64 MiB for a file of one part; a page reads a picked file with `UploadSource(blob.size, (start, end) => Stream.fromFuture(blob.slice(start, end).arrayBuffer().toDart.then((b) => b.toDart.asUint8List())))`. `UploadSource.bytes` takes what is in memory already.
- **In parts.** crate decides on them. Three go at a time, or `parallel`. `onProgress` never goes back; in a browser it moves with each finished part.
- **Failures.** A part that fails, or of which nothing moves for a minute, is sent again up to five times in all, each time to a new address. Addresses are renewed before they expire, by crate's clock, not the device's. What the storage refuses for good is `UPLOAD_FAILED`, with its own code in `metadata['storage']`; what crate refuses has its reason, such as `CRATE_TOO_LARGE`.
- **Canceled or failed**, the upload ends with an `UploadCanceledException` or the error, and is deleted at crate. Signing out cancels those under way. An upload does not go on after the app was closed: start it again.
- **The storage** gets the bytes and the signed headers alone, neither the user's token nor the client headers. For pages it needs the CORS rules of crate's README.
- `files()` lists the user's own files, `deleteFile` deletes one, and `createUpload`, `getPartAddresses` and `completeUpload` are the steps of `upload` for an app that sends the parts itself, such as in the background.

`package:sail/crate.dart` has every crate type under its own name; `package:sail/sail.dart` has crate's `File` as `CrateFile`, and `Download` as `CrateDownload`.

## The feed

`MurmurClient`, `sail.murmur`, is [murmur](https://github.com/luminyra/murmur)'s feed for the signed-in user:

```dart
final post = (await sail.murmur.createPost(
  PostContent(
    text: 'The boat is in.',
    attachments: [FeedAttachment(key: file.key, contentType: file.contentType)],
    tags: ['boats'],
  ),
  requestId: draft.id,
)).post;

final page = await sail.murmur.listPosts(following: true); // posts, nextPageToken
await for (final p in sail.murmur.posts(author: userId)) { … } // page after page, while you listen
await sail.murmur.addReaction(post.id, 'like'); // returns the count and whether it is mine
await sail.murmur.addComment(post.id, 'Which one?', replyTo: comment.id);
await sail.murmur.subscribe(userId);
```

- **Posted once.** Every post and comment has a request ID. sail makes one and tries up to three times while the answer is lost or murmur is away, so its own retries post once. Give your own `requestId`, and keep it with the draft, to try again later: the first post comes back with `duplicate`.
- **Lists.** `listPosts` takes one of `following`, `author`, `audience` and `reaction`, the last for a private one such as what the user saved, and `tags` with any of them. `comments`, `reactors`, `subscriptions` and `subscribers` page through the rest.
- **Not there or not allowed** is the same, `MURMUR_NOT_FOUND`. Which reactions there are, and whether users follow by themselves, is the app's configuration.
- murmur pushes nothing to connected devices; read the list again when the app shows it.

`package:sail/murmur.dart` has every murmur type under its own name; `package:sail/sail.dart` has those whose names others use as `FeedAttachment`, `FeedRef`, `FeedVisibility`, `FeedPerson` and `FeedSubscription`.

## Storage

```dart
abstract interface class Store {
  Future<String?> cursor();                 Future<void> setCursor(String? cursor);
  Future<void> putConversation(Conversation c);  Future<List<Conversation>> conversations(); …
  Future<List<Conversation>> chatList({bool includeHidden});
  Future<void> deleteMessages(Int64 id, Int64 throughSeq);
  Future<void> putMessages(List<Message> m);     Future<List<Message>> messages(Int64 id, {Int64? beforeSeq, int limit}); …
  Future<Int64> syncedSeq(Int64 id);         Future<void> setSyncedSeq(Int64 id, Int64 seq);
  Future<void> putPending(PendingMessage p); Future<List<PendingMessage>> outbox(); …
}
```

- `MemoryStore` keeps everything in memory.
- `SqliteStore` from `sail_sqlite` keeps it in SQLite: `SqliteStore.open(path)`, `SqliteStore.inMemory()`, or any `Database` of package:sqlite3, including its WebAssembly build in the browser. Conversations and messages are stored as their protobuf encoding, keyed by what sail looks them up by, so new lark fields need no schema change; conversations' attributes are also kept in `sail_attributes`, indexed by key and value, for `conversationsWithAttribute`. Tables are prefixed `sail_`. The schema's version is in `sail_meta` under `schema`: opening a database of an older sail migrates it, and a database of a newer sail is refused. Version 2 adds the columns that `chatList` orders by. sail 0.4 passed over pins, marks and reactions, so this migration also drops the cursor, which lists the conversations again, and the messages of conversations that have reactions, which are read again; the outbox stays. sqlite3 is the most used SQLite binding for Dart, maintained with drift, and bundles SQLite for every platform; it is the only third-party package in sail, and it stays out of the core.

A store of your own should pass the conformance suite in [`packages/sail/test/support/store_conformance.dart`](packages/sail/test/support/store_conformance.dart), as both stores do.

## Flutter

```dart
import 'package:sail_flutter/sail_flutter.dart';

final sail = Sail(config, tokens: SecureTokenStore(MySecureStorage()));
// Background state, quick reconnects, fresh state on return.
final lifecycle = SailLifecycle(sail.connection, till: sail.till, bell: sail.bell, mast: sail.mast);
await registerPushToken(sail, PushProvider.fcm, await FirebaseMessaging.instance.getToken() ?? '');
```

- `SailLifecycle` follows `AppLifecycleListener`: paused or hidden tells pier the app is in the background, resumed brings it back, reconnects at once and, with `till`, `bell` and `mast`, reads the state of their watches again. mast's events leave when the app goes.
- `SecureTokenStore` keeps the session in any `SecureKeyValue`; adapt the plugin you use, such as flutter_secure_storage, in six lines (see its doc comment). sail_flutter depends on no plugin.
- `registerPushToken` hands an APNs, FCM or WNS token to ward for the session, which lark reads to reach the device when it is not connected.
- `LiveStreamsNotifier(sail.sync, conversationId)` is a conversation's [streaming messages](#streaming-messages) as a `ValueListenable`: it opens the conversation for sail, and `dispose` closes it.
- `InboxNotifier(sail.bell)` is the newest items of [the inbox](#the-inbox) as a `ValueListenable`, with the `unreadCount`. It also notifies when an item's time is over.
- `ReportForm` is the state of a form that [reports](#reports) a message, a post or a comment.
- [`example`](packages/sail_flutter/example) is a chat app on the headless SDK: sign up or in, the conversation list with unread counts, a chat with the outbox state, reactions, pins, streams as they grow, machines marked, the inbox, the feed, reporting what others wrote, deleting the account, and the gateway's word on old versions.

Flutter's `ConnectionState` is a different type from sail's `PierState`.

## Errors

Every failure a server reports is a `SailException`. `kind` tells what sort it is, whoever reported it:

| `kind` | When |
|---|---|
| `unauthenticated` | 401, after one refresh of the token |
| `forbidden` | 403 |
| `notFound`, `conflict` | 404, 409 |
| `rateLimited` | 429 of a service or the gateway, or a `…RATE_LIMITED` over pier |
| `unavailable` | 5xx, a timeout, no connection |
| `upgradeRequired` | the gateway's client policy: an `UpgradeRequiredException` |
| `refused` | any other 4xx, or a code over pier |

`retryAfter` is how long the server asked to wait, when it did; the outbox, sync, watches, mast's events and the connection honour it and back off otherwise. The gateway's own errors have only a general `code`, such as `UNAUTHENTICATED` or `RESOURCE_EXHAUSTED`; a service's have its reason, and `domain` names who defines it, such as `lark.luminyra.dev`.

The `code` is the server's: pier's (`PIER_TIMEOUT`, `PIER_RATE_LIMITED`, …), lark's reasons (`LARK_CURSOR_EXPIRED`, `LARK_CONVERSATION_NOT_FOUND`, the streams' in `StreamErrors`, …), ward's reasons (`INVALID_LOGIN`, `INVALID_REFRESH_TOKEN`, …), crate's (`CRATE_TOO_LARGE`, `CRATE_DAILY_LIMIT`, …), murmur's (`MURMUR_NOT_FOUND`, `MURMUR_RATE_LIMITED`, …), till's reasons (`TILL_NOT_FOUND`, `TILL_FORBIDDEN`, `TILL_IDEMPOTENCY_CONFLICT`, `TILL_NOT_CANCELABLE`, `TILL_STRIPE_REJECTED`, `TILL_STRIPE_UNAVAILABLE`, …), a `message` meant for users when the server gave one, and the HTTP `status` for HTTP calls. sail's own are `SAIL_TIMEOUT`, `SAIL_UNSUPPORTED`, `SAIL_CANCELED`, `UPLOAD_FAILED` when a storage refuses a file, and `SAIL_DISCONNECTED` (`DisconnectedException`, with the close reason). `isTransient` says whether retrying later may help.

## Testing

- **Frames** against `test/vectors.json`, which [`tool/vectors`](tool/vectors) writes with moor's Go codec.
- **Protocol** against a fake pier in process: authentication, pings, refresh, every close reason, backoff, dropped connections, background state.
- **Sync** against the fake pier and a fake lark: bootstrap, pushes, gaps, offline catch-up, expired cursors, the outbox, duplicates, recall, notices, attribute changes pushed and pulled, and streams: deltas, replaced text, missed deltas, finishing, aborts and expiry, `ListStreams` on open and reconnect, large groups without deltas, and `StreamWriter`'s retries, resumption and out-of-order recovery, over pier and HTTP.
- **Payments** against a fake till over HTTP and the fake pier: the JSON that till's gateway reads and writes, gateway paths, token refresh on 401, paging, error reasons, and the watches: pushes, reads on reconnect, polling while disconnected, deduplication, cancellation and terminal payments and subscriptions.
- **The gateway layer**: prefixes and encoding, every status with and without a reason, `Retry-After`, client versions over HTTP and in handshakes, and what must not travel, such as the token to a store.
- **The account, the inbox, flags and events** against fakes that answer with the services' JSON.
- **Uploads** over real sockets to a fake crate and store: parts, retries, renewed addresses, stalls, canceling, and how much of a large file is read ahead; in Chrome across origins, against a store that refuses headers beyond crate's CORS rules.
- **The user's list** on two devices of one user: pins, marks, cleared history, reactions, silence, unread counts after time away, and kinds of tomorrow.
- **Transports** over real TCP and WebSocket sockets, and in Chrome against a fake pier and gateway on the VM.
- **Stores** with the conformance suite, for memory and SQLite, in memory and in a file across a restart, attributes included, and the SQLite migrations from sail 0.3's and 0.4's schemas.
- **End to end** against the real services behind a real quay: [`tool/e2e.sh`](tool/e2e.sh) builds quay, ward, pier, lark, till with its fakes of Stripe and the App Store, bell, mast, crate and murmur from the Luminyra workspace, and starts PostgreSQL, Redis, NATS, Mailpit and an S3 store with Compose. Every request goes through quay under a prefix. Users chat, go offline and catch up, buy a pack from Stripe and the App Store, read their inbox and flags, upload files, post to the feed, manage their account, and meet quay's own refusals. A service that is not released is left out, and named, unless `E2E_GOWORK` names a `go.work` to build it with. `E2E_LOCAL=1` runs it without Docker, on local PostgreSQL and `nats-server`, with a stand-in for the store that checks no signatures and fails a part of every upload. `E2E_WEB=1` adds a page in Chrome.

## Limitations

- No UI: sail is headless. The example app is a demo, not a kit.
- No payment UI either: confirming a `clientSecret` needs Stripe's SDK in the app, such as flutter_stripe, or a browser for `checkoutUrl`. The end-to-end suite pays at till's fake Stripe, not at a provider.
- In a browser, sessions need the page on ward's site; see [Signing in](#signing-in).
- Passkeys need the platform's credential API; sail passes ward's options and the answers through but does not call it. Connecting a provider's account needs ward's login page in a browser.
- bell, mast and murmur push nothing to connected devices: the watches of the first two ask.
- Uploads to crate do not go on in the background or after a restart.
- StoreKit itself, buying, finishing and its page to cancel a subscription, is the app's.
- mast's events wait in memory, and go with the app if it is closed before they are sent.
- Reactions of messages that `history` loaded are as of then; later changes come with sync.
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
(cd packages/sail_flutter/example && flutter test)
tool/e2e.sh                  # the real services behind quay; needs the Luminyra workspace, Go and Docker
E2E_LOCAL=1 tool/e2e.sh      # without Docker: needs PostgreSQL and nats-server
tool/generate.sh             # regenerate the Dart bindings from ../<service>/api
```

## License

[MIT](LICENSE)
