// This is a generated file - do not edit.
//
// Generated from till/payment/v1/payment.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;
import 'package:protobuf/well_known_types/google/protobuf/duration.pb.dart' as $1;
import 'package:protobuf/well_known_types/google/protobuf/timestamp.pb.dart' as $0;

import 'payment.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'payment.pbenum.dart';

class Payment extends $pb.GeneratedMessage {
  factory Payment({
    $core.String? id,
    $core.String? customerId,
    Purpose? purpose,
    Flow? flow,
    $fixnum.Int64? amount,
    $core.String? currency,
    PaymentStatus? status,
    $core.String? description,
    $core.String? reference,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? metadata,
    $core.String? clientSecret,
    $core.String? checkoutUrl,
    $core.String? stripePaymentIntentId,
    $core.String? stripeCheckoutSessionId,
    $fixnum.Int64? amountRefunded,
    $fixnum.Int64? fee,
    $core.String? failureCode,
    $core.String? failureMessage,
    $core.bool? disputed,
    $0.Timestamp? createTime,
    $0.Timestamp? updateTime,
    $0.Timestamp? succeedTime,
  }) {
    final result = Payment._();
    if (id != null) result.id = id;
    if (customerId != null) result.customerId = customerId;
    if (purpose != null) result.purpose = purpose;
    if (flow != null) result.flow = flow;
    if (amount != null) result.amount = amount;
    if (currency != null) result.currency = currency;
    if (status != null) result.status = status;
    if (description != null) result.description = description;
    if (reference != null) result.reference = reference;
    if (metadata != null) result.metadata.addEntries(metadata);
    if (clientSecret != null) result.clientSecret = clientSecret;
    if (checkoutUrl != null) result.checkoutUrl = checkoutUrl;
    if (stripePaymentIntentId != null) result.stripePaymentIntentId = stripePaymentIntentId;
    if (stripeCheckoutSessionId != null) result.stripeCheckoutSessionId = stripeCheckoutSessionId;
    if (amountRefunded != null) result.amountRefunded = amountRefunded;
    if (fee != null) result.fee = fee;
    if (failureCode != null) result.failureCode = failureCode;
    if (failureMessage != null) result.failureMessage = failureMessage;
    if (disputed != null) result.disputed = disputed;
    if (createTime != null) result.createTime = createTime;
    if (updateTime != null) result.updateTime = updateTime;
    if (succeedTime != null) result.succeedTime = succeedTime;
    return result;
  }

  Payment._();

