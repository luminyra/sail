/// till's payment API for a signed-in user, with every till type. sail.dart
/// exports the same but `Flow`, `Interval` and `Provider`, whose names
/// Flutter and its most used packages have too; import this library, with a
/// prefix in Flutter code, for those three.
library;

export 'src/proto/till/payment/v1/payment.pb.dart'
    hide AppStoreServiceApi, CreditServiceApi, PaymentServiceApi, SubscriptionServiceApi;
export 'src/till/till_client.dart';
