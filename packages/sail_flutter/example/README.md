# sail example

A chat app on the headless sail SDK: sign up or in with ward, the conversation list with unread counts, and a chat with the outbox state. Point it at ward, pier and lark with `--dart-define`; `tool/e2e.sh` with `KEEP=1` leaves such a stack running on the host and prints nothing else, so read the app ID from `e2e/.state/lark.yaml`.

```sh
flutter run -d chrome \
  --dart-define=WARD=http://127.0.0.1:18080 --dart-define=APP=<app id> \
  --dart-define=PIER=ws://127.0.0.1:17001/ --dart-define=LARK=http://127.0.0.1:18081
```

Native platforms use `tcp://127.0.0.1:17000` for `PIER`. ward must list the browser's origin in the app's allowed origins for the web build.

Android, iOS, macOS and Windows builds prepare their launcher icons and launch artwork automatically. The first native build needs access to `images.luminyra.dev`. Each download is checked against the pinned SHA-256 and size in `tool/native_icons.json` before it is cached or packaged.

To warm the cache before an offline build, run `flutter pub get` and `dart run tool/native_icons.dart all` from this directory. Subsequent builds reuse the verified files in `.native-icons-cache/`, including after `flutter clean`. Set `SAIL_NATIVE_ICONS_OFFLINE=1` to prevent artwork downloads. A missing or invalid cache entry then fails the build if the generated image also needs to be restored. Web and Linux builds have no native icon download step.
