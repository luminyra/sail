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
