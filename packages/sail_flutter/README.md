# sail_flutter

Flutter glue for [sail](https://pub.dev/packages/sail):

- `SailLifecycle` tells pier when the app goes to the background, so that lark sends push notifications instead of frames, and reconnects at once when it returns.
- `SecureTokenStore` keeps the session's tokens in the platform's secure storage through a small `SecureKeyValue` interface, which you adapt to the plugin you use, such as flutter_secure_storage.
- `InboxNotifier` is the user's inbox as a `ValueListenable`, and `LiveStreamsNotifier` a conversation's streaming messages.
- `ReportForm` is the state of a form that reports a message, a post or a comment.
- `registerPushToken` hands an APNs, FCM or WNS token to ward for the session.

```dart
final sail = Sail(config, tokens: SecureTokenStore(MySecureStorage()));
final lifecycle = SailLifecycle(sail.connection);
await registerPushToken(sail, PushProvider.fcm, fcmToken);
```

The [example](example) is a chat app on the headless SDK. See the [repository's README](https://github.com/luminyra/sail#flutter).
