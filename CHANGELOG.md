# Changelog

All notable changes to this project are documented in this file. The format
is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this
project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).
Each package also has its own CHANGELOG for pub.dev.

## [Unreleased]

### Added

- `sail`: `MastClient.user`, the signed-in user as the device knows them, who names events while no token can be had. `Sail` sets it.
- `sail`: reports. `LarkClient.reportMessages`, `MurmurClient.reportPost` and `reportComment` tell the app's operators of messages, posts and comments of others, and `Message.canReport` says which messages can be. They need a lark and a murmur with reports, newer than v0.17.0 and v0.1.0.
- `sail`: `InboxItem` has bell's `expireTime`, `closeTime` and `outcome`, and `todoState` and `isDone`, by which an app shows what was settled, or is over, as done.
- `sail`: `Sail.deleteAccount` deletes the account and signs out. While the user has subscriptions in the App Store that go on being charged, and has not been told of them, it deletes nothing and throws `SubscriptionsContinue`, which has them with their `manageUrl`. `TillClient.subscriptionsToCancel` lists them; `Subscription.renews` and `onlyUserCancels`.
- `sail_flutter`: `InboxNotifier`, the inbox as a `ValueListenable` that also notifies when an item's time is over, and `ReportForm`, the state of a form that reports.
- The example has the inbox, the feed, reports and deleting the account.
- `tool/e2e.sh` puts the apps of till and bell into their databases, where they now are, and covers reports and deleting an account with a subscription.

### Fixed

- `sail`: the history of a conversation has no gaps when lark ends a page sooner than asked for, as it does with long messages so that they fit through pier. `LarkClient.listStreams` follows lark's pages.
- `sail`: `MastClient` no longer sends events as nobody's when they are a user's. Those of a user who signed out wait until that user signs in again, and all wait while the access token cannot be had; mast rejects a user's events without their token, so they were lost. Events never go with the token of another who signs in meanwhile. `refetch` also sends what waited.
- `sail`: events that wait for another user no longer hold up those of the user who is signed in, for up to five minutes, and a user whose token keeps being refused no longer holds up events without one. `flush` tries both and then fails with the first error.
- `sail`: `MastClient.track` fails with an `ArgumentError` for properties or a value that JSON has no form for, such as a `DateTime`. Such an event waited, nothing after it was sent, and `close` failed and left the HTTP client open, which it now closes whatever happens. Properties are those at the time of the call, also when the app changes them later.
- `sail`: when another user signs in without `MastClient.reset`, their events no longer wait for as long as those of the user before were put off after failures.
- `sail`: `MastClient.flush`, called while a flush is under way, tries again what failed in that one, so that signing out and `close` leave no event behind that could go. It joined the other and failed with it.
- `sail`: `MastClient.track` and `flush` do nothing after `close`. They set a timer, and sent with the closed HTTP client.
- **Breaking:** `MastClient.send` fails with an `ArgumentError` for events of a user who is not signed in, and when the token cannot be had.

## [0.5.0] - 2026-12-24

Released as `v0.5.0`: `sail`, `sail_sqlite` and `sail_flutter` 0.5.0.

### Added

