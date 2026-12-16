# Changelog

All notable changes to this project are documented in this file. The format
is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this
project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).
Each package also has its own CHANGELOG for pub.dev.

## [Unreleased]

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