  factory Payment.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Payment()..mergeFromBuffer(data, registry);
  factory Payment.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Payment()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Payment',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: Payment.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'customerId')
    ..aE<Purpose>(3, _omitFieldNames ? '' : 'purpose', enumValues: Purpose.values)
    ..aE<Flow>(4, _omitFieldNames ? '' : 'flow', enumValues: Flow.values)
    ..aInt64(5, _omitFieldNames ? '' : 'amount')
    ..aOS(6, _omitFieldNames ? '' : 'currency')
    ..aE<PaymentStatus>(7, _omitFieldNames ? '' : 'status', enumValues: PaymentStatus.values)
    ..aOS(8, _omitFieldNames ? '' : 'description')
    ..aOS(9, _omitFieldNames ? '' : 'reference')
    ..m<$core.String, $core.String>(10, _omitFieldNames ? '' : 'metadata',
        entryClassName: 'Payment.MetadataEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('till.payment.v1'))
    ..aOS(11, _omitFieldNames ? '' : 'clientSecret')
    ..aOS(12, _omitFieldNames ? '' : 'checkoutUrl')
    ..aOS(13, _omitFieldNames ? '' : 'stripePaymentIntentId')
    ..aOS(14, _omitFieldNames ? '' : 'stripeCheckoutSessionId')
    ..aInt64(15, _omitFieldNames ? '' : 'amountRefunded')
    ..aInt64(16, _omitFieldNames ? '' : 'fee')
    ..aOS(17, _omitFieldNames ? '' : 'failureCode')
    ..aOS(18, _omitFieldNames ? '' : 'failureMessage')
    ..aOB(19, _omitFieldNames ? '' : 'disputed')
    ..aOM<$0.Timestamp>(20, _omitFieldNames ? '' : 'createTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOM<$0.Timestamp>(21, _omitFieldNames ? '' : 'updateTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOM<$0.Timestamp>(22, _omitFieldNames ? '' : 'succeedTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Payment clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Payment copyWith(void Function(Payment) updates) =>
      super.copyWith((message) => updates(message as Payment)) as Payment;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Payment() / Payment.new instead')
  static Payment create() => Payment._();
  static $pb.GeneratedMessage $_createMessage() => Payment._();
  @$core.override
  Payment createEmptyInstance() => Payment._();
  @$core.pragma('dart2js:noInline')
  static Payment getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Payment>(Payment.$_createMessage);
  static Payment? _defaultInstance;

  /// id is till's ID of the payment, pay_ followed by 26 characters.
  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get customerId => $_getSZ(1);
  @$pb.TagNumber(2)
  set customerId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCustomerId() => $_has(1);
  @$pb.TagNumber(2)
  void clearCustomerId() => $_clearField(2);

  @$pb.TagNumber(3)
  Purpose get purpose => $_getN(2);
  @$pb.TagNumber(3)
  set purpose(Purpose value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasPurpose() => $_has(2);
  @$pb.TagNumber(3)
  void clearPurpose() => $_clearField(3);

  @$pb.TagNumber(4)
  Flow get flow => $_getN(3);
  @$pb.TagNumber(4)
  set flow(Flow value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasFlow() => $_has(3);
  @$pb.TagNumber(4)
  void clearFlow() => $_clearField(4);

  /// amount is in the currency's smallest unit, such as cents.
  @$pb.TagNumber(5)
  $fixnum.Int64 get amount => $_getI64(4);
  @$pb.TagNumber(5)
  set amount($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAmount() => $_has(4);
  @$pb.TagNumber(5)
  void clearAmount() => $_clearField(5);

  /// currency is the ISO 4217 code, upper case, such as USD.
  @$pb.TagNumber(6)
  $core.String get currency => $_getSZ(5);
  @$pb.TagNumber(6)
  set currency($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCurrency() => $_has(5);
  @$pb.TagNumber(6)
  void clearCurrency() => $_clearField(6);

  @$pb.TagNumber(7)
  PaymentStatus get status => $_getN(6);
  @$pb.TagNumber(7)
  set status(PaymentStatus value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasStatus() => $_has(6);
  @$pb.TagNumber(7)
  void clearStatus() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get description => $_getSZ(7);
  @$pb.TagNumber(8)
  set description($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasDescription() => $_has(7);
  @$pb.TagNumber(8)
  void clearDescription() => $_clearField(8);

  /// reference is the app's own reference, such as an order number.
  @$pb.TagNumber(9)
  $core.String get reference => $_getSZ(8);
  @$pb.TagNumber(9)
  set reference($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasReference() => $_has(8);
  @$pb.TagNumber(9)
  void clearReference() => $_clearField(9);

  @$pb.TagNumber(10)
  $pb.PbMap<$core.String, $core.String> get metadata => $_getMap(9);

  /// client_secret confirms a PaymentIntent from the client. It is given to
  /// the customer who pays, and to nobody else.
  @$pb.TagNumber(11)
  $core.String get clientSecret => $_getSZ(10);
  @$pb.TagNumber(11)
  set clientSecret($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasClientSecret() => $_has(10);
  @$pb.TagNumber(11)
  void clearClientSecret() => $_clearField(11);

  /// checkout_url is the Stripe Checkout page of the checkout flow.
  @$pb.TagNumber(12)
  $core.String get checkoutUrl => $_getSZ(11);
  @$pb.TagNumber(12)
  set checkoutUrl($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasCheckoutUrl() => $_has(11);
  @$pb.TagNumber(12)
  void clearCheckoutUrl() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get stripePaymentIntentId => $_getSZ(12);
  @$pb.TagNumber(13)
  set stripePaymentIntentId($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasStripePaymentIntentId() => $_has(12);
  @$pb.TagNumber(13)
  void clearStripePaymentIntentId() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.String get stripeCheckoutSessionId => $_getSZ(13);
  @$pb.TagNumber(14)
  set stripeCheckoutSessionId($core.String value) => $_setString(13, value);
  @$pb.TagNumber(14)
  $core.bool hasStripeCheckoutSessionId() => $_has(13);
  @$pb.TagNumber(14)
  void clearStripeCheckoutSessionId() => $_clearField(14);

  /// amount_refunded is what refunds that succeeded returned.
  @$pb.TagNumber(15)
  $fixnum.Int64 get amountRefunded => $_getI64(14);
  @$pb.TagNumber(15)
  set amountRefunded($fixnum.Int64 value) => $_setInt64(14, value);
  @$pb.TagNumber(15)
  $core.bool hasAmountRefunded() => $_has(14);
  @$pb.TagNumber(15)
  void clearAmountRefunded() => $_clearField(15);

  /// fee is Stripe's fee, once its balance transaction is known.
  @$pb.TagNumber(16)
  $fixnum.Int64 get fee => $_getI64(15);
  @$pb.TagNumber(16)
  set fee($fixnum.Int64 value) => $_setInt64(15, value);
  @$pb.TagNumber(16)
  $core.bool hasFee() => $_has(15);
  @$pb.TagNumber(16)
  void clearFee() => $_clearField(16);

  /// failure_code and failure_message tell why the last attempt to pay
  /// failed, as Stripe said, until another attempt succeeds.
  @$pb.TagNumber(17)
  $core.String get failureCode => $_getSZ(16);
  @$pb.TagNumber(17)
  set failureCode($core.String value) => $_setString(16, value);
  @$pb.TagNumber(17)
  $core.bool hasFailureCode() => $_has(16);
  @$pb.TagNumber(17)
  void clearFailureCode() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.String get failureMessage => $_getSZ(17);
  @$pb.TagNumber(18)
  set failureMessage($core.String value) => $_setString(17, value);
  @$pb.TagNumber(18)
  $core.bool hasFailureMessage() => $_has(17);
  @$pb.TagNumber(18)
  void clearFailureMessage() => $_clearField(18);

  /// disputed is true once the customer disputed the payment.
  @$pb.TagNumber(19)
  $core.bool get disputed => $_getBF(18);
  @$pb.TagNumber(19)
  set disputed($core.bool value) => $_setBool(18, value);
  @$pb.TagNumber(19)
  $core.bool hasDisputed() => $_has(18);
  @$pb.TagNumber(19)
  void clearDisputed() => $_clearField(19);

  @$pb.TagNumber(20)
  $0.Timestamp get createTime => $_getN(19);
  @$pb.TagNumber(20)
  set createTime($0.Timestamp value) => $_setField(20, value);
  @$pb.TagNumber(20)
  $core.bool hasCreateTime() => $_has(19);
  @$pb.TagNumber(20)
  void clearCreateTime() => $_clearField(20);
  @$pb.TagNumber(20)
  $0.Timestamp ensureCreateTime() => $_ensure(19);

  @$pb.TagNumber(21)
  $0.Timestamp get updateTime => $_getN(20);
  @$pb.TagNumber(21)
  set updateTime($0.Timestamp value) => $_setField(21, value);
  @$pb.TagNumber(21)
  $core.bool hasUpdateTime() => $_has(20);
  @$pb.TagNumber(21)
  void clearUpdateTime() => $_clearField(21);
  @$pb.TagNumber(21)
  $0.Timestamp ensureUpdateTime() => $_ensure(20);

  @$pb.TagNumber(22)
  $0.Timestamp get succeedTime => $_getN(21);
  @$pb.TagNumber(22)
  set succeedTime($0.Timestamp value) => $_setField(22, value);
  @$pb.TagNumber(22)
  $core.bool hasSucceedTime() => $_has(21);
  @$pb.TagNumber(22)
  void clearSucceedTime() => $_clearField(22);
  @$pb.TagNumber(22)
  $0.Timestamp ensureSucceedTime() => $_ensure(21);
}

class CreatePaymentRequest extends $pb.GeneratedMessage {
  factory CreatePaymentRequest({
    $core.String? customerId,
    Purpose? purpose,
    Flow? flow,
    $fixnum.Int64? amount,
    $core.String? currency,
    $core.String? description,
    $core.String? reference,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? metadata,
    $core.String? idempotencyKey,
    $core.String? successUrl,
    $core.String? cancelUrl,
    $core.String? receiptEmail,
  }) {
    final result = CreatePaymentRequest._();
    if (customerId != null) result.customerId = customerId;
    if (purpose != null) result.purpose = purpose;
    if (flow != null) result.flow = flow;
    if (amount != null) result.amount = amount;
    if (currency != null) result.currency = currency;
    if (description != null) result.description = description;
    if (reference != null) result.reference = reference;
    if (metadata != null) result.metadata.addEntries(metadata);
    if (idempotencyKey != null) result.idempotencyKey = idempotencyKey;
    if (successUrl != null) result.successUrl = successUrl;
    if (cancelUrl != null) result.cancelUrl = cancelUrl;
    if (receiptEmail != null) result.receiptEmail = receiptEmail;
    return result;
  }

  CreatePaymentRequest._();

  factory CreatePaymentRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreatePaymentRequest()..mergeFromBuffer(data, registry);
  factory CreatePaymentRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreatePaymentRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'CreatePaymentRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: CreatePaymentRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'customerId')
    ..aE<Purpose>(2, _omitFieldNames ? '' : 'purpose', enumValues: Purpose.values)
    ..aE<Flow>(3, _omitFieldNames ? '' : 'flow', enumValues: Flow.values)
    ..aInt64(4, _omitFieldNames ? '' : 'amount')
    ..aOS(5, _omitFieldNames ? '' : 'currency')
    ..aOS(6, _omitFieldNames ? '' : 'description')
    ..aOS(7, _omitFieldNames ? '' : 'reference')
    ..m<$core.String, $core.String>(8, _omitFieldNames ? '' : 'metadata',
        entryClassName: 'CreatePaymentRequest.MetadataEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('till.payment.v1'))
    ..aOS(9, _omitFieldNames ? '' : 'idempotencyKey')
    ..aOS(10, _omitFieldNames ? '' : 'successUrl')
    ..aOS(11, _omitFieldNames ? '' : 'cancelUrl')
    ..aOS(12, _omitFieldNames ? '' : 'receiptEmail')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreatePaymentRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreatePaymentRequest copyWith(void Function(CreatePaymentRequest) updates) =>
      super.copyWith((message) => updates(message as CreatePaymentRequest)) as CreatePaymentRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CreatePaymentRequest() / CreatePaymentRequest.new instead')
  static CreatePaymentRequest create() => CreatePaymentRequest._();
  static $pb.GeneratedMessage $_createMessage() => CreatePaymentRequest._();
  @$core.override
  CreatePaymentRequest createEmptyInstance() => CreatePaymentRequest._();
  @$core.pragma('dart2js:noInline')
  static CreatePaymentRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreatePaymentRequest>(CreatePaymentRequest.$_createMessage);
  static CreatePaymentRequest? _defaultInstance;

  /// customer_id is the customer who pays, the user's ID in the app. A user
  /// pays for themselves and leaves it empty.
  @$pb.TagNumber(1)
  $core.String get customerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set customerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCustomerId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCustomerId() => $_clearField(1);

  @$pb.TagNumber(2)
  Purpose get purpose => $_getN(1);
  @$pb.TagNumber(2)
  set purpose(Purpose value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasPurpose() => $_has(1);
  @$pb.TagNumber(2)
  void clearPurpose() => $_clearField(2);

  @$pb.TagNumber(3)
  Flow get flow => $_getN(2);
  @$pb.TagNumber(3)
  set flow(Flow value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasFlow() => $_has(2);
  @$pb.TagNumber(3)
  void clearFlow() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get amount => $_getI64(3);
  @$pb.TagNumber(4)
  set amount($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAmount() => $_has(3);
  @$pb.TagNumber(4)
  void clearAmount() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get currency => $_getSZ(4);
  @$pb.TagNumber(5)
  set currency($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCurrency() => $_has(4);
  @$pb.TagNumber(5)
  void clearCurrency() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get description => $_getSZ(5);
  @$pb.TagNumber(6)
  set description($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasDescription() => $_has(5);
  @$pb.TagNumber(6)
  void clearDescription() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get reference => $_getSZ(6);
  @$pb.TagNumber(7)
  set reference($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasReference() => $_has(6);
  @$pb.TagNumber(7)
  void clearReference() => $_clearField(7);

  @$pb.TagNumber(8)
  $pb.PbMap<$core.String, $core.String> get metadata => $_getMap(7);

  /// idempotency_key names the request, such as the order's ID, so that a
  /// retry returns the first payment. It is required.
  @$pb.TagNumber(9)
  $core.String get idempotencyKey => $_getSZ(8);
  @$pb.TagNumber(9)
  set idempotencyKey($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasIdempotencyKey() => $_has(8);
  @$pb.TagNumber(9)
  void clearIdempotencyKey() => $_clearField(9);

  /// success_url and cancel_url are where Stripe Checkout sends the
  /// customer back, for the checkout flow.
  @$pb.TagNumber(10)
  $core.String get successUrl => $_getSZ(9);
  @$pb.TagNumber(10)
  set successUrl($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasSuccessUrl() => $_has(9);
  @$pb.TagNumber(10)
  void clearSuccessUrl() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get cancelUrl => $_getSZ(10);
  @$pb.TagNumber(11)
  set cancelUrl($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasCancelUrl() => $_has(10);
  @$pb.TagNumber(11)
  void clearCancelUrl() => $_clearField(11);

  /// receipt_email, when set, gets Stripe's receipt.
  @$pb.TagNumber(12)
  $core.String get receiptEmail => $_getSZ(11);
  @$pb.TagNumber(12)
  set receiptEmail($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasReceiptEmail() => $_has(11);
  @$pb.TagNumber(12)
  void clearReceiptEmail() => $_clearField(12);
}

class GetPaymentRequest extends $pb.GeneratedMessage {
  factory GetPaymentRequest({
    $core.String? id,
  }) {
    final result = GetPaymentRequest._();
    if (id != null) result.id = id;
    return result;
  }

  GetPaymentRequest._();

  factory GetPaymentRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetPaymentRequest()..mergeFromBuffer(data, registry);
  factory GetPaymentRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetPaymentRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'GetPaymentRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: GetPaymentRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPaymentRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPaymentRequest copyWith(void Function(GetPaymentRequest) updates) =>
      super.copyWith((message) => updates(message as GetPaymentRequest)) as GetPaymentRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetPaymentRequest() / GetPaymentRequest.new instead')
  static GetPaymentRequest create() => GetPaymentRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetPaymentRequest._();
  @$core.override
  GetPaymentRequest createEmptyInstance() => GetPaymentRequest._();
  @$core.pragma('dart2js:noInline')
  static GetPaymentRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetPaymentRequest>(GetPaymentRequest.$_createMessage);
  static GetPaymentRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);
}

class ListPaymentsRequest extends $pb.GeneratedMessage {
  factory ListPaymentsRequest({
    $core.String? customerId,
    PaymentStatus? status,
    $core.int? pageSize,
    $core.String? pageToken,
  }) {
    final result = ListPaymentsRequest._();
    if (customerId != null) result.customerId = customerId;
    if (status != null) result.status = status;
    if (pageSize != null) result.pageSize = pageSize;
    if (pageToken != null) result.pageToken = pageToken;
    return result;
  }

  ListPaymentsRequest._();

  factory ListPaymentsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPaymentsRequest()..mergeFromBuffer(data, registry);
  factory ListPaymentsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPaymentsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListPaymentsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: ListPaymentsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'customerId')
    ..aE<PaymentStatus>(2, _omitFieldNames ? '' : 'status', enumValues: PaymentStatus.values)
    ..aI(3, _omitFieldNames ? '' : 'pageSize')
    ..aOS(4, _omitFieldNames ? '' : 'pageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPaymentsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPaymentsRequest copyWith(void Function(ListPaymentsRequest) updates) =>
      super.copyWith((message) => updates(message as ListPaymentsRequest)) as ListPaymentsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListPaymentsRequest() / ListPaymentsRequest.new instead')
  static ListPaymentsRequest create() => ListPaymentsRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListPaymentsRequest._();
  @$core.override
  ListPaymentsRequest createEmptyInstance() => ListPaymentsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListPaymentsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListPaymentsRequest>(ListPaymentsRequest.$_createMessage);
  static ListPaymentsRequest? _defaultInstance;

  /// customer_id filters the payments of one customer. A user sees their
  /// own alone.
  @$pb.TagNumber(1)
  $core.String get customerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set customerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCustomerId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCustomerId() => $_clearField(1);

  /// status filters by status; unspecified lists all.
  @$pb.TagNumber(2)
  PaymentStatus get status => $_getN(1);
  @$pb.TagNumber(2)
  set status(PaymentStatus value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasStatus() => $_has(1);
  @$pb.TagNumber(2)
  void clearStatus() => $_clearField(2);

  /// page_size is 1 to 100; zero means 20.
  @$pb.TagNumber(3)
  $core.int get pageSize => $_getIZ(2);
  @$pb.TagNumber(3)
  set pageSize($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPageSize() => $_has(2);
  @$pb.TagNumber(3)
  void clearPageSize() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get pageToken => $_getSZ(3);
  @$pb.TagNumber(4)
  set pageToken($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPageToken() => $_has(3);
  @$pb.TagNumber(4)
  void clearPageToken() => $_clearField(4);
}

class ListPaymentsResponse extends $pb.GeneratedMessage {
  factory ListPaymentsResponse({
    $core.Iterable<Payment>? payments,
    $core.String? nextPageToken,
  }) {
    final result = ListPaymentsResponse._();
    if (payments != null) result.payments.addAll(payments);
    if (nextPageToken != null) result.nextPageToken = nextPageToken;
    return result;
  }

  ListPaymentsResponse._();

  factory ListPaymentsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPaymentsResponse()..mergeFromBuffer(data, registry);
  factory ListPaymentsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPaymentsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListPaymentsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: ListPaymentsResponse.$_createMessage)
    ..pPM<Payment>(1, _omitFieldNames ? '' : 'payments', subBuilder: Payment.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'nextPageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPaymentsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPaymentsResponse copyWith(void Function(ListPaymentsResponse) updates) =>
      super.copyWith((message) => updates(message as ListPaymentsResponse)) as ListPaymentsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListPaymentsResponse() / ListPaymentsResponse.new instead')
  static ListPaymentsResponse create() => ListPaymentsResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListPaymentsResponse._();
  @$core.override
  ListPaymentsResponse createEmptyInstance() => ListPaymentsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListPaymentsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListPaymentsResponse>(ListPaymentsResponse.$_createMessage);
  static ListPaymentsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Payment> get payments => $_getList(0);

  @$pb.TagNumber(2)
  $core.String get nextPageToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set nextPageToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNextPageToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearNextPageToken() => $_clearField(2);
}

class CancelPaymentRequest extends $pb.GeneratedMessage {
  factory CancelPaymentRequest({
    $core.String? id,
  }) {
    final result = CancelPaymentRequest._();
    if (id != null) result.id = id;
    return result;
  }

  CancelPaymentRequest._();

  factory CancelPaymentRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CancelPaymentRequest()..mergeFromBuffer(data, registry);
  factory CancelPaymentRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CancelPaymentRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'CancelPaymentRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: CancelPaymentRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CancelPaymentRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CancelPaymentRequest copyWith(void Function(CancelPaymentRequest) updates) =>
      super.copyWith((message) => updates(message as CancelPaymentRequest)) as CancelPaymentRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CancelPaymentRequest() / CancelPaymentRequest.new instead')
  static CancelPaymentRequest create() => CancelPaymentRequest._();
  static $pb.GeneratedMessage $_createMessage() => CancelPaymentRequest._();
  @$core.override
  CancelPaymentRequest createEmptyInstance() => CancelPaymentRequest._();
  @$core.pragma('dart2js:noInline')
  static CancelPaymentRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CancelPaymentRequest>(CancelPaymentRequest.$_createMessage);
  static CancelPaymentRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);
}

class Refund extends $pb.GeneratedMessage {
  factory Refund({
    $core.String? id,
    $core.String? paymentId,
    $fixnum.Int64? amount,
    $core.String? currency,
    RefundStatus? status,
    $core.String? reason,
    $core.String? failureReason,
    $core.String? stripeRefundId,
    $0.Timestamp? createTime,
    $0.Timestamp? updateTime,
  }) {
    final result = Refund._();
    if (id != null) result.id = id;
    if (paymentId != null) result.paymentId = paymentId;
    if (amount != null) result.amount = amount;
    if (currency != null) result.currency = currency;
    if (status != null) result.status = status;
    if (reason != null) result.reason = reason;
    if (failureReason != null) result.failureReason = failureReason;
    if (stripeRefundId != null) result.stripeRefundId = stripeRefundId;
    if (createTime != null) result.createTime = createTime;
    if (updateTime != null) result.updateTime = updateTime;
    return result;
  }

  Refund._();

  factory Refund.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Refund()..mergeFromBuffer(data, registry);
  factory Refund.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Refund()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Refund',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: Refund.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'paymentId')
    ..aInt64(3, _omitFieldNames ? '' : 'amount')
    ..aOS(4, _omitFieldNames ? '' : 'currency')
    ..aE<RefundStatus>(5, _omitFieldNames ? '' : 'status', enumValues: RefundStatus.values)
    ..aOS(6, _omitFieldNames ? '' : 'reason')
    ..aOS(7, _omitFieldNames ? '' : 'failureReason')
    ..aOS(8, _omitFieldNames ? '' : 'stripeRefundId')
    ..aOM<$0.Timestamp>(9, _omitFieldNames ? '' : 'createTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOM<$0.Timestamp>(10, _omitFieldNames ? '' : 'updateTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Refund clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Refund copyWith(void Function(Refund) updates) =>
      super.copyWith((message) => updates(message as Refund)) as Refund;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Refund() / Refund.new instead')
  static Refund create() => Refund._();
  static $pb.GeneratedMessage $_createMessage() => Refund._();
  @$core.override
  Refund createEmptyInstance() => Refund._();
  @$core.pragma('dart2js:noInline')
  static Refund getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Refund>(Refund.$_createMessage);
  static Refund? _defaultInstance;

  /// id is till's ID of the refund, re_ followed by 26 characters.
  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get paymentId => $_getSZ(1);
  @$pb.TagNumber(2)
  set paymentId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPaymentId() => $_has(1);
  @$pb.TagNumber(2)
  void clearPaymentId() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get amount => $_getI64(2);
  @$pb.TagNumber(3)
  set amount($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAmount() => $_has(2);
  @$pb.TagNumber(3)
  void clearAmount() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get currency => $_getSZ(3);
  @$pb.TagNumber(4)
  set currency($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCurrency() => $_has(3);
  @$pb.TagNumber(4)
  void clearCurrency() => $_clearField(4);

  @$pb.TagNumber(5)
  RefundStatus get status => $_getN(4);
  @$pb.TagNumber(5)
  set status(RefundStatus value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasStatus() => $_has(4);
  @$pb.TagNumber(5)
  void clearStatus() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get reason => $_getSZ(5);
  @$pb.TagNumber(6)
  set reason($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasReason() => $_has(5);
  @$pb.TagNumber(6)
  void clearReason() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get failureReason => $_getSZ(6);
  @$pb.TagNumber(7)
  set failureReason($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasFailureReason() => $_has(6);
  @$pb.TagNumber(7)
  void clearFailureReason() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get stripeRefundId => $_getSZ(7);
  @$pb.TagNumber(8)
  set stripeRefundId($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasStripeRefundId() => $_has(7);
  @$pb.TagNumber(8)
  void clearStripeRefundId() => $_clearField(8);

  @$pb.TagNumber(9)
  $0.Timestamp get createTime => $_getN(8);
  @$pb.TagNumber(9)
  set createTime($0.Timestamp value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasCreateTime() => $_has(8);
  @$pb.TagNumber(9)
  void clearCreateTime() => $_clearField(9);
  @$pb.TagNumber(9)
  $0.Timestamp ensureCreateTime() => $_ensure(8);

  @$pb.TagNumber(10)
  $0.Timestamp get updateTime => $_getN(9);
  @$pb.TagNumber(10)
  set updateTime($0.Timestamp value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasUpdateTime() => $_has(9);
  @$pb.TagNumber(10)
  void clearUpdateTime() => $_clearField(10);
  @$pb.TagNumber(10)
  $0.Timestamp ensureUpdateTime() => $_ensure(9);
}

class RefundPaymentRequest extends $pb.GeneratedMessage {
  factory RefundPaymentRequest({
    $core.String? paymentId,
    $fixnum.Int64? amount,
    $core.String? reason,
    $core.String? idempotencyKey,
  }) {
    final result = RefundPaymentRequest._();
    if (paymentId != null) result.paymentId = paymentId;
    if (amount != null) result.amount = amount;
    if (reason != null) result.reason = reason;
    if (idempotencyKey != null) result.idempotencyKey = idempotencyKey;
    return result;
  }

  RefundPaymentRequest._();

  factory RefundPaymentRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RefundPaymentRequest()..mergeFromBuffer(data, registry);
  factory RefundPaymentRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RefundPaymentRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RefundPaymentRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: RefundPaymentRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'paymentId')
    ..aInt64(2, _omitFieldNames ? '' : 'amount')
    ..aOS(3, _omitFieldNames ? '' : 'reason')
    ..aOS(4, _omitFieldNames ? '' : 'idempotencyKey')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RefundPaymentRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RefundPaymentRequest copyWith(void Function(RefundPaymentRequest) updates) =>
      super.copyWith((message) => updates(message as RefundPaymentRequest)) as RefundPaymentRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RefundPaymentRequest() / RefundPaymentRequest.new instead')
  static RefundPaymentRequest create() => RefundPaymentRequest._();
  static $pb.GeneratedMessage $_createMessage() => RefundPaymentRequest._();
  @$core.override
  RefundPaymentRequest createEmptyInstance() => RefundPaymentRequest._();
  @$core.pragma('dart2js:noInline')
  static RefundPaymentRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RefundPaymentRequest>(RefundPaymentRequest.$_createMessage);
  static RefundPaymentRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get paymentId => $_getSZ(0);
  @$pb.TagNumber(1)
  set paymentId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPaymentId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPaymentId() => $_clearField(1);

  /// amount is what to return, at most what is left of the payment; zero
  /// returns all of it.
  @$pb.TagNumber(2)
  $fixnum.Int64 get amount => $_getI64(1);
  @$pb.TagNumber(2)
  set amount($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAmount() => $_has(1);
  @$pb.TagNumber(2)
  void clearAmount() => $_clearField(2);

  /// reason is duplicate, fraudulent, requested_by_customer or empty.
  @$pb.TagNumber(3)
  $core.String get reason => $_getSZ(2);
  @$pb.TagNumber(3)
  set reason($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasReason() => $_has(2);
  @$pb.TagNumber(3)
  void clearReason() => $_clearField(3);

  /// idempotency_key names the refund, so that a retry returns the first.
  /// It is required.
  @$pb.TagNumber(4)
  $core.String get idempotencyKey => $_getSZ(3);
  @$pb.TagNumber(4)
  set idempotencyKey($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasIdempotencyKey() => $_has(3);
  @$pb.TagNumber(4)
  void clearIdempotencyKey() => $_clearField(4);
}

class ListRefundsRequest extends $pb.GeneratedMessage {
  factory ListRefundsRequest({
    $core.String? paymentId,
  }) {
    final result = ListRefundsRequest._();
    if (paymentId != null) result.paymentId = paymentId;
    return result;
  }

  ListRefundsRequest._();

  factory ListRefundsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListRefundsRequest()..mergeFromBuffer(data, registry);
  factory ListRefundsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListRefundsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListRefundsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: ListRefundsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'paymentId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListRefundsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListRefundsRequest copyWith(void Function(ListRefundsRequest) updates) =>
      super.copyWith((message) => updates(message as ListRefundsRequest)) as ListRefundsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListRefundsRequest() / ListRefundsRequest.new instead')
  static ListRefundsRequest create() => ListRefundsRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListRefundsRequest._();
  @$core.override
  ListRefundsRequest createEmptyInstance() => ListRefundsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListRefundsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListRefundsRequest>(ListRefundsRequest.$_createMessage);
  static ListRefundsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get paymentId => $_getSZ(0);
  @$pb.TagNumber(1)
  set paymentId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPaymentId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPaymentId() => $_clearField(1);
}

class ListRefundsResponse extends $pb.GeneratedMessage {
  factory ListRefundsResponse({
    $core.Iterable<Refund>? refunds,
  }) {
    final result = ListRefundsResponse._();
    if (refunds != null) result.refunds.addAll(refunds);
    return result;
  }

  ListRefundsResponse._();

  factory ListRefundsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListRefundsResponse()..mergeFromBuffer(data, registry);
  factory ListRefundsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListRefundsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListRefundsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: ListRefundsResponse.$_createMessage)
    ..pPM<Refund>(1, _omitFieldNames ? '' : 'refunds', subBuilder: Refund.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListRefundsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListRefundsResponse copyWith(void Function(ListRefundsResponse) updates) =>
      super.copyWith((message) => updates(message as ListRefundsResponse)) as ListRefundsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListRefundsResponse() / ListRefundsResponse.new instead')
  static ListRefundsResponse create() => ListRefundsResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListRefundsResponse._();
  @$core.override
  ListRefundsResponse createEmptyInstance() => ListRefundsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListRefundsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListRefundsResponse>(ListRefundsResponse.$_createMessage);
  static ListRefundsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Refund> get refunds => $_getList(0);
}

class Balance extends $pb.GeneratedMessage {
  factory Balance({
    $core.String? customerId,
    $core.String? currency,
    $fixnum.Int64? balance,
    $fixnum.Int64? available,
    $fixnum.Int64? held,
  }) {
    final result = Balance._();
    if (customerId != null) result.customerId = customerId;
    if (currency != null) result.currency = currency;
    if (balance != null) result.balance = balance;
    if (available != null) result.available = available;
    if (held != null) result.held = held;
    return result;
  }

  Balance._();

  factory Balance.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Balance()..mergeFromBuffer(data, registry);
  factory Balance.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Balance()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Balance',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: Balance.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'customerId')
    ..aOS(2, _omitFieldNames ? '' : 'currency')
    ..aInt64(3, _omitFieldNames ? '' : 'balance')
    ..aInt64(4, _omitFieldNames ? '' : 'available')
    ..aInt64(5, _omitFieldNames ? '' : 'held')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Balance clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Balance copyWith(void Function(Balance) updates) =>
      super.copyWith((message) => updates(message as Balance)) as Balance;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Balance() / Balance.new instead')
  static Balance create() => Balance._();
  static $pb.GeneratedMessage $_createMessage() => Balance._();
  @$core.override
  Balance createEmptyInstance() => Balance._();
  @$core.pragma('dart2js:noInline')
  static Balance getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Balance>(Balance.$_createMessage);
  static Balance? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get customerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set customerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCustomerId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCustomerId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get currency => $_getSZ(1);
  @$pb.TagNumber(2)
  set currency($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCurrency() => $_has(1);
  @$pb.TagNumber(2)
  void clearCurrency() => $_clearField(2);

  /// balance is the credit, and available what holds leave of it.
  @$pb.TagNumber(3)
  $fixnum.Int64 get balance => $_getI64(2);
  @$pb.TagNumber(3)
  set balance($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasBalance() => $_has(2);
  @$pb.TagNumber(3)
  void clearBalance() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get available => $_getI64(3);
  @$pb.TagNumber(4)
  set available($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAvailable() => $_has(3);
  @$pb.TagNumber(4)
  void clearAvailable() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get held => $_getI64(4);
  @$pb.TagNumber(5)
  set held($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasHeld() => $_has(4);
  @$pb.TagNumber(5)
  void clearHeld() => $_clearField(5);
}

class GetBalanceRequest extends $pb.GeneratedMessage {
  factory GetBalanceRequest({
    $core.String? customerId,
    $core.String? currency,
  }) {
    final result = GetBalanceRequest._();
    if (customerId != null) result.customerId = customerId;
    if (currency != null) result.currency = currency;
    return result;
  }

  GetBalanceRequest._();

  factory GetBalanceRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetBalanceRequest()..mergeFromBuffer(data, registry);
  factory GetBalanceRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetBalanceRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'GetBalanceRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: GetBalanceRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'customerId')
    ..aOS(2, _omitFieldNames ? '' : 'currency')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBalanceRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBalanceRequest copyWith(void Function(GetBalanceRequest) updates) =>
      super.copyWith((message) => updates(message as GetBalanceRequest)) as GetBalanceRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetBalanceRequest() / GetBalanceRequest.new instead')
  static GetBalanceRequest create() => GetBalanceRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetBalanceRequest._();
  @$core.override
  GetBalanceRequest createEmptyInstance() => GetBalanceRequest._();
  @$core.pragma('dart2js:noInline')
  static GetBalanceRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetBalanceRequest>(GetBalanceRequest.$_createMessage);
  static GetBalanceRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get customerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set customerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCustomerId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCustomerId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get currency => $_getSZ(1);
  @$pb.TagNumber(2)
  set currency($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCurrency() => $_has(1);
  @$pb.TagNumber(2)
  void clearCurrency() => $_clearField(2);
}

/// Entry is one change of a customer's credit.
class Entry extends $pb.GeneratedMessage {
  factory Entry({
    $fixnum.Int64? seq,
    $core.String? kind,
    $fixnum.Int64? amount,
    $fixnum.Int64? balance,
    $core.String? reference,
    $0.Timestamp? createTime,
  }) {
    final result = Entry._();
    if (seq != null) result.seq = seq;
    if (kind != null) result.kind = kind;
    if (amount != null) result.amount = amount;
    if (balance != null) result.balance = balance;
    if (reference != null) result.reference = reference;
    if (createTime != null) result.createTime = createTime;
    return result;
  }

  Entry._();

  factory Entry.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Entry()..mergeFromBuffer(data, registry);
  factory Entry.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Entry()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Entry',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: Entry.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'seq')
    ..aOS(2, _omitFieldNames ? '' : 'kind')
    ..aInt64(3, _omitFieldNames ? '' : 'amount')
    ..aInt64(4, _omitFieldNames ? '' : 'balance')
    ..aOS(5, _omitFieldNames ? '' : 'reference')
    ..aOM<$0.Timestamp>(6, _omitFieldNames ? '' : 'createTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Entry clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Entry copyWith(void Function(Entry) updates) =>
      super.copyWith((message) => updates(message as Entry)) as Entry;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Entry() / Entry.new instead')
  static Entry create() => Entry._();
  static $pb.GeneratedMessage $_createMessage() => Entry._();
  @$core.override
  Entry createEmptyInstance() => Entry._();
  @$core.pragma('dart2js:noInline')
  static Entry getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Entry>(Entry.$_createMessage);
  static Entry? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get seq => $_getI64(0);
  @$pb.TagNumber(1)
  set seq($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSeq() => $_has(0);
  @$pb.TagNumber(1)
  void clearSeq() => $_clearField(1);

  /// kind is top_up, refund, grant or spend.
  @$pb.TagNumber(2)
  $core.String get kind => $_getSZ(1);
  @$pb.TagNumber(2)
  set kind($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearKind() => $_clearField(2);

  /// amount is the change, negative when credit was taken.
  @$pb.TagNumber(3)
  $fixnum.Int64 get amount => $_getI64(2);
  @$pb.TagNumber(3)
  set amount($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAmount() => $_has(2);
  @$pb.TagNumber(3)
  void clearAmount() => $_clearField(3);

  /// balance is the credit after it.
  @$pb.TagNumber(4)
  $fixnum.Int64 get balance => $_getI64(3);
  @$pb.TagNumber(4)
  set balance($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasBalance() => $_has(3);
  @$pb.TagNumber(4)
  void clearBalance() => $_clearField(4);

  /// reference is the payment, refund, grant or spend that made it.
  @$pb.TagNumber(5)
  $core.String get reference => $_getSZ(4);
  @$pb.TagNumber(5)
  set reference($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasReference() => $_has(4);
  @$pb.TagNumber(5)
  void clearReference() => $_clearField(5);

  @$pb.TagNumber(6)
  $0.Timestamp get createTime => $_getN(5);
  @$pb.TagNumber(6)
  set createTime($0.Timestamp value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasCreateTime() => $_has(5);
  @$pb.TagNumber(6)
  void clearCreateTime() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.Timestamp ensureCreateTime() => $_ensure(5);
}

class ListEntriesRequest extends $pb.GeneratedMessage {
  factory ListEntriesRequest({
    $core.String? customerId,
    $core.String? currency,
    $core.int? pageSize,
    $core.String? pageToken,
  }) {
    final result = ListEntriesRequest._();
    if (customerId != null) result.customerId = customerId;
    if (currency != null) result.currency = currency;
    if (pageSize != null) result.pageSize = pageSize;
    if (pageToken != null) result.pageToken = pageToken;
    return result;
  }

  ListEntriesRequest._();

  factory ListEntriesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListEntriesRequest()..mergeFromBuffer(data, registry);
  factory ListEntriesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListEntriesRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListEntriesRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: ListEntriesRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'customerId')
    ..aOS(2, _omitFieldNames ? '' : 'currency')
    ..aI(3, _omitFieldNames ? '' : 'pageSize')
    ..aOS(4, _omitFieldNames ? '' : 'pageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListEntriesRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListEntriesRequest copyWith(void Function(ListEntriesRequest) updates) =>
      super.copyWith((message) => updates(message as ListEntriesRequest)) as ListEntriesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListEntriesRequest() / ListEntriesRequest.new instead')
  static ListEntriesRequest create() => ListEntriesRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListEntriesRequest._();
  @$core.override
  ListEntriesRequest createEmptyInstance() => ListEntriesRequest._();
  @$core.pragma('dart2js:noInline')
  static ListEntriesRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListEntriesRequest>(ListEntriesRequest.$_createMessage);
  static ListEntriesRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get customerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set customerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCustomerId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCustomerId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get currency => $_getSZ(1);
  @$pb.TagNumber(2)
  set currency($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCurrency() => $_has(1);
  @$pb.TagNumber(2)
  void clearCurrency() => $_clearField(2);

  /// page_size is 1 to 100; zero means 20.
  @$pb.TagNumber(3)
  $core.int get pageSize => $_getIZ(2);
  @$pb.TagNumber(3)
  set pageSize($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPageSize() => $_has(2);
  @$pb.TagNumber(3)
  void clearPageSize() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get pageToken => $_getSZ(3);
  @$pb.TagNumber(4)
  set pageToken($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPageToken() => $_has(3);
  @$pb.TagNumber(4)
  void clearPageToken() => $_clearField(4);
}

class ListEntriesResponse extends $pb.GeneratedMessage {
  factory ListEntriesResponse({
    $core.Iterable<Entry>? entries,
    $core.String? nextPageToken,
  }) {
    final result = ListEntriesResponse._();
    if (entries != null) result.entries.addAll(entries);
    if (nextPageToken != null) result.nextPageToken = nextPageToken;
    return result;
  }

  ListEntriesResponse._();

  factory ListEntriesResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListEntriesResponse()..mergeFromBuffer(data, registry);
  factory ListEntriesResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListEntriesResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListEntriesResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: ListEntriesResponse.$_createMessage)
    ..pPM<Entry>(1, _omitFieldNames ? '' : 'entries', subBuilder: Entry.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'nextPageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListEntriesResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListEntriesResponse copyWith(void Function(ListEntriesResponse) updates) =>
      super.copyWith((message) => updates(message as ListEntriesResponse)) as ListEntriesResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListEntriesResponse() / ListEntriesResponse.new instead')
  static ListEntriesResponse create() => ListEntriesResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListEntriesResponse._();
  @$core.override
  ListEntriesResponse createEmptyInstance() => ListEntriesResponse._();
  @$core.pragma('dart2js:noInline')
  static ListEntriesResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListEntriesResponse>(ListEntriesResponse.$_createMessage);
  static ListEntriesResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Entry> get entries => $_getList(0);

  @$pb.TagNumber(2)
  $core.String get nextPageToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set nextPageToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNextPageToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearNextPageToken() => $_clearField(2);
}

class GrantCreditRequest extends $pb.GeneratedMessage {
  factory GrantCreditRequest({
    $core.String? customerId,
    $core.String? currency,
    $fixnum.Int64? amount,
    $core.String? idempotencyKey,
    $core.String? reason,
  }) {
    final result = GrantCreditRequest._();
    if (customerId != null) result.customerId = customerId;
    if (currency != null) result.currency = currency;
    if (amount != null) result.amount = amount;
    if (idempotencyKey != null) result.idempotencyKey = idempotencyKey;
    if (reason != null) result.reason = reason;
    return result;
  }

  GrantCreditRequest._();

  factory GrantCreditRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GrantCreditRequest()..mergeFromBuffer(data, registry);
  factory GrantCreditRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GrantCreditRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'GrantCreditRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: GrantCreditRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'customerId')
    ..aOS(2, _omitFieldNames ? '' : 'currency')
    ..aInt64(3, _omitFieldNames ? '' : 'amount')
    ..aOS(4, _omitFieldNames ? '' : 'idempotencyKey')
    ..aOS(5, _omitFieldNames ? '' : 'reason')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GrantCreditRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GrantCreditRequest copyWith(void Function(GrantCreditRequest) updates) =>
      super.copyWith((message) => updates(message as GrantCreditRequest)) as GrantCreditRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GrantCreditRequest() / GrantCreditRequest.new instead')
  static GrantCreditRequest create() => GrantCreditRequest._();
  static $pb.GeneratedMessage $_createMessage() => GrantCreditRequest._();
  @$core.override
  GrantCreditRequest createEmptyInstance() => GrantCreditRequest._();
  @$core.pragma('dart2js:noInline')
  static GrantCreditRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GrantCreditRequest>(GrantCreditRequest.$_createMessage);
  static GrantCreditRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get customerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set customerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCustomerId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCustomerId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get currency => $_getSZ(1);
  @$pb.TagNumber(2)
  set currency($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCurrency() => $_has(1);
  @$pb.TagNumber(2)
  void clearCurrency() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get amount => $_getI64(2);
  @$pb.TagNumber(3)
  set amount($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAmount() => $_has(2);
  @$pb.TagNumber(3)
  void clearAmount() => $_clearField(3);

  /// idempotency_key names the grant, so that a retry grants once.
  @$pb.TagNumber(4)
  $core.String get idempotencyKey => $_getSZ(3);
  @$pb.TagNumber(4)
  set idempotencyKey($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasIdempotencyKey() => $_has(3);
  @$pb.TagNumber(4)
  void clearIdempotencyKey() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get reason => $_getSZ(4);
  @$pb.TagNumber(5)
  set reason($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasReason() => $_has(4);
  @$pb.TagNumber(5)
  void clearReason() => $_clearField(5);
}

class Spend extends $pb.GeneratedMessage {
  factory Spend({
    $core.String? id,
    $core.String? customerId,
    $core.String? currency,
    $fixnum.Int64? amount,
    $fixnum.Int64? capturedAmount,
    SpendStatus? status,
    $core.String? description,
    $0.Timestamp? expireTime,
    $0.Timestamp? createTime,
  }) {
    final result = Spend._();
    if (id != null) result.id = id;
    if (customerId != null) result.customerId = customerId;
    if (currency != null) result.currency = currency;
    if (amount != null) result.amount = amount;
    if (capturedAmount != null) result.capturedAmount = capturedAmount;
    if (status != null) result.status = status;
    if (description != null) result.description = description;
    if (expireTime != null) result.expireTime = expireTime;
    if (createTime != null) result.createTime = createTime;
    return result;
  }

  Spend._();

  factory Spend.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Spend()..mergeFromBuffer(data, registry);
  factory Spend.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Spend()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Spend',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: Spend.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'customerId')
    ..aOS(3, _omitFieldNames ? '' : 'currency')
    ..aInt64(4, _omitFieldNames ? '' : 'amount')
    ..aInt64(5, _omitFieldNames ? '' : 'capturedAmount')
    ..aE<SpendStatus>(6, _omitFieldNames ? '' : 'status', enumValues: SpendStatus.values)
    ..aOS(7, _omitFieldNames ? '' : 'description')
    ..aOM<$0.Timestamp>(8, _omitFieldNames ? '' : 'expireTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOM<$0.Timestamp>(9, _omitFieldNames ? '' : 'createTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Spend clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Spend copyWith(void Function(Spend) updates) =>
      super.copyWith((message) => updates(message as Spend)) as Spend;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Spend() / Spend.new instead')
  static Spend create() => Spend._();
  static $pb.GeneratedMessage $_createMessage() => Spend._();
  @$core.override
  Spend createEmptyInstance() => Spend._();
  @$core.pragma('dart2js:noInline')
  static Spend getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Spend>(Spend.$_createMessage);
  static Spend? _defaultInstance;

  /// id is the app's name for the spend, as given.
  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get customerId => $_getSZ(1);
  @$pb.TagNumber(2)
  set customerId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCustomerId() => $_has(1);
  @$pb.TagNumber(2)
  void clearCustomerId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get currency => $_getSZ(2);
  @$pb.TagNumber(3)
  set currency($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCurrency() => $_has(2);
  @$pb.TagNumber(3)
  void clearCurrency() => $_clearField(3);

  /// amount is what was taken, or reserved while held.
  @$pb.TagNumber(4)
  $fixnum.Int64 get amount => $_getI64(3);
  @$pb.TagNumber(4)
  set amount($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAmount() => $_has(3);
  @$pb.TagNumber(4)
  void clearAmount() => $_clearField(4);

  /// captured_amount is what a capture took.
  @$pb.TagNumber(5)
  $fixnum.Int64 get capturedAmount => $_getI64(4);
  @$pb.TagNumber(5)
  set capturedAmount($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCapturedAmount() => $_has(4);
  @$pb.TagNumber(5)
  void clearCapturedAmount() => $_clearField(5);

  @$pb.TagNumber(6)
  SpendStatus get status => $_getN(5);
  @$pb.TagNumber(6)
  set status(SpendStatus value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasStatus() => $_has(5);
  @$pb.TagNumber(6)
  void clearStatus() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get description => $_getSZ(6);
  @$pb.TagNumber(7)
  set description($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasDescription() => $_has(6);
  @$pb.TagNumber(7)
  void clearDescription() => $_clearField(7);

  @$pb.TagNumber(8)
  $0.Timestamp get expireTime => $_getN(7);
  @$pb.TagNumber(8)
  set expireTime($0.Timestamp value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasExpireTime() => $_has(7);
  @$pb.TagNumber(8)
  void clearExpireTime() => $_clearField(8);
  @$pb.TagNumber(8)
  $0.Timestamp ensureExpireTime() => $_ensure(7);

  @$pb.TagNumber(9)
  $0.Timestamp get createTime => $_getN(8);
  @$pb.TagNumber(9)
  set createTime($0.Timestamp value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasCreateTime() => $_has(8);
  @$pb.TagNumber(9)
  void clearCreateTime() => $_clearField(9);
  @$pb.TagNumber(9)
  $0.Timestamp ensureCreateTime() => $_ensure(8);
}

class SpendCreditRequest extends $pb.GeneratedMessage {
  factory SpendCreditRequest({
    $core.String? id,
    $core.String? customerId,
    $core.String? currency,
    $fixnum.Int64? amount,
    $core.bool? hold,
    $1.Duration? holdTimeout,
    $core.String? description,
  }) {
    final result = SpendCreditRequest._();
    if (id != null) result.id = id;
    if (customerId != null) result.customerId = customerId;
    if (currency != null) result.currency = currency;
    if (amount != null) result.amount = amount;
    if (hold != null) result.hold = hold;
    if (holdTimeout != null) result.holdTimeout = holdTimeout;
    if (description != null) result.description = description;
    return result;
  }

  SpendCreditRequest._();

  factory SpendCreditRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SpendCreditRequest()..mergeFromBuffer(data, registry);
  factory SpendCreditRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SpendCreditRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SpendCreditRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: SpendCreditRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'customerId')
    ..aOS(3, _omitFieldNames ? '' : 'currency')
    ..aInt64(4, _omitFieldNames ? '' : 'amount')
    ..aOB(5, _omitFieldNames ? '' : 'hold')
    ..aOM<$1.Duration>(6, _omitFieldNames ? '' : 'holdTimeout',
        subBuilder: $1.Duration.$_createMessage)
    ..aOS(7, _omitFieldNames ? '' : 'description')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SpendCreditRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SpendCreditRequest copyWith(void Function(SpendCreditRequest) updates) =>
      super.copyWith((message) => updates(message as SpendCreditRequest)) as SpendCreditRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SpendCreditRequest() / SpendCreditRequest.new instead')
  static SpendCreditRequest create() => SpendCreditRequest._();
  static $pb.GeneratedMessage $_createMessage() => SpendCreditRequest._();
  @$core.override
  SpendCreditRequest createEmptyInstance() => SpendCreditRequest._();
  @$core.pragma('dart2js:noInline')
  static SpendCreditRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SpendCreditRequest>(SpendCreditRequest.$_createMessage);
  static SpendCreditRequest? _defaultInstance;

  /// id names the spend within the app, such as the ID of the request it
  /// pays for, so that a retry spends once. It is required.
  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get customerId => $_getSZ(1);
  @$pb.TagNumber(2)
  set customerId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCustomerId() => $_has(1);
  @$pb.TagNumber(2)
  void clearCustomerId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get currency => $_getSZ(2);
  @$pb.TagNumber(3)
  set currency($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCurrency() => $_has(2);
  @$pb.TagNumber(3)
  void clearCurrency() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get amount => $_getI64(3);
  @$pb.TagNumber(4)
  set amount($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAmount() => $_has(3);
  @$pb.TagNumber(4)
  void clearAmount() => $_clearField(4);

  /// hold reserves the amount instead of taking it.
  @$pb.TagNumber(5)
  $core.bool get hold => $_getBF(4);
  @$pb.TagNumber(5)
  set hold($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasHold() => $_has(4);
  @$pb.TagNumber(5)
  void clearHold() => $_clearField(5);

  /// hold_timeout releases a hold that is neither captured nor released in
  /// time. Zero means an hour.
  @$pb.TagNumber(6)
  $1.Duration get holdTimeout => $_getN(5);
  @$pb.TagNumber(6)
  set holdTimeout($1.Duration value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasHoldTimeout() => $_has(5);
  @$pb.TagNumber(6)
  void clearHoldTimeout() => $_clearField(6);
  @$pb.TagNumber(6)
  $1.Duration ensureHoldTimeout() => $_ensure(5);

  @$pb.TagNumber(7)
  $core.String get description => $_getSZ(6);
  @$pb.TagNumber(7)
  set description($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasDescription() => $_has(6);
  @$pb.TagNumber(7)
  void clearDescription() => $_clearField(7);
}

class GetSpendRequest extends $pb.GeneratedMessage {
  factory GetSpendRequest({
    $core.String? id,
  }) {
    final result = GetSpendRequest._();
    if (id != null) result.id = id;
    return result;
  }

  GetSpendRequest._();

  factory GetSpendRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetSpendRequest()..mergeFromBuffer(data, registry);
  factory GetSpendRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetSpendRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'GetSpendRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: GetSpendRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSpendRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSpendRequest copyWith(void Function(GetSpendRequest) updates) =>
      super.copyWith((message) => updates(message as GetSpendRequest)) as GetSpendRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetSpendRequest() / GetSpendRequest.new instead')
  static GetSpendRequest create() => GetSpendRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetSpendRequest._();
  @$core.override
  GetSpendRequest createEmptyInstance() => GetSpendRequest._();
  @$core.pragma('dart2js:noInline')
  static GetSpendRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetSpendRequest>(GetSpendRequest.$_createMessage);
  static GetSpendRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);
}

class CaptureSpendRequest extends $pb.GeneratedMessage {
  factory CaptureSpendRequest({
    $core.String? id,
    $fixnum.Int64? amount,
  }) {
    final result = CaptureSpendRequest._();
    if (id != null) result.id = id;
    if (amount != null) result.amount = amount;
    return result;
  }

  CaptureSpendRequest._();

  factory CaptureSpendRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CaptureSpendRequest()..mergeFromBuffer(data, registry);
  factory CaptureSpendRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CaptureSpendRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'CaptureSpendRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: CaptureSpendRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'amount')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CaptureSpendRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CaptureSpendRequest copyWith(void Function(CaptureSpendRequest) updates) =>
      super.copyWith((message) => updates(message as CaptureSpendRequest)) as CaptureSpendRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CaptureSpendRequest() / CaptureSpendRequest.new instead')
  static CaptureSpendRequest create() => CaptureSpendRequest._();
  static $pb.GeneratedMessage $_createMessage() => CaptureSpendRequest._();
  @$core.override
  CaptureSpendRequest createEmptyInstance() => CaptureSpendRequest._();
  @$core.pragma('dart2js:noInline')
  static CaptureSpendRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CaptureSpendRequest>(CaptureSpendRequest.$_createMessage);
  static CaptureSpendRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  /// amount is what to take, at most what was held; zero takes it all.
  @$pb.TagNumber(2)
  $fixnum.Int64 get amount => $_getI64(1);
  @$pb.TagNumber(2)
  set amount($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAmount() => $_has(1);
  @$pb.TagNumber(2)
  void clearAmount() => $_clearField(2);
}

class ReleaseSpendRequest extends $pb.GeneratedMessage {
  factory ReleaseSpendRequest({
    $core.String? id,
  }) {
    final result = ReleaseSpendRequest._();
    if (id != null) result.id = id;
    return result;
  }

  ReleaseSpendRequest._();

  factory ReleaseSpendRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReleaseSpendRequest()..mergeFromBuffer(data, registry);
  factory ReleaseSpendRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReleaseSpendRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ReleaseSpendRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: ReleaseSpendRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReleaseSpendRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReleaseSpendRequest copyWith(void Function(ReleaseSpendRequest) updates) =>
      super.copyWith((message) => updates(message as ReleaseSpendRequest)) as ReleaseSpendRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ReleaseSpendRequest() / ReleaseSpendRequest.new instead')
  static ReleaseSpendRequest create() => ReleaseSpendRequest._();
  static $pb.GeneratedMessage $_createMessage() => ReleaseSpendRequest._();
  @$core.override
  ReleaseSpendRequest createEmptyInstance() => ReleaseSpendRequest._();
  @$core.pragma('dart2js:noInline')
  static ReleaseSpendRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReleaseSpendRequest>(ReleaseSpendRequest.$_createMessage);
  static ReleaseSpendRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);
}

/// Plan is a price an app offers, configured in till and read from Stripe.
class Plan extends $pb.GeneratedMessage {
  factory Plan({
    $core.String? id,
    $core.String? name,
    $fixnum.Int64? amount,
    $core.String? currency,
    Interval? interval,
    $core.int? intervalCount,
    $core.int? trialDays,
    $core.bool? userSelectable,
    $core.String? stripePriceId,
  }) {
    final result = Plan._();
    if (id != null) result.id = id;
    if (name != null) result.name = name;
    if (amount != null) result.amount = amount;
    if (currency != null) result.currency = currency;
    if (interval != null) result.interval = interval;
    if (intervalCount != null) result.intervalCount = intervalCount;
    if (trialDays != null) result.trialDays = trialDays;
    if (userSelectable != null) result.userSelectable = userSelectable;
    if (stripePriceId != null) result.stripePriceId = stripePriceId;
    return result;
  }

  Plan._();

  factory Plan.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Plan()..mergeFromBuffer(data, registry);
  factory Plan.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Plan()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Plan',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: Plan.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aInt64(3, _omitFieldNames ? '' : 'amount')
    ..aOS(4, _omitFieldNames ? '' : 'currency')
    ..aE<Interval>(5, _omitFieldNames ? '' : 'interval', enumValues: Interval.values)
    ..aI(6, _omitFieldNames ? '' : 'intervalCount')
    ..aI(7, _omitFieldNames ? '' : 'trialDays')
    ..aOB(8, _omitFieldNames ? '' : 'userSelectable')
    ..aOS(9, _omitFieldNames ? '' : 'stripePriceId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Plan clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Plan copyWith(void Function(Plan) updates) =>
      super.copyWith((message) => updates(message as Plan)) as Plan;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Plan() / Plan.new instead')
  static Plan create() => Plan._();
  static $pb.GeneratedMessage $_createMessage() => Plan._();
  @$core.override
  Plan createEmptyInstance() => Plan._();
  @$core.pragma('dart2js:noInline')
  static Plan getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Plan>(Plan.$_createMessage);
  static Plan? _defaultInstance;

  /// id is the app's name for the plan, as configured, such as pro-monthly.
  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  /// amount is billed every interval_count intervals, in the currency's
  /// smallest unit.
  @$pb.TagNumber(3)
  $fixnum.Int64 get amount => $_getI64(2);
  @$pb.TagNumber(3)
  set amount($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAmount() => $_has(2);
  @$pb.TagNumber(3)
  void clearAmount() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get currency => $_getSZ(3);
  @$pb.TagNumber(4)
  set currency($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCurrency() => $_has(3);
  @$pb.TagNumber(4)
  void clearCurrency() => $_clearField(4);

  @$pb.TagNumber(5)
  Interval get interval => $_getN(4);
  @$pb.TagNumber(5)
  set interval(Interval value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasInterval() => $_has(4);
  @$pb.TagNumber(5)
  void clearInterval() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get intervalCount => $_getIZ(5);
  @$pb.TagNumber(6)
  set intervalCount($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasIntervalCount() => $_has(5);
  @$pb.TagNumber(6)
  void clearIntervalCount() => $_clearField(6);

  /// trial_days is the free trial a new subscription starts with.
  @$pb.TagNumber(7)
  $core.int get trialDays => $_getIZ(6);
  @$pb.TagNumber(7)
  set trialDays($core.int value) => $_setSignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasTrialDays() => $_has(6);
  @$pb.TagNumber(7)
  void clearTrialDays() => $_clearField(7);

  /// user_selectable is true when users may subscribe themselves to it.
  @$pb.TagNumber(8)
  $core.bool get userSelectable => $_getBF(7);
  @$pb.TagNumber(8)
  set userSelectable($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasUserSelectable() => $_has(7);
  @$pb.TagNumber(8)
  void clearUserSelectable() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get stripePriceId => $_getSZ(8);
  @$pb.TagNumber(9)
  set stripePriceId($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasStripePriceId() => $_has(8);
  @$pb.TagNumber(9)
  void clearStripePriceId() => $_clearField(9);
}

class ListPlansRequest extends $pb.GeneratedMessage {
  factory ListPlansRequest() => ListPlansRequest._();

  ListPlansRequest._();

  factory ListPlansRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPlansRequest()..mergeFromBuffer(data, registry);
  factory ListPlansRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPlansRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListPlansRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: ListPlansRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPlansRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPlansRequest copyWith(void Function(ListPlansRequest) updates) =>
      super.copyWith((message) => updates(message as ListPlansRequest)) as ListPlansRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListPlansRequest() / ListPlansRequest.new instead')
  static ListPlansRequest create() => ListPlansRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListPlansRequest._();
  @$core.override
  ListPlansRequest createEmptyInstance() => ListPlansRequest._();
  @$core.pragma('dart2js:noInline')
  static ListPlansRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListPlansRequest>(ListPlansRequest.$_createMessage);
  static ListPlansRequest? _defaultInstance;
}

class ListPlansResponse extends $pb.GeneratedMessage {
  factory ListPlansResponse({
    $core.Iterable<Plan>? plans,
  }) {
    final result = ListPlansResponse._();
    if (plans != null) result.plans.addAll(plans);
    return result;
  }

  ListPlansResponse._();

  factory ListPlansResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPlansResponse()..mergeFromBuffer(data, registry);
  factory ListPlansResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPlansResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListPlansResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: ListPlansResponse.$_createMessage)
    ..pPM<Plan>(1, _omitFieldNames ? '' : 'plans', subBuilder: Plan.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPlansResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPlansResponse copyWith(void Function(ListPlansResponse) updates) =>
      super.copyWith((message) => updates(message as ListPlansResponse)) as ListPlansResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListPlansResponse() / ListPlansResponse.new instead')
  static ListPlansResponse create() => ListPlansResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListPlansResponse._();
  @$core.override
  ListPlansResponse createEmptyInstance() => ListPlansResponse._();
  @$core.pragma('dart2js:noInline')
  static ListPlansResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListPlansResponse>(ListPlansResponse.$_createMessage);
  static ListPlansResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Plan> get plans => $_getList(0);
}

class Subscription extends $pb.GeneratedMessage {
  factory Subscription({
    $core.String? id,
    $core.String? customerId,
    $core.String? planId,
    SubscriptionStatus? status,
    $core.String? reference,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? metadata,
    $0.Timestamp? currentPeriodStart,
    $0.Timestamp? currentPeriodEnd,
    $0.Timestamp? trialEnd,
    $core.bool? cancelAtPeriodEnd,
    $0.Timestamp? cancelTime,
    $core.String? clientSecret,
    $core.String? checkoutUrl,
    $core.String? latestInvoiceId,
    $core.String? stripeSubscriptionId,
    $0.Timestamp? createTime,
    $0.Timestamp? updateTime,
  }) {
    final result = Subscription._();
    if (id != null) result.id = id;
    if (customerId != null) result.customerId = customerId;
    if (planId != null) result.planId = planId;
    if (status != null) result.status = status;
    if (reference != null) result.reference = reference;
    if (metadata != null) result.metadata.addEntries(metadata);
    if (currentPeriodStart != null) result.currentPeriodStart = currentPeriodStart;
    if (currentPeriodEnd != null) result.currentPeriodEnd = currentPeriodEnd;
    if (trialEnd != null) result.trialEnd = trialEnd;
    if (cancelAtPeriodEnd != null) result.cancelAtPeriodEnd = cancelAtPeriodEnd;
    if (cancelTime != null) result.cancelTime = cancelTime;
    if (clientSecret != null) result.clientSecret = clientSecret;
    if (checkoutUrl != null) result.checkoutUrl = checkoutUrl;
    if (latestInvoiceId != null) result.latestInvoiceId = latestInvoiceId;
    if (stripeSubscriptionId != null) result.stripeSubscriptionId = stripeSubscriptionId;
    if (createTime != null) result.createTime = createTime;
    if (updateTime != null) result.updateTime = updateTime;
    return result;
  }

  Subscription._();

  factory Subscription.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Subscription()..mergeFromBuffer(data, registry);
  factory Subscription.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Subscription()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Subscription',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: Subscription.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'customerId')
    ..aOS(3, _omitFieldNames ? '' : 'planId')
    ..aE<SubscriptionStatus>(4, _omitFieldNames ? '' : 'status',
        enumValues: SubscriptionStatus.values)
    ..aOS(5, _omitFieldNames ? '' : 'reference')
    ..m<$core.String, $core.String>(6, _omitFieldNames ? '' : 'metadata',
        entryClassName: 'Subscription.MetadataEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('till.payment.v1'))
    ..aOM<$0.Timestamp>(7, _omitFieldNames ? '' : 'currentPeriodStart',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOM<$0.Timestamp>(8, _omitFieldNames ? '' : 'currentPeriodEnd',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOM<$0.Timestamp>(9, _omitFieldNames ? '' : 'trialEnd',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOB(10, _omitFieldNames ? '' : 'cancelAtPeriodEnd')
    ..aOM<$0.Timestamp>(11, _omitFieldNames ? '' : 'cancelTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOS(12, _omitFieldNames ? '' : 'clientSecret')
    ..aOS(13, _omitFieldNames ? '' : 'checkoutUrl')
    ..aOS(14, _omitFieldNames ? '' : 'latestInvoiceId')
    ..aOS(15, _omitFieldNames ? '' : 'stripeSubscriptionId')
    ..aOM<$0.Timestamp>(16, _omitFieldNames ? '' : 'createTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOM<$0.Timestamp>(17, _omitFieldNames ? '' : 'updateTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Subscription clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Subscription copyWith(void Function(Subscription) updates) =>
      super.copyWith((message) => updates(message as Subscription)) as Subscription;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Subscription() / Subscription.new instead')
  static Subscription create() => Subscription._();
  static $pb.GeneratedMessage $_createMessage() => Subscription._();
  @$core.override
  Subscription createEmptyInstance() => Subscription._();
  @$core.pragma('dart2js:noInline')
  static Subscription getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Subscription>(Subscription.$_createMessage);
  static Subscription? _defaultInstance;

  /// id is till's ID of the subscription, sub_ followed by 26 characters.
  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get customerId => $_getSZ(1);
  @$pb.TagNumber(2)
  set customerId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCustomerId() => $_has(1);
  @$pb.TagNumber(2)
  void clearCustomerId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get planId => $_getSZ(2);
  @$pb.TagNumber(3)
  set planId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPlanId() => $_has(2);
  @$pb.TagNumber(3)
  void clearPlanId() => $_clearField(3);

  @$pb.TagNumber(4)
  SubscriptionStatus get status => $_getN(3);
  @$pb.TagNumber(4)
  set status(SubscriptionStatus value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasStatus() => $_has(3);
  @$pb.TagNumber(4)
  void clearStatus() => $_clearField(4);

  /// reference is the app's own reference.
  @$pb.TagNumber(5)
  $core.String get reference => $_getSZ(4);
  @$pb.TagNumber(5)
  set reference($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasReference() => $_has(4);
  @$pb.TagNumber(5)
  void clearReference() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbMap<$core.String, $core.String> get metadata => $_getMap(5);

  @$pb.TagNumber(7)
  $0.Timestamp get currentPeriodStart => $_getN(6);
  @$pb.TagNumber(7)
  set currentPeriodStart($0.Timestamp value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasCurrentPeriodStart() => $_has(6);
  @$pb.TagNumber(7)
  void clearCurrentPeriodStart() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.Timestamp ensureCurrentPeriodStart() => $_ensure(6);

  @$pb.TagNumber(8)
  $0.Timestamp get currentPeriodEnd => $_getN(7);
  @$pb.TagNumber(8)
  set currentPeriodEnd($0.Timestamp value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasCurrentPeriodEnd() => $_has(7);
  @$pb.TagNumber(8)
  void clearCurrentPeriodEnd() => $_clearField(8);
  @$pb.TagNumber(8)
  $0.Timestamp ensureCurrentPeriodEnd() => $_ensure(7);

  @$pb.TagNumber(9)
  $0.Timestamp get trialEnd => $_getN(8);
  @$pb.TagNumber(9)
  set trialEnd($0.Timestamp value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasTrialEnd() => $_has(8);
  @$pb.TagNumber(9)
  void clearTrialEnd() => $_clearField(9);
  @$pb.TagNumber(9)
  $0.Timestamp ensureTrialEnd() => $_ensure(8);

  /// cancel_at_period_end is true when the subscription ends with its
  /// period, until ResumeSubscription.
  @$pb.TagNumber(10)
  $core.bool get cancelAtPeriodEnd => $_getBF(9);
  @$pb.TagNumber(10)
  set cancelAtPeriodEnd($core.bool value) => $_setBool(9, value);
  @$pb.TagNumber(10)
  $core.bool hasCancelAtPeriodEnd() => $_has(9);
  @$pb.TagNumber(10)
  void clearCancelAtPeriodEnd() => $_clearField(10);

  @$pb.TagNumber(11)
  $0.Timestamp get cancelTime => $_getN(10);
  @$pb.TagNumber(11)
  set cancelTime($0.Timestamp value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasCancelTime() => $_has(10);
  @$pb.TagNumber(11)
  void clearCancelTime() => $_clearField(11);
  @$pb.TagNumber(11)
  $0.Timestamp ensureCancelTime() => $_ensure(10);

  /// client_secret confirms the payment of the latest open invoice, such as
  /// the first, from the client. It is given to the customer, and to
  /// nobody else, while the subscription is incomplete or past due.
  @$pb.TagNumber(12)
  $core.String get clientSecret => $_getSZ(11);
  @$pb.TagNumber(12)
  set clientSecret($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasClientSecret() => $_has(11);
  @$pb.TagNumber(12)
  void clearClientSecret() => $_clearField(12);

  /// checkout_url is the Stripe Checkout page of the checkout flow, while
  /// the subscription waits for its first payment.
  @$pb.TagNumber(13)
  $core.String get checkoutUrl => $_getSZ(12);
  @$pb.TagNumber(13)
  set checkoutUrl($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasCheckoutUrl() => $_has(12);
  @$pb.TagNumber(13)
  void clearCheckoutUrl() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.String get latestInvoiceId => $_getSZ(13);
  @$pb.TagNumber(14)
  set latestInvoiceId($core.String value) => $_setString(13, value);
  @$pb.TagNumber(14)
  $core.bool hasLatestInvoiceId() => $_has(13);
  @$pb.TagNumber(14)
  void clearLatestInvoiceId() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.String get stripeSubscriptionId => $_getSZ(14);
  @$pb.TagNumber(15)
  set stripeSubscriptionId($core.String value) => $_setString(14, value);
  @$pb.TagNumber(15)
  $core.bool hasStripeSubscriptionId() => $_has(14);
  @$pb.TagNumber(15)
  void clearStripeSubscriptionId() => $_clearField(15);

  @$pb.TagNumber(16)
  $0.Timestamp get createTime => $_getN(15);
  @$pb.TagNumber(16)
  set createTime($0.Timestamp value) => $_setField(16, value);
  @$pb.TagNumber(16)
  $core.bool hasCreateTime() => $_has(15);
  @$pb.TagNumber(16)
  void clearCreateTime() => $_clearField(16);
  @$pb.TagNumber(16)
  $0.Timestamp ensureCreateTime() => $_ensure(15);

  @$pb.TagNumber(17)
  $0.Timestamp get updateTime => $_getN(16);
  @$pb.TagNumber(17)
  set updateTime($0.Timestamp value) => $_setField(17, value);
  @$pb.TagNumber(17)
  $core.bool hasUpdateTime() => $_has(16);
  @$pb.TagNumber(17)
  void clearUpdateTime() => $_clearField(17);
  @$pb.TagNumber(17)
  $0.Timestamp ensureUpdateTime() => $_ensure(16);
}

class CreateSubscriptionRequest extends $pb.GeneratedMessage {
  factory CreateSubscriptionRequest({
    $core.String? customerId,
    $core.String? planId,
    Flow? flow,
    $core.String? reference,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? metadata,
    $core.String? idempotencyKey,
    $core.String? successUrl,
    $core.String? cancelUrl,
    $core.int? trialDays,
  }) {
    final result = CreateSubscriptionRequest._();
    if (customerId != null) result.customerId = customerId;
    if (planId != null) result.planId = planId;
    if (flow != null) result.flow = flow;
    if (reference != null) result.reference = reference;
    if (metadata != null) result.metadata.addEntries(metadata);
    if (idempotencyKey != null) result.idempotencyKey = idempotencyKey;
    if (successUrl != null) result.successUrl = successUrl;
    if (cancelUrl != null) result.cancelUrl = cancelUrl;
    if (trialDays != null) result.trialDays = trialDays;
    return result;
  }

  CreateSubscriptionRequest._();

  factory CreateSubscriptionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateSubscriptionRequest()..mergeFromBuffer(data, registry);
  factory CreateSubscriptionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateSubscriptionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateSubscriptionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: CreateSubscriptionRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'customerId')
    ..aOS(2, _omitFieldNames ? '' : 'planId')
    ..aE<Flow>(3, _omitFieldNames ? '' : 'flow', enumValues: Flow.values)
    ..aOS(4, _omitFieldNames ? '' : 'reference')
    ..m<$core.String, $core.String>(5, _omitFieldNames ? '' : 'metadata',
        entryClassName: 'CreateSubscriptionRequest.MetadataEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('till.payment.v1'))
    ..aOS(6, _omitFieldNames ? '' : 'idempotencyKey')
    ..aOS(7, _omitFieldNames ? '' : 'successUrl')
    ..aOS(8, _omitFieldNames ? '' : 'cancelUrl')
    ..aI(9, _omitFieldNames ? '' : 'trialDays')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateSubscriptionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateSubscriptionRequest copyWith(void Function(CreateSubscriptionRequest) updates) =>
      super.copyWith((message) => updates(message as CreateSubscriptionRequest))
          as CreateSubscriptionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CreateSubscriptionRequest() / CreateSubscriptionRequest.new instead')
  static CreateSubscriptionRequest create() => CreateSubscriptionRequest._();
  static $pb.GeneratedMessage $_createMessage() => CreateSubscriptionRequest._();
  @$core.override
  CreateSubscriptionRequest createEmptyInstance() => CreateSubscriptionRequest._();
  @$core.pragma('dart2js:noInline')
  static CreateSubscriptionRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CreateSubscriptionRequest>(
          CreateSubscriptionRequest.$_createMessage);
  static CreateSubscriptionRequest? _defaultInstance;

  /// customer_id is the subscriber, the user's ID in the app. A user
  /// subscribes themselves and leaves it empty.
  @$pb.TagNumber(1)
  $core.String get customerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set customerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCustomerId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCustomerId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get planId => $_getSZ(1);
  @$pb.TagNumber(2)
  set planId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPlanId() => $_has(1);
  @$pb.TagNumber(2)
  void clearPlanId() => $_clearField(2);

  @$pb.TagNumber(3)
  Flow get flow => $_getN(2);
  @$pb.TagNumber(3)
  set flow(Flow value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasFlow() => $_has(2);
  @$pb.TagNumber(3)
  void clearFlow() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get reference => $_getSZ(3);
  @$pb.TagNumber(4)
  set reference($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasReference() => $_has(3);
  @$pb.TagNumber(4)
  void clearReference() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbMap<$core.String, $core.String> get metadata => $_getMap(4);

  /// idempotency_key names the request, so that a retry returns the first
  /// subscription. It is required.
  @$pb.TagNumber(6)
  $core.String get idempotencyKey => $_getSZ(5);
  @$pb.TagNumber(6)
  set idempotencyKey($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasIdempotencyKey() => $_has(5);
  @$pb.TagNumber(6)
  void clearIdempotencyKey() => $_clearField(6);

  /// success_url and cancel_url are where Stripe Checkout sends the
  /// customer back, for the checkout flow.
  @$pb.TagNumber(7)
  $core.String get successUrl => $_getSZ(6);
  @$pb.TagNumber(7)
  set successUrl($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSuccessUrl() => $_has(6);
  @$pb.TagNumber(7)
  void clearSuccessUrl() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get cancelUrl => $_getSZ(7);
  @$pb.TagNumber(8)
  set cancelUrl($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasCancelUrl() => $_has(7);
  @$pb.TagNumber(8)
  void clearCancelUrl() => $_clearField(8);

  /// trial_days overrides the plan's trial; only an app's backend sets it.
  /// Negative means no trial.
  @$pb.TagNumber(9)
  $core.int get trialDays => $_getIZ(8);
  @$pb.TagNumber(9)
  set trialDays($core.int value) => $_setSignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasTrialDays() => $_has(8);
  @$pb.TagNumber(9)
  void clearTrialDays() => $_clearField(9);
}

class GetSubscriptionRequest extends $pb.GeneratedMessage {
  factory GetSubscriptionRequest({
    $core.String? id,
  }) {
    final result = GetSubscriptionRequest._();
    if (id != null) result.id = id;
    return result;
  }

  GetSubscriptionRequest._();

  factory GetSubscriptionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetSubscriptionRequest()..mergeFromBuffer(data, registry);
  factory GetSubscriptionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetSubscriptionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetSubscriptionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: GetSubscriptionRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSubscriptionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSubscriptionRequest copyWith(void Function(GetSubscriptionRequest) updates) =>
      super.copyWith((message) => updates(message as GetSubscriptionRequest))
          as GetSubscriptionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetSubscriptionRequest() / GetSubscriptionRequest.new instead')
  static GetSubscriptionRequest create() => GetSubscriptionRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetSubscriptionRequest._();
  @$core.override
  GetSubscriptionRequest createEmptyInstance() => GetSubscriptionRequest._();
  @$core.pragma('dart2js:noInline')
  static GetSubscriptionRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GetSubscriptionRequest>(
          GetSubscriptionRequest.$_createMessage);
  static GetSubscriptionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);
}

class ListSubscriptionsRequest extends $pb.GeneratedMessage {
  factory ListSubscriptionsRequest({
    $core.String? customerId,
    SubscriptionStatus? status,
    $core.int? pageSize,
    $core.String? pageToken,
  }) {
    final result = ListSubscriptionsRequest._();
    if (customerId != null) result.customerId = customerId;
    if (status != null) result.status = status;
    if (pageSize != null) result.pageSize = pageSize;
    if (pageToken != null) result.pageToken = pageToken;
    return result;
  }

  ListSubscriptionsRequest._();

  factory ListSubscriptionsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListSubscriptionsRequest()..mergeFromBuffer(data, registry);
  factory ListSubscriptionsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListSubscriptionsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListSubscriptionsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: ListSubscriptionsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'customerId')
    ..aE<SubscriptionStatus>(2, _omitFieldNames ? '' : 'status',
        enumValues: SubscriptionStatus.values)
    ..aI(3, _omitFieldNames ? '' : 'pageSize')
    ..aOS(4, _omitFieldNames ? '' : 'pageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListSubscriptionsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListSubscriptionsRequest copyWith(void Function(ListSubscriptionsRequest) updates) =>
      super.copyWith((message) => updates(message as ListSubscriptionsRequest))
          as ListSubscriptionsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListSubscriptionsRequest() / ListSubscriptionsRequest.new instead')
  static ListSubscriptionsRequest create() => ListSubscriptionsRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListSubscriptionsRequest._();
  @$core.override
  ListSubscriptionsRequest createEmptyInstance() => ListSubscriptionsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListSubscriptionsRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListSubscriptionsRequest>(
          ListSubscriptionsRequest.$_createMessage);
  static ListSubscriptionsRequest? _defaultInstance;

  /// customer_id filters the subscriptions of one customer. A user sees
  /// their own alone.
  @$pb.TagNumber(1)
  $core.String get customerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set customerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCustomerId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCustomerId() => $_clearField(1);

  /// status filters by status; unspecified lists all.
  @$pb.TagNumber(2)
  SubscriptionStatus get status => $_getN(1);
  @$pb.TagNumber(2)
  set status(SubscriptionStatus value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasStatus() => $_has(1);
  @$pb.TagNumber(2)
  void clearStatus() => $_clearField(2);

  /// page_size is 1 to 100; zero means 20.
  @$pb.TagNumber(3)
  $core.int get pageSize => $_getIZ(2);
  @$pb.TagNumber(3)
  set pageSize($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPageSize() => $_has(2);
  @$pb.TagNumber(3)
  void clearPageSize() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get pageToken => $_getSZ(3);
  @$pb.TagNumber(4)
  set pageToken($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPageToken() => $_has(3);
  @$pb.TagNumber(4)
  void clearPageToken() => $_clearField(4);
}

class ListSubscriptionsResponse extends $pb.GeneratedMessage {
  factory ListSubscriptionsResponse({
    $core.Iterable<Subscription>? subscriptions,
    $core.String? nextPageToken,
  }) {
    final result = ListSubscriptionsResponse._();
    if (subscriptions != null) result.subscriptions.addAll(subscriptions);
    if (nextPageToken != null) result.nextPageToken = nextPageToken;
    return result;
  }

  ListSubscriptionsResponse._();

  factory ListSubscriptionsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListSubscriptionsResponse()..mergeFromBuffer(data, registry);
  factory ListSubscriptionsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListSubscriptionsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListSubscriptionsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: ListSubscriptionsResponse.$_createMessage)
    ..pPM<Subscription>(1, _omitFieldNames ? '' : 'subscriptions',
        subBuilder: Subscription.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'nextPageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListSubscriptionsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListSubscriptionsResponse copyWith(void Function(ListSubscriptionsResponse) updates) =>
      super.copyWith((message) => updates(message as ListSubscriptionsResponse))
          as ListSubscriptionsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListSubscriptionsResponse() / ListSubscriptionsResponse.new instead')
  static ListSubscriptionsResponse create() => ListSubscriptionsResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListSubscriptionsResponse._();
  @$core.override
  ListSubscriptionsResponse createEmptyInstance() => ListSubscriptionsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListSubscriptionsResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListSubscriptionsResponse>(
          ListSubscriptionsResponse.$_createMessage);
  static ListSubscriptionsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Subscription> get subscriptions => $_getList(0);

  @$pb.TagNumber(2)
  $core.String get nextPageToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set nextPageToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNextPageToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearNextPageToken() => $_clearField(2);
}

class ChangeSubscriptionRequest extends $pb.GeneratedMessage {
  factory ChangeSubscriptionRequest({
    $core.String? id,
    $core.String? planId,
    $core.String? idempotencyKey,
  }) {
    final result = ChangeSubscriptionRequest._();
    if (id != null) result.id = id;
    if (planId != null) result.planId = planId;
    if (idempotencyKey != null) result.idempotencyKey = idempotencyKey;
    return result;
  }

  ChangeSubscriptionRequest._();

  factory ChangeSubscriptionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ChangeSubscriptionRequest()..mergeFromBuffer(data, registry);
  factory ChangeSubscriptionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ChangeSubscriptionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ChangeSubscriptionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: ChangeSubscriptionRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'planId')
    ..aOS(3, _omitFieldNames ? '' : 'idempotencyKey')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChangeSubscriptionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChangeSubscriptionRequest copyWith(void Function(ChangeSubscriptionRequest) updates) =>
      super.copyWith((message) => updates(message as ChangeSubscriptionRequest))
          as ChangeSubscriptionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ChangeSubscriptionRequest() / ChangeSubscriptionRequest.new instead')
  static ChangeSubscriptionRequest create() => ChangeSubscriptionRequest._();
  static $pb.GeneratedMessage $_createMessage() => ChangeSubscriptionRequest._();
  @$core.override
  ChangeSubscriptionRequest createEmptyInstance() => ChangeSubscriptionRequest._();
  @$core.pragma('dart2js:noInline')
  static ChangeSubscriptionRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ChangeSubscriptionRequest>(
          ChangeSubscriptionRequest.$_createMessage);
  static ChangeSubscriptionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get planId => $_getSZ(1);
  @$pb.TagNumber(2)
  set planId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPlanId() => $_has(1);
  @$pb.TagNumber(2)
  void clearPlanId() => $_clearField(2);

  /// idempotency_key names the change, so that a retry changes once. It is
  /// required.
  @$pb.TagNumber(3)
  $core.String get idempotencyKey => $_getSZ(2);
  @$pb.TagNumber(3)
  set idempotencyKey($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIdempotencyKey() => $_has(2);
  @$pb.TagNumber(3)
  void clearIdempotencyKey() => $_clearField(3);
}

class CancelSubscriptionRequest extends $pb.GeneratedMessage {
  factory CancelSubscriptionRequest({
    $core.String? id,
    $core.bool? atPeriodEnd,
  }) {
    final result = CancelSubscriptionRequest._();
    if (id != null) result.id = id;
    if (atPeriodEnd != null) result.atPeriodEnd = atPeriodEnd;
    return result;
  }

  CancelSubscriptionRequest._();

  factory CancelSubscriptionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CancelSubscriptionRequest()..mergeFromBuffer(data, registry);
  factory CancelSubscriptionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CancelSubscriptionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CancelSubscriptionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: CancelSubscriptionRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOB(2, _omitFieldNames ? '' : 'atPeriodEnd')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CancelSubscriptionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CancelSubscriptionRequest copyWith(void Function(CancelSubscriptionRequest) updates) =>
      super.copyWith((message) => updates(message as CancelSubscriptionRequest))
          as CancelSubscriptionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CancelSubscriptionRequest() / CancelSubscriptionRequest.new instead')
  static CancelSubscriptionRequest create() => CancelSubscriptionRequest._();
  static $pb.GeneratedMessage $_createMessage() => CancelSubscriptionRequest._();
  @$core.override
  CancelSubscriptionRequest createEmptyInstance() => CancelSubscriptionRequest._();
  @$core.pragma('dart2js:noInline')
  static CancelSubscriptionRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CancelSubscriptionRequest>(
          CancelSubscriptionRequest.$_createMessage);
  static CancelSubscriptionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  /// at_period_end keeps the subscription until its period ends; otherwise
  /// it ends now, without a refund.
  @$pb.TagNumber(2)
  $core.bool get atPeriodEnd => $_getBF(1);
  @$pb.TagNumber(2)
  set atPeriodEnd($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAtPeriodEnd() => $_has(1);
  @$pb.TagNumber(2)
  void clearAtPeriodEnd() => $_clearField(2);
}

class ResumeSubscriptionRequest extends $pb.GeneratedMessage {
  factory ResumeSubscriptionRequest({
    $core.String? id,
  }) {
    final result = ResumeSubscriptionRequest._();
    if (id != null) result.id = id;
    return result;
  }

  ResumeSubscriptionRequest._();

  factory ResumeSubscriptionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResumeSubscriptionRequest()..mergeFromBuffer(data, registry);
  factory ResumeSubscriptionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResumeSubscriptionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ResumeSubscriptionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: ResumeSubscriptionRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResumeSubscriptionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResumeSubscriptionRequest copyWith(void Function(ResumeSubscriptionRequest) updates) =>
      super.copyWith((message) => updates(message as ResumeSubscriptionRequest))
          as ResumeSubscriptionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ResumeSubscriptionRequest() / ResumeSubscriptionRequest.new instead')
  static ResumeSubscriptionRequest create() => ResumeSubscriptionRequest._();
  static $pb.GeneratedMessage $_createMessage() => ResumeSubscriptionRequest._();
  @$core.override
  ResumeSubscriptionRequest createEmptyInstance() => ResumeSubscriptionRequest._();
  @$core.pragma('dart2js:noInline')
  static ResumeSubscriptionRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ResumeSubscriptionRequest>(
          ResumeSubscriptionRequest.$_createMessage);
  static ResumeSubscriptionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);
}

class Invoice extends $pb.GeneratedMessage {
  factory Invoice({
    $core.String? id,
    $core.String? subscriptionId,
    $core.String? paymentId,
    $fixnum.Int64? amountDue,
    $fixnum.Int64? amountPaid,
    $core.String? currency,
    InvoiceStatus? status,
    $0.Timestamp? periodStart,
    $0.Timestamp? periodEnd,
    $core.String? hostedInvoiceUrl,
    $core.int? attemptCount,
    $0.Timestamp? nextAttemptTime,
    $core.String? stripeInvoiceId,
    $0.Timestamp? createTime,
    $0.Timestamp? paidTime,
  }) {
    final result = Invoice._();
    if (id != null) result.id = id;
    if (subscriptionId != null) result.subscriptionId = subscriptionId;
    if (paymentId != null) result.paymentId = paymentId;
    if (amountDue != null) result.amountDue = amountDue;
    if (amountPaid != null) result.amountPaid = amountPaid;
    if (currency != null) result.currency = currency;
    if (status != null) result.status = status;
    if (periodStart != null) result.periodStart = periodStart;
    if (periodEnd != null) result.periodEnd = periodEnd;
    if (hostedInvoiceUrl != null) result.hostedInvoiceUrl = hostedInvoiceUrl;
    if (attemptCount != null) result.attemptCount = attemptCount;
    if (nextAttemptTime != null) result.nextAttemptTime = nextAttemptTime;
    if (stripeInvoiceId != null) result.stripeInvoiceId = stripeInvoiceId;
    if (createTime != null) result.createTime = createTime;
    if (paidTime != null) result.paidTime = paidTime;
    return result;
  }

  Invoice._();

  factory Invoice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Invoice()..mergeFromBuffer(data, registry);
  factory Invoice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Invoice()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Invoice',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: Invoice.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'subscriptionId')
    ..aOS(3, _omitFieldNames ? '' : 'paymentId')
    ..aInt64(4, _omitFieldNames ? '' : 'amountDue')
    ..aInt64(5, _omitFieldNames ? '' : 'amountPaid')
    ..aOS(6, _omitFieldNames ? '' : 'currency')
    ..aE<InvoiceStatus>(7, _omitFieldNames ? '' : 'status', enumValues: InvoiceStatus.values)
    ..aOM<$0.Timestamp>(8, _omitFieldNames ? '' : 'periodStart',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOM<$0.Timestamp>(9, _omitFieldNames ? '' : 'periodEnd',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOS(10, _omitFieldNames ? '' : 'hostedInvoiceUrl')
    ..aI(11, _omitFieldNames ? '' : 'attemptCount')
    ..aOM<$0.Timestamp>(12, _omitFieldNames ? '' : 'nextAttemptTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOS(13, _omitFieldNames ? '' : 'stripeInvoiceId')
    ..aOM<$0.Timestamp>(14, _omitFieldNames ? '' : 'createTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOM<$0.Timestamp>(15, _omitFieldNames ? '' : 'paidTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Invoice clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Invoice copyWith(void Function(Invoice) updates) =>
      super.copyWith((message) => updates(message as Invoice)) as Invoice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Invoice() / Invoice.new instead')
  static Invoice create() => Invoice._();
  static $pb.GeneratedMessage $_createMessage() => Invoice._();
  @$core.override
  Invoice createEmptyInstance() => Invoice._();
  @$core.pragma('dart2js:noInline')
  static Invoice getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Invoice>(Invoice.$_createMessage);
  static Invoice? _defaultInstance;

  /// id is till's ID of the invoice, inv_ followed by 26 characters.
  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get subscriptionId => $_getSZ(1);
  @$pb.TagNumber(2)
  set subscriptionId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSubscriptionId() => $_has(1);
  @$pb.TagNumber(2)
  void clearSubscriptionId() => $_clearField(2);

  /// payment_id is the payment of purpose SUBSCRIPTION that paid it.
  @$pb.TagNumber(3)
  $core.String get paymentId => $_getSZ(2);
  @$pb.TagNumber(3)
  set paymentId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPaymentId() => $_has(2);
  @$pb.TagNumber(3)
  void clearPaymentId() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get amountDue => $_getI64(3);
  @$pb.TagNumber(4)
  set amountDue($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAmountDue() => $_has(3);
  @$pb.TagNumber(4)
  void clearAmountDue() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get amountPaid => $_getI64(4);
  @$pb.TagNumber(5)
  set amountPaid($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAmountPaid() => $_has(4);
  @$pb.TagNumber(5)
  void clearAmountPaid() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get currency => $_getSZ(5);
  @$pb.TagNumber(6)
  set currency($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCurrency() => $_has(5);
  @$pb.TagNumber(6)
  void clearCurrency() => $_clearField(6);

  @$pb.TagNumber(7)
  InvoiceStatus get status => $_getN(6);
  @$pb.TagNumber(7)
  set status(InvoiceStatus value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasStatus() => $_has(6);
  @$pb.TagNumber(7)
  void clearStatus() => $_clearField(7);

  @$pb.TagNumber(8)
  $0.Timestamp get periodStart => $_getN(7);
  @$pb.TagNumber(8)
  set periodStart($0.Timestamp value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasPeriodStart() => $_has(7);
  @$pb.TagNumber(8)
  void clearPeriodStart() => $_clearField(8);
  @$pb.TagNumber(8)
  $0.Timestamp ensurePeriodStart() => $_ensure(7);

  @$pb.TagNumber(9)
  $0.Timestamp get periodEnd => $_getN(8);
  @$pb.TagNumber(9)
  set periodEnd($0.Timestamp value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasPeriodEnd() => $_has(8);
  @$pb.TagNumber(9)
  void clearPeriodEnd() => $_clearField(9);
  @$pb.TagNumber(9)
  $0.Timestamp ensurePeriodEnd() => $_ensure(8);

  /// hosted_invoice_url is Stripe's page where the customer sees and pays
  /// the invoice.
  @$pb.TagNumber(10)
  $core.String get hostedInvoiceUrl => $_getSZ(9);
  @$pb.TagNumber(10)
  set hostedInvoiceUrl($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasHostedInvoiceUrl() => $_has(9);
  @$pb.TagNumber(10)
  void clearHostedInvoiceUrl() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.int get attemptCount => $_getIZ(10);
  @$pb.TagNumber(11)
  set attemptCount($core.int value) => $_setSignedInt32(10, value);
  @$pb.TagNumber(11)
  $core.bool hasAttemptCount() => $_has(10);
  @$pb.TagNumber(11)
  void clearAttemptCount() => $_clearField(11);

  @$pb.TagNumber(12)
  $0.Timestamp get nextAttemptTime => $_getN(11);
  @$pb.TagNumber(12)
  set nextAttemptTime($0.Timestamp value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasNextAttemptTime() => $_has(11);
  @$pb.TagNumber(12)
  void clearNextAttemptTime() => $_clearField(12);
  @$pb.TagNumber(12)
  $0.Timestamp ensureNextAttemptTime() => $_ensure(11);

  @$pb.TagNumber(13)
  $core.String get stripeInvoiceId => $_getSZ(12);
  @$pb.TagNumber(13)
  set stripeInvoiceId($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasStripeInvoiceId() => $_has(12);
  @$pb.TagNumber(13)
  void clearStripeInvoiceId() => $_clearField(13);

  @$pb.TagNumber(14)
  $0.Timestamp get createTime => $_getN(13);
  @$pb.TagNumber(14)
  set createTime($0.Timestamp value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasCreateTime() => $_has(13);
  @$pb.TagNumber(14)
  void clearCreateTime() => $_clearField(14);
  @$pb.TagNumber(14)
  $0.Timestamp ensureCreateTime() => $_ensure(13);

  @$pb.TagNumber(15)
  $0.Timestamp get paidTime => $_getN(14);
  @$pb.TagNumber(15)
  set paidTime($0.Timestamp value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasPaidTime() => $_has(14);
  @$pb.TagNumber(15)
  void clearPaidTime() => $_clearField(15);
  @$pb.TagNumber(15)
  $0.Timestamp ensurePaidTime() => $_ensure(14);
}

class ListInvoicesRequest extends $pb.GeneratedMessage {
  factory ListInvoicesRequest({
    $core.String? subscriptionId,
    $core.int? pageSize,
    $core.String? pageToken,
  }) {
    final result = ListInvoicesRequest._();
    if (subscriptionId != null) result.subscriptionId = subscriptionId;
    if (pageSize != null) result.pageSize = pageSize;
    if (pageToken != null) result.pageToken = pageToken;
    return result;
  }

  ListInvoicesRequest._();

  factory ListInvoicesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListInvoicesRequest()..mergeFromBuffer(data, registry);
  factory ListInvoicesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListInvoicesRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListInvoicesRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: ListInvoicesRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'subscriptionId')
    ..aI(2, _omitFieldNames ? '' : 'pageSize')
    ..aOS(3, _omitFieldNames ? '' : 'pageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListInvoicesRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListInvoicesRequest copyWith(void Function(ListInvoicesRequest) updates) =>
      super.copyWith((message) => updates(message as ListInvoicesRequest)) as ListInvoicesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListInvoicesRequest() / ListInvoicesRequest.new instead')
  static ListInvoicesRequest create() => ListInvoicesRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListInvoicesRequest._();
  @$core.override
  ListInvoicesRequest createEmptyInstance() => ListInvoicesRequest._();
  @$core.pragma('dart2js:noInline')
  static ListInvoicesRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListInvoicesRequest>(ListInvoicesRequest.$_createMessage);
  static ListInvoicesRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get subscriptionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set subscriptionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSubscriptionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSubscriptionId() => $_clearField(1);

  /// page_size is 1 to 100; zero means 20.
  @$pb.TagNumber(2)
  $core.int get pageSize => $_getIZ(1);
  @$pb.TagNumber(2)
  set pageSize($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPageSize() => $_has(1);
  @$pb.TagNumber(2)
  void clearPageSize() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get pageToken => $_getSZ(2);
  @$pb.TagNumber(3)
  set pageToken($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPageToken() => $_has(2);
  @$pb.TagNumber(3)
  void clearPageToken() => $_clearField(3);
}

class ListInvoicesResponse extends $pb.GeneratedMessage {
  factory ListInvoicesResponse({
    $core.Iterable<Invoice>? invoices,
    $core.String? nextPageToken,
  }) {
    final result = ListInvoicesResponse._();
    if (invoices != null) result.invoices.addAll(invoices);
    if (nextPageToken != null) result.nextPageToken = nextPageToken;
    return result;
  }

  ListInvoicesResponse._();

  factory ListInvoicesResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListInvoicesResponse()..mergeFromBuffer(data, registry);
  factory ListInvoicesResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListInvoicesResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListInvoicesResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: ListInvoicesResponse.$_createMessage)
    ..pPM<Invoice>(1, _omitFieldNames ? '' : 'invoices', subBuilder: Invoice.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'nextPageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListInvoicesResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListInvoicesResponse copyWith(void Function(ListInvoicesResponse) updates) =>
      super.copyWith((message) => updates(message as ListInvoicesResponse)) as ListInvoicesResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListInvoicesResponse() / ListInvoicesResponse.new instead')
  static ListInvoicesResponse create() => ListInvoicesResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListInvoicesResponse._();
  @$core.override
  ListInvoicesResponse createEmptyInstance() => ListInvoicesResponse._();
  @$core.pragma('dart2js:noInline')
  static ListInvoicesResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListInvoicesResponse>(ListInvoicesResponse.$_createMessage);
  static ListInvoicesResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Invoice> get invoices => $_getList(0);

  @$pb.TagNumber(2)
  $core.String get nextPageToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set nextPageToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNextPageToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearNextPageToken() => $_clearField(2);
}

/// BalancePush tells that a customer's credit changed.
class BalancePush extends $pb.GeneratedMessage {
  factory BalancePush({
    Balance? balance,
    Entry? entry,
  }) {
    final result = BalancePush._();
    if (balance != null) result.balance = balance;
    if (entry != null) result.entry = entry;
    return result;
  }

  BalancePush._();

  factory BalancePush.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BalancePush()..mergeFromBuffer(data, registry);
  factory BalancePush.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BalancePush()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'BalancePush',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: BalancePush.$_createMessage)
    ..aOM<Balance>(1, _omitFieldNames ? '' : 'balance', subBuilder: Balance.$_createMessage)
    ..aOM<Entry>(2, _omitFieldNames ? '' : 'entry', subBuilder: Entry.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BalancePush clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BalancePush copyWith(void Function(BalancePush) updates) =>
      super.copyWith((message) => updates(message as BalancePush)) as BalancePush;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BalancePush() / BalancePush.new instead')
  static BalancePush create() => BalancePush._();
  static $pb.GeneratedMessage $_createMessage() => BalancePush._();
  @$core.override
  BalancePush createEmptyInstance() => BalancePush._();
  @$core.pragma('dart2js:noInline')
  static BalancePush getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BalancePush>(BalancePush.$_createMessage);
  static BalancePush? _defaultInstance;

  @$pb.TagNumber(1)
  Balance get balance => $_getN(0);
  @$pb.TagNumber(1)
  set balance(Balance value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasBalance() => $_has(0);
  @$pb.TagNumber(1)
  void clearBalance() => $_clearField(1);
  @$pb.TagNumber(1)
  Balance ensureBalance() => $_ensure(0);

  /// entry is the change, when one was posted; a hold or release changes
  /// available without an entry.
  @$pb.TagNumber(2)
  Entry get entry => $_getN(1);
  @$pb.TagNumber(2)
  set entry(Entry value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasEntry() => $_has(1);
  @$pb.TagNumber(2)
  void clearEntry() => $_clearField(2);
  @$pb.TagNumber(2)
  Entry ensureEntry() => $_ensure(1);
}

/// PaymentPush tells that one of the customer's payments changed. Its
/// client_secret is empty.
class PaymentPush extends $pb.GeneratedMessage {
  factory PaymentPush({
    Payment? payment,
  }) {
    final result = PaymentPush._();
    if (payment != null) result.payment = payment;
    return result;
  }

  PaymentPush._();

  factory PaymentPush.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PaymentPush()..mergeFromBuffer(data, registry);
  factory PaymentPush.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PaymentPush()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'PaymentPush',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: PaymentPush.$_createMessage)
    ..aOM<Payment>(1, _omitFieldNames ? '' : 'payment', subBuilder: Payment.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PaymentPush clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PaymentPush copyWith(void Function(PaymentPush) updates) =>
      super.copyWith((message) => updates(message as PaymentPush)) as PaymentPush;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PaymentPush() / PaymentPush.new instead')
  static PaymentPush create() => PaymentPush._();
  static $pb.GeneratedMessage $_createMessage() => PaymentPush._();
  @$core.override
  PaymentPush createEmptyInstance() => PaymentPush._();
  @$core.pragma('dart2js:noInline')
  static PaymentPush getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PaymentPush>(PaymentPush.$_createMessage);
  static PaymentPush? _defaultInstance;

  @$pb.TagNumber(1)
  Payment get payment => $_getN(0);
  @$pb.TagNumber(1)
  set payment(Payment value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPayment() => $_has(0);
  @$pb.TagNumber(1)
  void clearPayment() => $_clearField(1);
  @$pb.TagNumber(1)
  Payment ensurePayment() => $_ensure(0);
}

/// SubscriptionPush tells that one of the customer's subscriptions changed.
/// Its client_secret is empty.
class SubscriptionPush extends $pb.GeneratedMessage {
  factory SubscriptionPush({
    Subscription? subscription,
  }) {
    final result = SubscriptionPush._();
    if (subscription != null) result.subscription = subscription;
    return result;
  }

  SubscriptionPush._();

  factory SubscriptionPush.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubscriptionPush()..mergeFromBuffer(data, registry);
  factory SubscriptionPush.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubscriptionPush()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SubscriptionPush',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: SubscriptionPush.$_createMessage)
    ..aOM<Subscription>(1, _omitFieldNames ? '' : 'subscription',
        subBuilder: Subscription.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubscriptionPush clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubscriptionPush copyWith(void Function(SubscriptionPush) updates) =>
      super.copyWith((message) => updates(message as SubscriptionPush)) as SubscriptionPush;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SubscriptionPush() / SubscriptionPush.new instead')
  static SubscriptionPush create() => SubscriptionPush._();
  static $pb.GeneratedMessage $_createMessage() => SubscriptionPush._();
  @$core.override
  SubscriptionPush createEmptyInstance() => SubscriptionPush._();
  @$core.pragma('dart2js:noInline')
  static SubscriptionPush getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SubscriptionPush>(SubscriptionPush.$_createMessage);
  static SubscriptionPush? _defaultInstance;

  @$pb.TagNumber(1)
  Subscription get subscription => $_getN(0);
  @$pb.TagNumber(1)
  set subscription(Subscription value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSubscription() => $_has(0);
  @$pb.TagNumber(1)
  void clearSubscription() => $_clearField(1);
  @$pb.TagNumber(1)
  Subscription ensureSubscription() => $_ensure(0);
}

/// PaymentService takes payments through Stripe for the apps till serves.
///
/// An app's backend calls it with one of the app's till keys, as
/// Authorization: Bearer <key>, and acts for any customer of the app. A
/// signed-in user calls it with ward's access token, or through a gateway
/// that signs their identity, and acts for themselves: they may top up
/// their own prepaid credit, when the app allows it, and read and cancel
/// their own payments.
class PaymentServiceApi {
  final $pb.RpcClient _client;

  PaymentServiceApi(this._client);

  /// CreatePayment starts a payment and returns what the client needs to
  /// pay: a PaymentIntent's client_secret for Stripe Elements, or the URL
  /// of a Stripe Checkout page. Creating a payment again with the same
  /// idempotency_key returns the first one.
  $async.Future<Payment> createPayment($pb.ClientContext? ctx, CreatePaymentRequest request) =>
      _client.invoke<Payment>(ctx, 'PaymentService', 'CreatePayment', request, Payment());

  /// GetPayment returns a payment.
  $async.Future<Payment> getPayment($pb.ClientContext? ctx, GetPaymentRequest request) =>
      _client.invoke<Payment>(ctx, 'PaymentService', 'GetPayment', request, Payment());

  /// ListPayments lists payments, newest first.
  $async.Future<ListPaymentsResponse> listPayments(
          $pb.ClientContext? ctx, ListPaymentsRequest request) =>
      _client.invoke<ListPaymentsResponse>(
          ctx, 'PaymentService', 'ListPayments', request, ListPaymentsResponse());

  /// CancelPayment cancels a payment that has not succeeded. Canceling a
  /// canceled payment returns it.
  $async.Future<Payment> cancelPayment($pb.ClientContext? ctx, CancelPaymentRequest request) =>
      _client.invoke<Payment>(ctx, 'PaymentService', 'CancelPayment', request, Payment());

  /// RefundPayment refunds all or part of a payment that succeeded. Only an
  /// app's backend refunds. Refunding again with the same idempotency_key
  /// returns the first refund.
  $async.Future<Refund> refundPayment($pb.ClientContext? ctx, RefundPaymentRequest request) =>
      _client.invoke<Refund>(ctx, 'PaymentService', 'RefundPayment', request, Refund());

  /// ListRefunds lists the refunds of a payment, oldest first.
  $async.Future<ListRefundsResponse> listRefunds(
          $pb.ClientContext? ctx, ListRefundsRequest request) =>
      _client.invoke<ListRefundsResponse>(
          ctx, 'PaymentService', 'ListRefunds', request, ListRefundsResponse());
}

/// CreditService keeps customers' prepaid credit, in a double-entry ledger.
/// Top-ups add to it when their payments succeed. An app's backend spends
/// it, at once or by holding an estimate and capturing what was used, and
/// grants it; a signed-in user reads their own.
class CreditServiceApi {
  final $pb.RpcClient _client;

  CreditServiceApi(this._client);

  /// GetBalance returns a customer's credit in a currency.
  $async.Future<Balance> getBalance($pb.ClientContext? ctx, GetBalanceRequest request) =>
      _client.invoke<Balance>(ctx, 'CreditService', 'GetBalance', request, Balance());

  /// ListEntries lists the changes of a customer's credit, newest first.
  $async.Future<ListEntriesResponse> listEntries(
          $pb.ClientContext? ctx, ListEntriesRequest request) =>
      _client.invoke<ListEntriesResponse>(
          ctx, 'CreditService', 'ListEntries', request, ListEntriesResponse());

  /// GrantCredit adds credit that nobody paid for, such as a promotion or a
  /// goodwill gesture. Only an app's backend grants.
  $async.Future<Balance> grantCredit($pb.ClientContext? ctx, GrantCreditRequest request) =>
      _client.invoke<Balance>(ctx, 'CreditService', 'GrantCredit', request, Balance());

  /// SpendCredit takes credit, at once or, with hold, by reserving it until
  /// CaptureSpend or ReleaseSpend. It fails with TILL_INSUFFICIENT_CREDIT
  /// when less is available. Only an app's backend spends. Spending again
  /// with the same id returns the first spend.
  $async.Future<Spend> spendCredit($pb.ClientContext? ctx, SpendCreditRequest request) =>
      _client.invoke<Spend>(ctx, 'CreditService', 'SpendCredit', request, Spend());

  /// GetSpend returns a spend.
  $async.Future<Spend> getSpend($pb.ClientContext? ctx, GetSpendRequest request) =>
      _client.invoke<Spend>(ctx, 'CreditService', 'GetSpend', request, Spend());

  /// CaptureSpend takes all or part of a held spend and returns the rest.
  $async.Future<Spend> captureSpend($pb.ClientContext? ctx, CaptureSpendRequest request) =>
      _client.invoke<Spend>(ctx, 'CreditService', 'CaptureSpend', request, Spend());

  /// ReleaseSpend returns a held spend.
  $async.Future<Spend> releaseSpend($pb.ClientContext? ctx, ReleaseSpendRequest request) =>
      _client.invoke<Spend>(ctx, 'CreditService', 'ReleaseSpend', request, Spend());
}

/// SubscriptionService bills customers again and again, through Stripe
/// Billing, for the plans each app offers. An app's backend subscribes any
/// customer of the app to any of its plans; a signed-in user subscribes
/// themselves to the plans the app lets users choose, and reads, changes,
/// cancels and resumes their own subscriptions. Every paid invoice is a
/// payment of purpose SUBSCRIPTION, refunded and reconciled as others are.
class SubscriptionServiceApi {
  final $pb.RpcClient _client;

  SubscriptionServiceApi(this._client);

  /// ListPlans lists the plans of the caller's app.
  $async.Future<ListPlansResponse> listPlans($pb.ClientContext? ctx, ListPlansRequest request) =>
      _client.invoke<ListPlansResponse>(
          ctx, 'SubscriptionService', 'ListPlans', request, ListPlansResponse());

  /// CreateSubscription subscribes a customer to a plan and returns what
  /// the client needs to pay the first invoice: a client_secret for Stripe
  /// Elements, or the URL of a Stripe Checkout page. A plan with a trial
  /// needs no payment until the trial ends. Subscribing again with the same
  /// idempotency_key returns the first subscription.
  $async.Future<Subscription> createSubscription(
          $pb.ClientContext? ctx, CreateSubscriptionRequest request) =>
      _client.invoke<Subscription>(
          ctx, 'SubscriptionService', 'CreateSubscription', request, Subscription());

  /// GetSubscription returns a subscription.
  $async.Future<Subscription> getSubscription(
          $pb.ClientContext? ctx, GetSubscriptionRequest request) =>
      _client.invoke<Subscription>(
          ctx, 'SubscriptionService', 'GetSubscription', request, Subscription());

  /// ListSubscriptions lists subscriptions, newest first.
  $async.Future<ListSubscriptionsResponse> listSubscriptions(
          $pb.ClientContext? ctx, ListSubscriptionsRequest request) =>
      _client.invoke<ListSubscriptionsResponse>(
          ctx, 'SubscriptionService', 'ListSubscriptions', request, ListSubscriptionsResponse());

  /// ChangeSubscription moves a subscription to another plan of the same
  /// currency, prorated as Stripe prorates. Changing again with the same
  /// idempotency_key returns the subscription without changing it twice.
  $async.Future<Subscription> changeSubscription(
          $pb.ClientContext? ctx, ChangeSubscriptionRequest request) =>
      _client.invoke<Subscription>(
          ctx, 'SubscriptionService', 'ChangeSubscription', request, Subscription());

  /// CancelSubscription cancels a subscription, at the end of its period or
  /// at once. Canceling a canceled subscription returns it.
  $async.Future<Subscription> cancelSubscription(
          $pb.ClientContext? ctx, CancelSubscriptionRequest request) =>
      _client.invoke<Subscription>(
          ctx, 'SubscriptionService', 'CancelSubscription', request, Subscription());

  /// ResumeSubscription undoes a cancellation at the end of the period,
  /// before the period ends.
  $async.Future<Subscription> resumeSubscription(
          $pb.ClientContext? ctx, ResumeSubscriptionRequest request) =>
      _client.invoke<Subscription>(
          ctx, 'SubscriptionService', 'ResumeSubscription', request, Subscription());

  /// ListInvoices lists the invoices of a subscription, newest first.
  $async.Future<ListInvoicesResponse> listInvoices(
          $pb.ClientContext? ctx, ListInvoicesRequest request) =>
      _client.invoke<ListInvoicesResponse>(
          ctx, 'SubscriptionService', 'ListInvoices', request, ListInvoicesResponse());
}

const $core.bool _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
