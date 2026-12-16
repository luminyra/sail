// This is a generated file - do not edit.
//
// Generated from till/payment/v1/payment.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

/// Purpose says what a payment pays for.
class Purpose extends $pb.ProtobufEnum {
  static const Purpose PURPOSE_UNSPECIFIED =
      Purpose._(0, _omitEnumNames ? '' : 'PURPOSE_UNSPECIFIED');

  /// An order of the app's: its amount is income.
  static const Purpose PURPOSE_ORDER = Purpose._(1, _omitEnumNames ? '' : 'PURPOSE_ORDER');

  /// Prepaid credit: its amount becomes the customer's credit.
  static const Purpose PURPOSE_TOP_UP = Purpose._(2, _omitEnumNames ? '' : 'PURPOSE_TOP_UP');

  /// An invoice of a subscription: its amount is income. till creates
  /// these as Stripe bills; nobody creates them with CreatePayment.
  static const Purpose PURPOSE_SUBSCRIPTION =
      Purpose._(3, _omitEnumNames ? '' : 'PURPOSE_SUBSCRIPTION');

  static const $core.List<Purpose> values = <Purpose>[
    PURPOSE_UNSPECIFIED,
    PURPOSE_ORDER,
    PURPOSE_TOP_UP,
    PURPOSE_SUBSCRIPTION,
  ];

  static final $core.List<Purpose?> _byValue = $pb.ProtobufEnum.$_initByValueList(values, 3);
  static Purpose? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const Purpose._(super.value, super.name);
}

/// Flow says how the customer pays.
class Flow extends $pb.ProtobufEnum {
  /// A PaymentIntent, confirmed by the client with Stripe.js or a mobile
  /// SDK using client_secret.
  static const Flow FLOW_UNSPECIFIED = Flow._(0, _omitEnumNames ? '' : 'FLOW_UNSPECIFIED');
  static const Flow FLOW_PAYMENT_INTENT = Flow._(1, _omitEnumNames ? '' : 'FLOW_PAYMENT_INTENT');

  /// A Stripe Checkout page, at checkout_url.
  static const Flow FLOW_CHECKOUT = Flow._(2, _omitEnumNames ? '' : 'FLOW_CHECKOUT');

  static const $core.List<Flow> values = <Flow>[
    FLOW_UNSPECIFIED,
    FLOW_PAYMENT_INTENT,
    FLOW_CHECKOUT,
  ];

  static final $core.List<Flow?> _byValue = $pb.ProtobufEnum.$_initByValueList(values, 2);
  static Flow? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const Flow._(super.value, super.name);
}

/// PaymentStatus is where a payment stands.
class PaymentStatus extends $pb.ProtobufEnum {
  static const PaymentStatus PAYMENT_STATUS_UNSPECIFIED =
      PaymentStatus._(0, _omitEnumNames ? '' : 'PAYMENT_STATUS_UNSPECIFIED');

  /// Recorded, but Stripe has not been reached yet; till keeps trying.
  static const PaymentStatus PAYMENT_STATUS_PENDING =
      PaymentStatus._(1, _omitEnumNames ? '' : 'PAYMENT_STATUS_PENDING');

  /// Waiting for the customer to pay, or to pay again after a failure.
  static const PaymentStatus PAYMENT_STATUS_REQUIRES_PAYMENT =
      PaymentStatus._(2, _omitEnumNames ? '' : 'PAYMENT_STATUS_REQUIRES_PAYMENT');

  /// Waiting for the customer to authenticate, such as with 3-D Secure.
  static const PaymentStatus PAYMENT_STATUS_REQUIRES_ACTION =
      PaymentStatus._(3, _omitEnumNames ? '' : 'PAYMENT_STATUS_REQUIRES_ACTION');

  /// Paid, and Stripe is confirming it, as with bank debits.
  static const PaymentStatus PAYMENT_STATUS_PROCESSING =
      PaymentStatus._(4, _omitEnumNames ? '' : 'PAYMENT_STATUS_PROCESSING');

  /// Paid. Only a succeeded payment is refunded.
  static const PaymentStatus PAYMENT_STATUS_SUCCEEDED =
      PaymentStatus._(5, _omitEnumNames ? '' : 'PAYMENT_STATUS_SUCCEEDED');

  /// Canceled, or its checkout page expired, before it was paid.
  static const PaymentStatus PAYMENT_STATUS_CANCELED =
      PaymentStatus._(6, _omitEnumNames ? '' : 'PAYMENT_STATUS_CANCELED');

  static const $core.List<PaymentStatus> values = <PaymentStatus>[
    PAYMENT_STATUS_UNSPECIFIED,
    PAYMENT_STATUS_PENDING,
    PAYMENT_STATUS_REQUIRES_PAYMENT,
    PAYMENT_STATUS_REQUIRES_ACTION,
    PAYMENT_STATUS_PROCESSING,
    PAYMENT_STATUS_SUCCEEDED,
    PAYMENT_STATUS_CANCELED,
  ];

