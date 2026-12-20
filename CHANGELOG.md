# Changelog

All notable changes to this project are documented in this file. The format
is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this
project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).
Each package also has its own CHANGELOG for pub.dev.

## [Unreleased]

### Fixed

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
