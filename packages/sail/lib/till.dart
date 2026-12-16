/// till's payment API for a signed-in user, with every till type. sail.dart
/// exports the same but `Flow` and `Interval`, whose names Flutter's
/// widgets and animations use too; import this library, with a prefix in
/// Flutter code, for those two.
library;

export 'src/proto/till/payment/v1/payment.pb.dart'
    hide CreditServiceApi, PaymentServiceApi, SubscriptionServiceApi;
export 'src/till/till_client.dart';