  static final $core.List<PaymentStatus?> _byValue = $pb.ProtobufEnum.$_initByValueList(values, 6);
  static PaymentStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PaymentStatus._(super.value, super.name);
}

/// RefundStatus is where a refund stands.
class RefundStatus extends $pb.ProtobufEnum {
  static const RefundStatus REFUND_STATUS_UNSPECIFIED =
      RefundStatus._(0, _omitEnumNames ? '' : 'REFUND_STATUS_UNSPECIFIED');

  /// Asked of Stripe, not yet confirmed.
  static const RefundStatus REFUND_STATUS_PENDING =
      RefundStatus._(1, _omitEnumNames ? '' : 'REFUND_STATUS_PENDING');
  static const RefundStatus REFUND_STATUS_SUCCEEDED =
      RefundStatus._(2, _omitEnumNames ? '' : 'REFUND_STATUS_SUCCEEDED');
  static const RefundStatus REFUND_STATUS_FAILED =
      RefundStatus._(3, _omitEnumNames ? '' : 'REFUND_STATUS_FAILED');
  static const RefundStatus REFUND_STATUS_CANCELED =
      RefundStatus._(4, _omitEnumNames ? '' : 'REFUND_STATUS_CANCELED');

  static const $core.List<RefundStatus> values = <RefundStatus>[
    REFUND_STATUS_UNSPECIFIED,
    REFUND_STATUS_PENDING,
    REFUND_STATUS_SUCCEEDED,
    REFUND_STATUS_FAILED,
    REFUND_STATUS_CANCELED,
  ];

  static final $core.List<RefundStatus?> _byValue = $pb.ProtobufEnum.$_initByValueList(values, 4);
  static RefundStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const RefundStatus._(super.value, super.name);
}

/// SpendStatus is where a spend stands.
class SpendStatus extends $pb.ProtobufEnum {
  static const SpendStatus SPEND_STATUS_UNSPECIFIED =
      SpendStatus._(0, _omitEnumNames ? '' : 'SPEND_STATUS_UNSPECIFIED');

  /// Taken at once.
  static const SpendStatus SPEND_STATUS_POSTED =
      SpendStatus._(1, _omitEnumNames ? '' : 'SPEND_STATUS_POSTED');

  /// Reserved, waiting for CaptureSpend or ReleaseSpend.
  static const SpendStatus SPEND_STATUS_HELD =
      SpendStatus._(2, _omitEnumNames ? '' : 'SPEND_STATUS_HELD');
  static const SpendStatus SPEND_STATUS_CAPTURED =
      SpendStatus._(3, _omitEnumNames ? '' : 'SPEND_STATUS_CAPTURED');
  static const SpendStatus SPEND_STATUS_RELEASED =
      SpendStatus._(4, _omitEnumNames ? '' : 'SPEND_STATUS_RELEASED');

  /// Released when its hold timed out.
  static const SpendStatus SPEND_STATUS_EXPIRED =
      SpendStatus._(5, _omitEnumNames ? '' : 'SPEND_STATUS_EXPIRED');

  static const $core.List<SpendStatus> values = <SpendStatus>[
    SPEND_STATUS_UNSPECIFIED,
    SPEND_STATUS_POSTED,
    SPEND_STATUS_HELD,
    SPEND_STATUS_CAPTURED,
    SPEND_STATUS_RELEASED,
    SPEND_STATUS_EXPIRED,
  ];

  static final $core.List<SpendStatus?> _byValue = $pb.ProtobufEnum.$_initByValueList(values, 5);
  static SpendStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const SpendStatus._(super.value, super.name);
}

/// Interval is how often a plan bills.
class Interval extends $pb.ProtobufEnum {
  static const Interval INTERVAL_UNSPECIFIED =
      Interval._(0, _omitEnumNames ? '' : 'INTERVAL_UNSPECIFIED');
  static const Interval INTERVAL_DAY = Interval._(1, _omitEnumNames ? '' : 'INTERVAL_DAY');
  static const Interval INTERVAL_WEEK = Interval._(2, _omitEnumNames ? '' : 'INTERVAL_WEEK');
  static const Interval INTERVAL_MONTH = Interval._(3, _omitEnumNames ? '' : 'INTERVAL_MONTH');
  static const Interval INTERVAL_YEAR = Interval._(4, _omitEnumNames ? '' : 'INTERVAL_YEAR');

  static const $core.List<Interval> values = <Interval>[
    INTERVAL_UNSPECIFIED,
    INTERVAL_DAY,
    INTERVAL_WEEK,
    INTERVAL_MONTH,
    INTERVAL_YEAR,
  ];

  static final $core.List<Interval?> _byValue = $pb.ProtobufEnum.$_initByValueList(values, 4);
  static Interval? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const Interval._(super.value, super.name);
}

/// SubscriptionStatus is where a subscription stands, as Stripe says.
class SubscriptionStatus extends $pb.ProtobufEnum {
  static const SubscriptionStatus SUBSCRIPTION_STATUS_UNSPECIFIED =
      SubscriptionStatus._(0, _omitEnumNames ? '' : 'SUBSCRIPTION_STATUS_UNSPECIFIED');

