import 'package:sail/sail.dart';

/// Hands the device's push token to ward for the signed-in session, so that
/// lark reaches the device through APNs, FCM or WNS while the app is not
/// connected.
///
/// Get the token from your push plugin, such as firebase_messaging's
/// `FirebaseMessaging.instance.getToken()` for FCM or the APNs device token
/// on iOS, and call this after each sign-in and whenever the plugin reports
/// a new token:
///
/// ```dart
/// await registerPushToken(sail, PushProvider.fcm, token);
/// FirebaseMessaging.instance.onTokenRefresh.listen((t) => registerPushToken(sail, PushProvider.fcm, t));
/// ```
///
/// [environment] is `sandbox` or `production` for APNs and empty for the
/// others. An empty [token] clears the provider's.
Future<void> registerPushToken(
  Sail sail,
  PushProvider provider,
  String token, {
  String environment = '',
}) async {
  final access = await sail.session.accessToken();
  await sail.ward.setPushToken(access.value, provider, token, environment: environment);
}
