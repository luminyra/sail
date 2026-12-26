## Unreleased

- `SyncEngine.history` and the first messages of a conversation read on when lark ends a page sooner than asked for, as it does with long messages, so that nothing is missing in between. `LarkClient.listStreams` follows lark's pages.
- `LarkClient.reportMessages`, `MurmurClient.reportPost` and `reportComment` report what others wrote to the app's operators; `Message.canReport`.
- `InboxItem` has `expireTime`, `closeTime` and `outcome`, with `todoState` and `isDone`.
- `Sail.deleteAccount` deletes the account and signs out, but first throws `SubscriptionsContinue` for App Store subscriptions that go on being charged. `TillClient.subscriptionsToCancel`, `Subscription.renews` and `onlyUserCancels`.
- `MastClient`: events of a user who signed out wait until they sign in again, and all wait while no access token can be had, instead of going as nobody's, which mast rejects. `refetch` sends what waited; `MastClient.user` names the user without a token.
- `MastClient`: events that wait for another user, and a token that keeps being refused, no longer hold up the others. `track` fails with an `ArgumentError` for what cannot be sent as JSON, such as a `DateTime`, which held up all events; `close` always closes the HTTP client.
- `MastClient`: a user who signs in without `reset` no longer inherits how long the one before was put off after failures. `flush`, and so signing out and `close`, tries again what failed a moment ago in a flush already under way. After `close`, `track` and `flush` do nothing, instead of setting a timer and sending with the closed client.
- **Breaking:** `MastClient.send` fails with an `ArgumentError` for events of a user who is not signed in, and when the token cannot be had.

## 0.5.0

- `SailConfig.gateway`: every service behind one gateway, by prefix. All clients keep the path of their address.
- `SailException.kind`, `domain`, `metadata` and `retryAfter`; `Retry-After` is honoured.
- `SailConfig.client` and `Sail.upgrades`: "upgrade required" and "upgrade recommended" from quay v0.18.0 or later, with client policies.
- `AccountClient`, `BellClient` and `MastClient`; passkey sign-in; `Session.switchOrganization`.
- lark's search, reactions, pins, silence, cleared history, and, with lark v0.17.0 or later, `markUnread`, `unhideConversation` and `clientGroupId`; `SyncEngine` keeps their state in step.
- till's credit packs, refunds, and Alipay's and WeChat Pay's flows.
- `CrateClient`: uploads of any size in parts, with progress, canceling and retries, and downloads; `MurmurClient`: posts, reactions, comments and following. They need crate and murmur, v0.1.0 or later.
- till's App Store purchases, with till v0.13.0 or later: `getAppStoreAccount`, `submitAppStoreTransaction`.
- Fixed: native sessions refresh, sync survives conversations that go away, and rate-limited messages are sent again.
- **Breaking** for stores of your own: `Store.chatList` and `Store.deleteMessages`. `SailConfig.pier` and `lark` are nullable.

## 0.4.0

- Conversation attributes: kept in the store, replaced by `ATTRIBUTES_CHANGED` messages, filtered by `listConversations(attributeKey:, attributeValue:)` and `Store.conversationsWithAttribute`.
- Streaming messages: `SyncEngine.streams`, `watchStreams`, `openConversation`, `readStream` and `StreamsChanged` from lark's `StreamDelta` and `StreamNotice`; the six stream methods on `LarkClient`; `StreamWriter`; `StreamErrors`.
- `MachineIds`, `SailConfig.machinePrefixes` and `Sail.isMachine`.
- `package:sail/lark.dart`; `package:sail/sail.dart` exports lark's `Stream` as `LarkStream`.
- **Breaking** for stores of your own: `Store.conversationsWithAttribute`.

## 0.3.0

- `TillClient` (`Sail.till`, `SailConfig.till`): till's top-ups, prepaid credit, payments, plans, subscriptions and invoices for the signed-in user, with token refresh on 401.
- `watchBalance`, `watchPayment`, `watchSubscription` and `watchSubscriptions`, live from till's pushes over pier, refetched on connect and on `refetch`, polled while disconnected.
- till's protobuf types; `package:sail/till.dart` also has `Flow` and `Interval`.
- `PierConnection.pushesOf(service)`.

## 0.2.0

- Every lark method over pier while connected, with an HTTP fallback for older lark.
- `sendAttachment` and `upload`: presigned uploads with progress.
- Browser sessions on ward's HttpOnly cookie: credentialed requests, cookie refresh and `Session.resume`.

## 0.1.0

- First release: pier's protocol, ward's sessions, lark's API, the sync engine with its outbox, and an in-memory store.