  /// Recorded, but Stripe has not been reached yet; till keeps trying.
  static const SubscriptionStatus SUBSCRIPTION_STATUS_PENDING =
      SubscriptionStatus._(1, _omitEnumNames ? '' : 'SUBSCRIPTION_STATUS_PENDING');

  /// Waiting for the first invoice to be paid.
  static const SubscriptionStatus SUBSCRIPTION_STATUS_INCOMPLETE =
      SubscriptionStatus._(2, _omitEnumNames ? '' : 'SUBSCRIPTION_STATUS_INCOMPLETE');

  /// In its free trial.
  static const SubscriptionStatus SUBSCRIPTION_STATUS_TRIALING =
      SubscriptionStatus._(3, _omitEnumNames ? '' : 'SUBSCRIPTION_STATUS_TRIALING');

  /// Paid up.
  static const SubscriptionStatus SUBSCRIPTION_STATUS_ACTIVE =
      SubscriptionStatus._(4, _omitEnumNames ? '' : 'SUBSCRIPTION_STATUS_ACTIVE');

  /// An invoice failed and Stripe is retrying it.
  static const SubscriptionStatus SUBSCRIPTION_STATUS_PAST_DUE =
      SubscriptionStatus._(5, _omitEnumNames ? '' : 'SUBSCRIPTION_STATUS_PAST_DUE');

  /// Stripe gave up retrying; the subscription stays but is not paid.
  static const SubscriptionStatus SUBSCRIPTION_STATUS_UNPAID =
      SubscriptionStatus._(6, _omitEnumNames ? '' : 'SUBSCRIPTION_STATUS_UNPAID');

  /// Ended. A canceled subscription never comes back.
  static const SubscriptionStatus SUBSCRIPTION_STATUS_CANCELED =
      SubscriptionStatus._(7, _omitEnumNames ? '' : 'SUBSCRIPTION_STATUS_CANCELED');

  /// The first invoice was not paid in time.
  static const SubscriptionStatus SUBSCRIPTION_STATUS_INCOMPLETE_EXPIRED =
      SubscriptionStatus._(8, _omitEnumNames ? '' : 'SUBSCRIPTION_STATUS_INCOMPLETE_EXPIRED');

  static const $core.List<SubscriptionStatus> values = <SubscriptionStatus>[
    SUBSCRIPTION_STATUS_UNSPECIFIED,
    SUBSCRIPTION_STATUS_PENDING,
    SUBSCRIPTION_STATUS_INCOMPLETE,
    SUBSCRIPTION_STATUS_TRIALING,
    SUBSCRIPTION_STATUS_ACTIVE,
    SUBSCRIPTION_STATUS_PAST_DUE,
    SUBSCRIPTION_STATUS_UNPAID,
    SUBSCRIPTION_STATUS_CANCELED,
    SUBSCRIPTION_STATUS_INCOMPLETE_EXPIRED,
  ];

  static final $core.List<SubscriptionStatus?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 8);
  static SubscriptionStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const SubscriptionStatus._(super.value, super.name);
}

/// InvoiceStatus is where an invoice stands.
class InvoiceStatus extends $pb.ProtobufEnum {
  static const InvoiceStatus INVOICE_STATUS_UNSPECIFIED =
      InvoiceStatus._(0, _omitEnumNames ? '' : 'INVOICE_STATUS_UNSPECIFIED');

  /// Waiting to be paid, or for Stripe's next attempt.
  static const InvoiceStatus INVOICE_STATUS_OPEN =
      InvoiceStatus._(1, _omitEnumNames ? '' : 'INVOICE_STATUS_OPEN');
  static const InvoiceStatus INVOICE_STATUS_PAID =
      InvoiceStatus._(2, _omitEnumNames ? '' : 'INVOICE_STATUS_PAID');
  static const InvoiceStatus INVOICE_STATUS_VOID =
      InvoiceStatus._(3, _omitEnumNames ? '' : 'INVOICE_STATUS_VOID');

  /// Stripe gave up collecting it.
  static const InvoiceStatus INVOICE_STATUS_UNCOLLECTIBLE =
      InvoiceStatus._(4, _omitEnumNames ? '' : 'INVOICE_STATUS_UNCOLLECTIBLE');

  static const $core.List<InvoiceStatus> values = <InvoiceStatus>[
    INVOICE_STATUS_UNSPECIFIED,
    INVOICE_STATUS_OPEN,
    INVOICE_STATUS_PAID,
    INVOICE_STATUS_VOID,
    INVOICE_STATUS_UNCOLLECTIBLE,
  ];

  static final $core.List<InvoiceStatus?> _byValue = $pb.ProtobufEnum.$_initByValueList(values, 4);
  static InvoiceStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const InvoiceStatus._(super.value, super.name);
}

const $core.bool _omitEnumNames = $core.bool.fromEnvironment('protobuf.omit_enum_names');