- `sail`: services behind one gateway. `SailConfig.gateway(address, ward: …, appId: …)` puts lark, till, bell, mast, crate, murmur and pier (`wss://`) behind default prefixes, each of which can be another prefix or address; ward has an address of its own. `SailConfig.pier` and `lark` are optional, and clients are made when first used.
- `sail`: `SailException.kind`, an `ErrorKind` by status or code, with `domain`, `metadata` and `retryAfter`, so that a gateway's 401, 403, 429 and 503 without a reason are told apart as a service's errors are. The outbox, sync, watches and the connection wait as long as `Retry-After` says and back off otherwise.
- `sail`: client versions, for quay v0.18.0 or later, with client policies. `SailConfig.client` names the app's platform and version in `X-Client-Platform` and `X-Client-Version`, and in the query of pier's WebSocket handshake; `clientHeaders` picks the services that hear of it, in a browser neither ward nor mast by default, whose CORS does not allow the headers yet. `Sail.upgrades` tells `UpgradeRequired` and `UpgradeRecommended` once each; refused calls throw `UpgradeRequiredException`, and a connection stops as `Outdated`.
- `sail`: `AccountClient`, `Sail.account`: profile, username, password, email, phone, second factor, passkeys, providers, sessions, security events, organizations, machines and deletion. `WardClient` gains passkey sign-in and the calls behind mailed links; `Session.switchOrganization`.
- `sail`: `BellClient`, `Sail.bell`: the inbox, unread count, read marks and preferences, with `watchUnreadCount` and `watchInbox`, which ask, since bell does not push to devices. `package:sail/bell.dart` has every bell type.
- `sail`: `MastClient`, `Sail.mast`: flag snapshots with `ETag`, `watchFlags`, events in batches with IDs of their own, and exposures.
- `sail`: the rest of lark's `ChatService`: `searchMessages`, `search`, `clearHistory`, `addReaction`, `removeReaction`, `listReactions`, `reactions`, `setPinned`, `setMemberSilence`, `setGroupSilence`, `members`, and `pinnedFirst` and `includeSummary` of `listConversations`. `markUnread`, `unhideConversation` and `createGroup`'s `clientGroupId` need lark v0.17.0 or later; an older one fails the first two with `SAIL_UNSUPPORTED` and ignores the third.
- `sail`: `SyncEngine` keeps pins, marks of unread, silence, cleared history and reactions in step on all of the user's devices, and has the calls that change them, such as `setPinned`, `markUnread`, `hideConversation`, `unhideConversation`, `clearHistory`, `addReaction` and `createGroup`. `HistoryCleared` and `MemberSilenced` events, `Message.isUnknownKind` and `countsAsUnread`.
- `sail`, `sail_sqlite`: `Store.chatList`, the user's list with the pinned first and without hidden conversations, and `Store.deleteMessages`.
- `sail`: `TillClient.listPacks`, `buyPack` and `listRefunds`, and Alipay's and WeChat Pay's flows in `PaymentFlow`, with `payerOpenid`.
- `sail`: `CrateClient`, `Sail.crate`, for crate v0.1.0 or later: `upload` sends a file of any size straight to the storage, a few parts at a time, read a range at a time from an `UploadSource`, with progress, canceling, retries of single parts and renewed addresses; `getDownloadUrls`, `files`, `deleteFile` and the calls that `upload` is made of. `package:sail/crate.dart` has every crate type.
- `sail`: `MurmurClient`, `Sail.murmur`, for murmur v0.1.0 or later: posts, reactions, comments, subscriptions and people, with paging streams, and request IDs by which a retry posts once. `package:sail/murmur.dart` has every murmur type.
- `sail`: `TillClient.getAppStoreAccount` and `submitAppStoreTransaction`, and `PaymentFlow.appStore`, for what an app sells with StoreKit. They need till v0.13.0 or later.
- `sail_flutter`: `SailLifecycle` takes `bell` and `mast`.
- `tool/e2e.sh`: every request goes through a real quay, and till with its fakes of Stripe and the App Store, bell, mast, crate and murmur are covered. Unreleased services are left out unless `E2E_GOWORK` builds them. `E2E_LOCAL=1` runs without Docker, `E2E_WEB=1` adds a page in Chrome.

### Changed

- `sail`: **Breaking** for stores of your own: `Store` gains `chatList` and `deleteMessages`.
- `sail`: **Breaking**: `SailConfig.pier` and `SailConfig.lark` are nullable. A switch over `PaymentFlow` or `SyncEvent` has new cases.
- `sail`: `Message.isShown` is false for reactions, and for messages of kinds sail does not know unless they have something to show.
- `sail_sqlite`: schema version 2. Opening a database of sail 0.4 adds the columns of `chatList`, drops the sync cursor, and reads the messages of conversations with reactions again. The outbox stays.
- `sail`: lark's and bell's calls refresh the token once after a 401, as till's did.
- `sail`: the Dart bindings are generated from the newest `.proto` files of lark, till, bell, crate and murmur.

### Fixed

