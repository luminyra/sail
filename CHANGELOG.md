# Changelog

All notable changes to this project are documented in this file. The format
is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this
project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).
Each package also has its own CHANGELOG for pub.dev.

## [Unreleased]

## [0.1.0] - 2026-12-16

Released as `v0.1.0`: `sail`, `sail_sqlite` and `sail_flutter` 0.1.0.

### Added

- `sail`: pier's frame codec, checked against moor's vectors; TCP, TLS and WebSocket transports on native platforms and WebSocket in browsers; `PierConnection` with authentication, pings, in-band token refresh, request matching, background state and reconnects by close reason with backoff and jitter.
- `sail`: `WardClient` and `Session` for password, code and second-factor sign-in, devices, single-flight token refresh, sign-out and push tokens.
- `sail`: `LarkClient` with every `ChatService` method, the seven chat commands over pier when connected and HTTP otherwise, and typed pushes.
- `sail`: `SyncEngine` with cursor sync, bootstrap, gap filling, expired-cursor recovery, recall and edit events, unread counts, and an outbox that sends each message once; `Store` and `MemoryStore`; the `Sail` facade.
- `sail_sqlite`: `SqliteStore` on package:sqlite3.
- `sail_flutter`: `SailLifecycle`, `SecureTokenStore`, `registerPushToken` and a demo app.
