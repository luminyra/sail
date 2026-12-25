## Unreleased

- `InboxNotifier`: the inbox as a `ValueListenable`, which also notifies when the time of an item is over.
- `ReportForm`: the state of a form that reports a message, a post or a comment.
- The example shows the inbox and the feed, reports what others wrote, and deletes the account.

## 0.5.0

- Requires sail 0.5.0.
- `SailLifecycle` takes `bell` and `mast`: their watches ask again when the app returns, and mast's events are sent when it goes.

## 0.4.0

- `LiveStreamsNotifier`: a conversation's streaming messages as a `ValueListenable`. The example shows them and marks machines.

## 0.3.0

- Requires sail 0.3.0.
- `SailLifecycle` takes an optional `till` and refetches its watches when the app returns to the foreground.

## 0.2.0

- Requires sail 0.2.0.

## 0.1.0

- First release: `SailLifecycle`, `SecureTokenStore`, `registerPushToken` and a demo app.