- `sail`: `WardClient` and `LarkClient` keep the path of their address, as `TillClient` did: `https://api.example.com/lark` lost its `/lark`.
- `sail`: sessions outside a browser refresh. ward's HTTP API hands the refresh token over in a cookie, which sail did not read, so a native session ended with its first access token.
- `sail`: a conversation that was disbanded or left while a sync ran no longer stops the sync, over pier.
- `sail`: a message that lark refused with `LARK_RATE_LIMITED` over pier waits and is sent again, instead of failing for good.
- `sail`: a sync that failed for a reason that may pass is tried again without waiting for the next connect.
- `sail`: unread counts include the messages that a sync brought, and count a message pushed twice once.
- `sail`: `LarkClient.upload` reads its stream as the network takes it, instead of holding the whole file in memory while it uploads.
- `sail`: a push that does not decode no longer reaches the zone as an uncaught error.
- tool/vectors: the vector generator exits with status 1 when writing the JSON fails, instead of leaving a cut `vectors.json` behind with status 0.

## [0.4.0] - 2026-12-18

Released as `v0.4.0`: `sail`, `sail_sqlite` and `sail_flutter` 0.4.0.

### Added

- `sail`: lark's conversation attributes. `Conversation.attributes` and `ConversationActivity.attributes` are kept in the store; an `ATTRIBUTES_CHANGED` system message, pushed or pulled, replaces the stored attributes with its `SystemEvent.attributes`, in seq order, without counting as unread or showing a hidden conversation again. `LarkClient.listConversations` and `conversations` take `attributeKey` and `attributeValue`, which must be given together. `Message.isAttributesChange` and `isShown` tell a chat which messages are entries of their own.
- `sail`: `Store.conversationsWithAttribute(key, value)`, in `MemoryStore` and `SqliteStore`.
- `sail`: streaming messages, received. `SyncEngine` follows `StreamDelta` (`0x00018006`) and `StreamNotice` (`0x00018007`) pushes: `streams(conversationId)` and `watchStreams(conversationId)` give the streams being written as `LiveStream`s, and `StreamsChanged` events tell of each change. A delta appends its text, or replaces it with `replace`; a skipped index reads the stream again with GetStream; the stream leaves the list when its message, which names it in `streamId`, is stored, on `FINISHED`, and on `ABORTED`, `EXPIRED` and `REJECTED`, and a late delta does not bring it back. `openConversation` and `closeConversation` mark the conversations the app shows, whose streams are read with ListStreams when opened and on each connect, as are those of streams sail follows. `readStream` reads one with GetStream, for groups beyond lark's `delivery.full_push_limit`, which get no deltas. The streams are kept in memory.
- `sail`: `LarkClient.startStream`, `appendStream`, `finishStream`, `abortStream`, `listStreams` and `getStream`, over pier (`0x0001001c` to `0x00010021`) while connected and HTTP otherwise; `StreamDeltaPushed` and `StreamNoticed` pushes; lark's `Stream` message as `LarkStream`.
- `sail`: `StreamWriter`, which writes a stream: it numbers the pieces, retries failures that may pass with the same index so a piece lands once, finds out on the next call whether a piece whose retries ran out landed, continues from lark's `next_index` after `LARK_STREAM_OUT_OF_ORDER` or another writer's pieces, and finishes with `next_index`. `StreamErrors` names `LARK_STREAM_NOT_FOUND`, `LARK_STREAM_ENDED`, `LARK_STREAM_OUT_OF_ORDER` and `LARK_TOO_MANY_STREAMS`.
- `sail`: `MachineIds`, `SailConfig.machinePrefixes`, `['machine_']` by default, and `Sail.isMachine(id)`, to mark bots and agents as lark's `users.machine_prefixes` does.
- `sail`: `package:sail/lark.dart`, lark's API with every lark type under its own name, `Stream` included.
- `sail_sqlite`: a schema version in `sail_meta` under `schema`, and migrations: version 1 adds the `sail_attributes` table, filled from the conversations already stored. A database of a newer sail is refused.
- `sail_flutter`: `LiveStreamsNotifier`, a conversation's streams as a `ValueListenable`. The example shows streams as they grow and marks machines.

### Changed

- `sail`: the Dart bindings are generated from lark's newest `.proto` files: conversation attributes, streams and `Message.stream_id`. `package:sail/sail.dart` exports lark's `Stream` message as `LarkStream`, since Dart has a `Stream`.
- `sail`: **Breaking** for stores of your own: `Store` gains `conversationsWithAttribute`.
- `sail`: an activity in `Sync` shows a hidden conversation again only when it brought a message other than an attribute change, and updates the conversation's `silence_all` and attributes.

