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