## [0.3.0] - 2026-12-16

Released as `v0.3.0`: `sail`, `sail_sqlite` and `sail_flutter` 0.3.0.

### Added

- `sail`: `TillClient`, `Sail.till` with `SailConfig.till`: till's API for the signed-in user over HTTP/JSON, to till or a gateway route. Top-ups (`topUp` with a PaymentIntent or Stripe Checkout, idempotency keys made when not given), `getPayment`, `listPayments`/`payments`, `cancelPayment`, `getBalance`, `listEntries`/`entries`, `listPlans`, `subscribe`, `getSubscription`, `listSubscriptions`/`subscriptions`, `changePlan`, `cancelSubscription`, `resumeSubscription` and `listInvoices`. A 401 refreshes the session's token once and retries.
- `sail`: `watchBalance`, `watchPayment`, `watchSubscription` and `watchSubscriptions`: live from till's `BalancePush`, `PaymentPush` and `SubscriptionPush` frames over pier (service `SailConfig.tillPushService`, 16 by default), read again on every connect and on `TillClient.refetch`, polled while pier is not connected, deduplicated; `watchPayment` and `watchSubscription` end in a terminal state. `TillClient.pushes` decodes the frames.
- `sail`: till's Dart bindings, generated from its `.proto` by `tool/generate.sh` (`TILL_API`). `package:sail/sail.dart` exports them except `Flow` and `Interval`, which Flutter's names clash with; `package:sail/till.dart` exports all.
- `sail`: `PierConnection.pushesOf(service)`, the push frames of one backend, for any number of listeners.
- `sail_flutter`: `SailLifecycle(connection, till: …)` refetches till's watches when the app returns to the foreground.

### Changed

- `sail`: `TILL_STRIPE_UNAVAILABLE` counts as transient. `subjectOf` moved to `session.dart`; it is still exported.
- `tool/e2e.sh` writes ward's, pier's and lark's configuration in TOML, which ward v0.13.0, pier v0.6.0 and lark v0.11.0 read.

## [0.2.0] - 2026-12-16

Released as `v0.2.0`: `sail`, `sail_sqlite` and `sail_flutter` 0.2.0.

### Added

- `sail`: `LarkClient.sendAttachment` and `upload`: presign over lark, PUT the bytes straight to the store with the signed headers and progress, then send the message under a client message ID.
- `sail`: browser sessions with ward's HttpOnly cookie. In a browser the ward client sends credentials, `refresh` and `logout` with an empty token use the cookie, and `Session.resume` (`Sail.restore`) signs a reloaded page back in.

### Changed

- `sail`: every `LarkClient` method goes over pier while connected, as lark 0.10 serves them all; against an older lark the conversation and member methods fall back to HTTP on `LARK_UNKNOWN_COMMAND`.
- `sail`: the Dart bindings include lark 0.10's commands.
- The end-to-end suite builds ward, pier and lark against their released dependencies, adds an S3 store, and checks every method and an upload over pier alone.

## [0.1.0] - 2026-12-16

Released as `v0.1.0`: `sail`, `sail_sqlite` and `sail_flutter` 0.1.0.

### Added

- `sail`: pier's frame codec, checked against moor's vectors; TCP, TLS and WebSocket transports on native platforms and WebSocket in browsers; `PierConnection` with authentication, pings, in-band token refresh, request matching, background state and reconnects by close reason with backoff and jitter.
- `sail`: `WardClient` and `Session` for password, code and second-factor sign-in, devices, single-flight token refresh, sign-out and push tokens.
- `sail`: `LarkClient` with every `ChatService` method, the seven chat commands over pier when connected and HTTP otherwise, and typed pushes.
- `sail`: `SyncEngine` with cursor sync, bootstrap, gap filling, expired-cursor recovery, recall and edit events, unread counts, and an outbox that sends each message once; `Store` and `MemoryStore`; the `Sail` facade.
- `sail_sqlite`: `SqliteStore` on package:sqlite3.
- `sail_flutter`: `SailLifecycle`, `SecureTokenStore`, `registerPushToken` and a demo app.
