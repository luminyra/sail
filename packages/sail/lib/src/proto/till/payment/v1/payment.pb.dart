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

/// WeChatJSAPIParams are the parameters of WeChat Pay's JSAPI and of a Mini
/// Program's wx.requestPayment, signed by till, named as WeixinJSBridge takes
/// them. wx.requestPayment takes all but app_id.
class WeChatJSAPIParams extends $pb.GeneratedMessage {
  factory WeChatJSAPIParams({
    $core.String? appId,
    $core.String? timeStamp,
    $core.String? nonceStr,
    $core.String? package,
    $core.String? signType,
    $core.String? paySign,
  }) {
    final result = WeChatJSAPIParams._();
    if (appId != null) result.appId = appId;
    if (timeStamp != null) result.timeStamp = timeStamp;
    if (nonceStr != null) result.nonceStr = nonceStr;
    if (package != null) result.package = package;
    if (signType != null) result.signType = signType;
    if (paySign != null) result.paySign = paySign;
    return result;
  }

  WeChatJSAPIParams._();

  factory WeChatJSAPIParams.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WeChatJSAPIParams()..mergeFromBuffer(data, registry);
  factory WeChatJSAPIParams.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WeChatJSAPIParams()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WeChatJSAPIParams',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: WeChatJSAPIParams.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..aOS(2, _omitFieldNames ? '' : 'timeStamp')
    ..aOS(3, _omitFieldNames ? '' : 'nonceStr')
    ..aOS(4, _omitFieldNames ? '' : 'package')
    ..aOS(5, _omitFieldNames ? '' : 'signType')
    ..aOS(6, _omitFieldNames ? '' : 'paySign')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WeChatJSAPIParams clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WeChatJSAPIParams copyWith(void Function(WeChatJSAPIParams) updates) =>
      super.copyWith((message) => updates(message as WeChatJSAPIParams)) as WeChatJSAPIParams;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WeChatJSAPIParams() / WeChatJSAPIParams.new instead')
  static WeChatJSAPIParams create() => WeChatJSAPIParams._();
  static $pb.GeneratedMessage $_createMessage() => WeChatJSAPIParams._();
  @$core.override
  WeChatJSAPIParams createEmptyInstance() => WeChatJSAPIParams._();
  @$core.pragma('dart2js:noInline')
  static WeChatJSAPIParams getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WeChatJSAPIParams>(WeChatJSAPIParams.$_createMessage);
  static WeChatJSAPIParams? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get timeStamp => $_getSZ(1);
  @$pb.TagNumber(2)
  set timeStamp($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTimeStamp() => $_has(1);
  @$pb.TagNumber(2)
  void clearTimeStamp() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get nonceStr => $_getSZ(2);
  @$pb.TagNumber(3)
  set nonceStr($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasNonceStr() => $_has(2);
  @$pb.TagNumber(3)
  void clearNonceStr() => $_clearField(3);

  /// package is prepay_id=...
  @$pb.TagNumber(4)
  $core.String get package => $_getSZ(3);
  @$pb.TagNumber(4)
  set package($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPackage() => $_has(3);
  @$pb.TagNumber(4)
  void clearPackage() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get signType => $_getSZ(4);
  @$pb.TagNumber(5)
  set signType($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSignType() => $_has(4);
  @$pb.TagNumber(5)
  void clearSignType() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get paySign => $_getSZ(5);
  @$pb.TagNumber(6)
  set paySign($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasPaySign() => $_has(5);
  @$pb.TagNumber(6)
  void clearPaySign() => $_clearField(6);
}

/// WeChatAppParams are the fields of the PayReq that a mobile app sends with
/// WeChat's OpenSDK, signed by till.
class WeChatAppParams extends $pb.GeneratedMessage {
  factory WeChatAppParams({
    $core.String? appId,
    $core.String? partnerId,
    $core.String? prepayId,
    $core.String? package,
    $core.String? nonceStr,
    $core.String? timeStamp,
    $core.String? sign,
  }) {
    final result = WeChatAppParams._();
    if (appId != null) result.appId = appId;
    if (partnerId != null) result.partnerId = partnerId;
    if (prepayId != null) result.prepayId = prepayId;
    if (package != null) result.package = package;
    if (nonceStr != null) result.nonceStr = nonceStr;
    if (timeStamp != null) result.timeStamp = timeStamp;
    if (sign != null) result.sign = sign;
    return result;
  }

  WeChatAppParams._();

  factory WeChatAppParams.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WeChatAppParams()..mergeFromBuffer(data, registry);
  factory WeChatAppParams.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WeChatAppParams()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WeChatAppParams',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: WeChatAppParams.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..aOS(2, _omitFieldNames ? '' : 'partnerId')
    ..aOS(3, _omitFieldNames ? '' : 'prepayId')
    ..aOS(4, _omitFieldNames ? '' : 'package')
    ..aOS(5, _omitFieldNames ? '' : 'nonceStr')
    ..aOS(6, _omitFieldNames ? '' : 'timeStamp')
    ..aOS(7, _omitFieldNames ? '' : 'sign')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WeChatAppParams clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WeChatAppParams copyWith(void Function(WeChatAppParams) updates) =>
      super.copyWith((message) => updates(message as WeChatAppParams)) as WeChatAppParams;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WeChatAppParams() / WeChatAppParams.new instead')
  static WeChatAppParams create() => WeChatAppParams._();
  static $pb.GeneratedMessage $_createMessage() => WeChatAppParams._();
  @$core.override
  WeChatAppParams createEmptyInstance() => WeChatAppParams._();
  @$core.pragma('dart2js:noInline')
  static WeChatAppParams getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WeChatAppParams>(WeChatAppParams.$_createMessage);
  static WeChatAppParams? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => $_clearField(1);

  /// partner_id is the merchant's mchid.
  @$pb.TagNumber(2)
  $core.String get partnerId => $_getSZ(1);
  @$pb.TagNumber(2)
  set partnerId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPartnerId() => $_has(1);
  @$pb.TagNumber(2)
  void clearPartnerId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get prepayId => $_getSZ(2);
  @$pb.TagNumber(3)
  set prepayId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPrepayId() => $_has(2);
  @$pb.TagNumber(3)
  void clearPrepayId() => $_clearField(3);

  /// package is Sign=WXPay: the PayReq's packageValue on Android and
  /// HarmonyOS, package on iOS.
  @$pb.TagNumber(4)
  $core.String get package => $_getSZ(3);
  @$pb.TagNumber(4)
  set package($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPackage() => $_has(3);
  @$pb.TagNumber(4)
  void clearPackage() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get nonceStr => $_getSZ(4);
  @$pb.TagNumber(5)
  set nonceStr($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasNonceStr() => $_has(4);
  @$pb.TagNumber(5)
  void clearNonceStr() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get timeStamp => $_getSZ(5);
  @$pb.TagNumber(6)
  set timeStamp($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTimeStamp() => $_has(5);
  @$pb.TagNumber(6)
  void clearTimeStamp() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get sign => $_getSZ(6);
  @$pb.TagNumber(7)
  set sign($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSign() => $_has(6);
  @$pb.TagNumber(7)
  void clearSign() => $_clearField(7);
}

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
    Provider? provider,
    $core.String? providerTradeId,
    $core.String? redirectUrl,
    $core.String? codeUrl,
    WeChatJSAPIParams? jsapi,
    $0.Timestamp? expireTime,
    $core.String? pack,
    $fixnum.Int64? credit,
    $core.String? creditCurrency,
    $core.String? orderString,
    WeChatAppParams? wechatApp,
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
    if (provider != null) result.provider = provider;
    if (providerTradeId != null) result.providerTradeId = providerTradeId;
    if (redirectUrl != null) result.redirectUrl = redirectUrl;
    if (codeUrl != null) result.codeUrl = codeUrl;
    if (jsapi != null) result.jsapi = jsapi;
    if (expireTime != null) result.expireTime = expireTime;
    if (pack != null) result.pack = pack;
    if (credit != null) result.credit = credit;
    if (creditCurrency != null) result.creditCurrency = creditCurrency;
    if (orderString != null) result.orderString = orderString;
    if (wechatApp != null) result.wechatApp = wechatApp;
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
    ..aE<Provider>(23, _omitFieldNames ? '' : 'provider', enumValues: Provider.values)
    ..aOS(24, _omitFieldNames ? '' : 'providerTradeId')
    ..aOS(25, _omitFieldNames ? '' : 'redirectUrl')
    ..aOS(26, _omitFieldNames ? '' : 'codeUrl')
    ..aOM<WeChatJSAPIParams>(27, _omitFieldNames ? '' : 'jsapi',
        subBuilder: WeChatJSAPIParams.$_createMessage)
    ..aOM<$0.Timestamp>(28, _omitFieldNames ? '' : 'expireTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOS(29, _omitFieldNames ? '' : 'pack')
    ..aInt64(30, _omitFieldNames ? '' : 'credit')
    ..aOS(31, _omitFieldNames ? '' : 'creditCurrency')
    ..aOS(32, _omitFieldNames ? '' : 'orderString')
    ..aOM<WeChatAppParams>(33, _omitFieldNames ? '' : 'wechatApp',
        subBuilder: WeChatAppParams.$_createMessage)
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

  /// fee is the provider's fee: Stripe's, once its balance transaction is
  /// known; Alipay's and WeChat Pay's, once a daily bill told till. It stays
  /// zero for the App Store, whose commission till does not learn.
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

  /// provider takes the money; the flow decides it.
  @$pb.TagNumber(23)
  Provider get provider => $_getN(22);
  @$pb.TagNumber(23)
  set provider(Provider value) => $_setField(23, value);
  @$pb.TagNumber(23)
  $core.bool hasProvider() => $_has(22);
  @$pb.TagNumber(23)
  void clearProvider() => $_clearField(23);

  /// provider_trade_id is the trade of Alipay, trade_no, or WeChat Pay,
  /// transaction_id, once the customer paid. Their trades' out_trade_no is
  /// the payment's id. For the App Store it is the transaction's ID.
  @$pb.TagNumber(24)
  $core.String get providerTradeId => $_getSZ(23);
  @$pb.TagNumber(24)
  set providerTradeId($core.String value) => $_setString(23, value);
  @$pb.TagNumber(24)
  $core.bool hasProviderTradeId() => $_has(23);
  @$pb.TagNumber(24)
  void clearProviderTradeId() => $_clearField(24);

  /// redirect_url is the page the customer opens: Alipay's cashier, or
  /// WeChat Pay's H5 page, which lasts five minutes: call CreatePayment
  /// again with the same idempotency_key for a fresh one.
  @$pb.TagNumber(25)
  $core.String get redirectUrl => $_getSZ(24);
  @$pb.TagNumber(25)
  set redirectUrl($core.String value) => $_setString(24, value);
  @$pb.TagNumber(25)
  $core.bool hasRedirectUrl() => $_has(24);
  @$pb.TagNumber(25)
  void clearRedirectUrl() => $_clearField(25);

  /// code_url is WeChat Pay's Native URL, weixin://..., to show as a QR
  /// code.
  @$pb.TagNumber(26)
  $core.String get codeUrl => $_getSZ(25);
  @$pb.TagNumber(26)
  set codeUrl($core.String value) => $_setString(25, value);
  @$pb.TagNumber(26)
  $core.bool hasCodeUrl() => $_has(25);
  @$pb.TagNumber(26)
  void clearCodeUrl() => $_clearField(26);

  /// jsapi are the parameters of WeChat Pay's JSAPI, or of a Mini Program's
  /// wx.requestPayment. Like client_secret, they are given to the customer
  /// who pays, and to nobody else.
  @$pb.TagNumber(27)
  WeChatJSAPIParams get jsapi => $_getN(26);
  @$pb.TagNumber(27)
  set jsapi(WeChatJSAPIParams value) => $_setField(27, value);
  @$pb.TagNumber(27)
  $core.bool hasJsapi() => $_has(26);
  @$pb.TagNumber(27)
  void clearJsapi() => $_clearField(27);
  @$pb.TagNumber(27)
  WeChatJSAPIParams ensureJsapi() => $_ensure(26);

  /// expire_time is when an Alipay or WeChat Pay trade can no longer be
  /// paid; till closes it then.
  @$pb.TagNumber(28)
  $0.Timestamp get expireTime => $_getN(27);
  @$pb.TagNumber(28)
  set expireTime($0.Timestamp value) => $_setField(28, value);
  @$pb.TagNumber(28)
  $core.bool hasExpireTime() => $_has(27);
  @$pb.TagNumber(28)
  void clearExpireTime() => $_clearField(28);
  @$pb.TagNumber(28)
  $0.Timestamp ensureExpireTime() => $_ensure(27);

  /// pack is the credit pack the payment buys; empty for other payments.
  @$pb.TagNumber(29)
  $core.String get pack => $_getSZ(28);
  @$pb.TagNumber(29)
  set pack($core.String value) => $_setString(28, value);
  @$pb.TagNumber(29)
  $core.bool hasPack() => $_has(28);
  @$pb.TagNumber(29)
  void clearPack() => $_clearField(29);

  /// credit is what the pack credits, in credit_currency, once the payment
  /// succeeds.
  @$pb.TagNumber(30)
  $fixnum.Int64 get credit => $_getI64(29);
  @$pb.TagNumber(30)
  set credit($fixnum.Int64 value) => $_setInt64(29, value);
  @$pb.TagNumber(30)
  $core.bool hasCredit() => $_has(29);
  @$pb.TagNumber(30)
  void clearCredit() => $_clearField(30);

  @$pb.TagNumber(31)
  $core.String get creditCurrency => $_getSZ(30);
  @$pb.TagNumber(31)
  set creditCurrency($core.String value) => $_setString(30, value);
  @$pb.TagNumber(31)
  $core.bool hasCreditCurrency() => $_has(30);
  @$pb.TagNumber(31)
  void clearCreditCurrency() => $_clearField(31);

  /// order_string is the signed order of Alipay's app payment, which the app
  /// passes to Alipay's SDK as it is. Like client_secret, it is given to the
  /// customer who pays, and to nobody else.
  @$pb.TagNumber(32)
  $core.String get orderString => $_getSZ(31);
  @$pb.TagNumber(32)
  set orderString($core.String value) => $_setString(31, value);
  @$pb.TagNumber(32)
  $core.bool hasOrderString() => $_has(31);
  @$pb.TagNumber(32)
  void clearOrderString() => $_clearField(32);

  /// wechat_app is what a mobile app pays with through WeChat's OpenSDK,
  /// given out as jsapi is. The prepay_id lasts two hours; call CreatePayment
  /// again with the same idempotency_key for a fresh one.
  @$pb.TagNumber(33)
  WeChatAppParams get wechatApp => $_getN(32);
  @$pb.TagNumber(33)
  set wechatApp(WeChatAppParams value) => $_setField(33, value);
  @$pb.TagNumber(33)
  $core.bool hasWechatApp() => $_has(32);
  @$pb.TagNumber(33)
  void clearWechatApp() => $_clearField(33);
  @$pb.TagNumber(33)
  WeChatAppParams ensureWechatApp() => $_ensure(32);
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
    $core.String? clientIp,
    $core.String? payerOpenid,
    $core.String? pack,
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
    if (clientIp != null) result.clientIp = clientIp;
    if (payerOpenid != null) result.payerOpenid = payerOpenid;
    if (pack != null) result.pack = pack;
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
    ..aOS(13, _omitFieldNames ? '' : 'clientIp')
    ..aOS(14, _omitFieldNames ? '' : 'payerOpenid')
    ..aOS(15, _omitFieldNames ? '' : 'pack')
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
  /// customer back, for the checkout flow. For Alipay, success_url is its
  /// return_url, and cancel_url the quit_url of its cashier for phones;
  /// empty takes till's configured return_url.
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

  /// client_ip is the payer's IP address, which WeChat Pay's H5 requires.
  /// Backends name it. For a user who calls through a gateway that signs
  /// the identity, till takes the address the gateway signed and ignores
  /// this field.
  @$pb.TagNumber(13)
  $core.String get clientIp => $_getSZ(12);
  @$pb.TagNumber(13)
  set clientIp($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasClientIp() => $_has(12);
  @$pb.TagNumber(13)
  void clearClientIp() => $_clearField(13);

  /// payer_openid is the payer's openid in the official account of
  /// till's wechatpay.jsapi_app_id, which WeChat Pay's JSAPI requires, or in
  /// the Mini Program of wechatpay.mini_program_app_id, which the Mini
  /// Program flow requires.
  @$pb.TagNumber(14)
  $core.String get payerOpenid => $_getSZ(13);
  @$pb.TagNumber(14)
  set payerOpenid($core.String value) => $_setString(13, value);
  @$pb.TagNumber(14)
  $core.bool hasPayerOpenid() => $_has(13);
  @$pb.TagNumber(14)
  void clearPayerOpenid() => $_clearField(14);

  /// pack buys one of the app's credit packs: the payment is a top-up of
  /// the pack's amount and currency, which may be left out, and credits the
  /// pack's credit in its credit_currency. Users buy the packs they may
  /// select; purpose may be left unspecified.
  @$pb.TagNumber(15)
  $core.String get pack => $_getSZ(14);
  @$pb.TagNumber(15)
  set pack($core.String value) => $_setString(14, value);
  @$pb.TagNumber(15)
  $core.bool hasPack() => $_has(14);
  @$pb.TagNumber(15)
  void clearPack() => $_clearField(15);
}

/// Pack is a fixed amount of credit an app sells for a fixed price, as
/// configured in till. Its credit may be in a currency of the app's own,
/// such as points, that nobody pays in.
class Pack extends $pb.GeneratedMessage {
  factory Pack({
    $core.String? id,
    $core.String? name,
    $fixnum.Int64? amount,
    $core.String? currency,
    $fixnum.Int64? credit,
    $core.String? creditCurrency,
    $core.bool? userSelectable,
  }) {
    final result = Pack._();
    if (id != null) result.id = id;
    if (name != null) result.name = name;
    if (amount != null) result.amount = amount;
    if (currency != null) result.currency = currency;
    if (credit != null) result.credit = credit;
    if (creditCurrency != null) result.creditCurrency = creditCurrency;
    if (userSelectable != null) result.userSelectable = userSelectable;
    return result;
  }

  Pack._();

  factory Pack.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Pack()..mergeFromBuffer(data, registry);
  factory Pack.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Pack()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Pack',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: Pack.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aInt64(3, _omitFieldNames ? '' : 'amount')
    ..aOS(4, _omitFieldNames ? '' : 'currency')
    ..aInt64(5, _omitFieldNames ? '' : 'credit')
    ..aOS(6, _omitFieldNames ? '' : 'creditCurrency')
    ..aOB(7, _omitFieldNames ? '' : 'userSelectable')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Pack clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Pack copyWith(void Function(Pack) updates) =>
      super.copyWith((message) => updates(message as Pack)) as Pack;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Pack() / Pack.new instead')
  static Pack create() => Pack._();
  static $pb.GeneratedMessage $_createMessage() => Pack._();
  @$core.override
  Pack createEmptyInstance() => Pack._();
  @$core.pragma('dart2js:noInline')
  static Pack getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Pack>(Pack.$_createMessage);
  static Pack? _defaultInstance;

  /// id is the app's name for the pack, as configured.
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

  /// amount is the price, in currency's smallest unit.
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

  /// credit is what the pack credits, in credit_currency.
  @$pb.TagNumber(5)
  $fixnum.Int64 get credit => $_getI64(4);
  @$pb.TagNumber(5)
  set credit($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCredit() => $_has(4);
  @$pb.TagNumber(5)
  void clearCredit() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get creditCurrency => $_getSZ(5);
  @$pb.TagNumber(6)
  set creditCurrency($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCreditCurrency() => $_has(5);
  @$pb.TagNumber(6)
  void clearCreditCurrency() => $_clearField(6);

  /// user_selectable is true when users may buy it themselves.
  @$pb.TagNumber(7)
  $core.bool get userSelectable => $_getBF(6);
  @$pb.TagNumber(7)
  set userSelectable($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasUserSelectable() => $_has(6);
  @$pb.TagNumber(7)
  void clearUserSelectable() => $_clearField(7);
}

class ListPacksRequest extends $pb.GeneratedMessage {
  factory ListPacksRequest() => ListPacksRequest._();

  ListPacksRequest._();

  factory ListPacksRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPacksRequest()..mergeFromBuffer(data, registry);
  factory ListPacksRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPacksRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListPacksRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: ListPacksRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPacksRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPacksRequest copyWith(void Function(ListPacksRequest) updates) =>
      super.copyWith((message) => updates(message as ListPacksRequest)) as ListPacksRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListPacksRequest() / ListPacksRequest.new instead')
  static ListPacksRequest create() => ListPacksRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListPacksRequest._();
  @$core.override
  ListPacksRequest createEmptyInstance() => ListPacksRequest._();
  @$core.pragma('dart2js:noInline')
  static ListPacksRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListPacksRequest>(ListPacksRequest.$_createMessage);
  static ListPacksRequest? _defaultInstance;
}

class ListPacksResponse extends $pb.GeneratedMessage {
  factory ListPacksResponse({
    $core.Iterable<Pack>? packs,
    $core.Iterable<Flow>? flows,
  }) {
    final result = ListPacksResponse._();
    if (packs != null) result.packs.addAll(packs);
    if (flows != null) result.flows.addAll(flows);
    return result;
  }

  ListPacksResponse._();

  factory ListPacksResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPacksResponse()..mergeFromBuffer(data, registry);
  factory ListPacksResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPacksResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListPacksResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: ListPacksResponse.$_createMessage)
    ..pPM<Pack>(1, _omitFieldNames ? '' : 'packs', subBuilder: Pack.$_createMessage)
    ..pc<Flow>(2, _omitFieldNames ? '' : 'flows', $pb.PbFieldType.KE,
        valueOf: Flow.valueOf, enumValues: Flow.values, defaultEnumValue: Flow.FLOW_UNSPECIFIED)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPacksResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPacksResponse copyWith(void Function(ListPacksResponse) updates) =>
      super.copyWith((message) => updates(message as ListPacksResponse)) as ListPacksResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListPacksResponse() / ListPacksResponse.new instead')
  static ListPacksResponse create() => ListPacksResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListPacksResponse._();
  @$core.override
  ListPacksResponse createEmptyInstance() => ListPacksResponse._();
  @$core.pragma('dart2js:noInline')
  static ListPacksResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListPacksResponse>(ListPacksResponse.$_createMessage);
  static ListPacksResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Pack> get packs => $_getList(0);

  /// flows are the flows this till takes payments with.
  @$pb.TagNumber(2)
  $pb.PbList<Flow> get flows => $_getList(1);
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
    $core.String? providerRefundId,
    $fixnum.Int64? credit,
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
    if (providerRefundId != null) result.providerRefundId = providerRefundId;
    if (credit != null) result.credit = credit;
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
    ..aOS(11, _omitFieldNames ? '' : 'providerRefundId')
    ..aInt64(12, _omitFieldNames ? '' : 'credit')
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

  /// provider_refund_id is WeChat Pay's refund_id or Alipay's trade_no,
  /// once the provider accepted the refund. Their refunds' out_refund_no
  /// and out_request_no are the refund's id, but for one made in the
  /// provider's console, which has a number of its own.
  @$pb.TagNumber(11)
  $core.String get providerRefundId => $_getSZ(10);
  @$pb.TagNumber(11)
  set providerRefundId($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasProviderRefundId() => $_has(10);
  @$pb.TagNumber(11)
  void clearProviderRefundId() => $_clearField(11);

  /// credit is what the refund of a pack takes back of the pack's credit,
  /// in the pack's credit_currency: its share of what the pack credited.
  @$pb.TagNumber(12)
  $fixnum.Int64 get credit => $_getI64(11);
  @$pb.TagNumber(12)
  set credit($fixnum.Int64 value) => $_setInt64(11, value);
  @$pb.TagNumber(12)
  $core.bool hasCredit() => $_has(11);
  @$pb.TagNumber(12)
  void clearCredit() => $_clearField(12);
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
    $fixnum.Int64? granted,
    $fixnum.Int64? purchased,
    $fixnum.Int64? expiring,
    $0.Timestamp? nextExpireTime,
  }) {
    final result = Balance._();
    if (customerId != null) result.customerId = customerId;
    if (currency != null) result.currency = currency;
    if (balance != null) result.balance = balance;
    if (available != null) result.available = available;
    if (held != null) result.held = held;
    if (granted != null) result.granted = granted;
    if (purchased != null) result.purchased = purchased;
    if (expiring != null) result.expiring = expiring;
    if (nextExpireTime != null) result.nextExpireTime = nextExpireTime;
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
    ..aInt64(6, _omitFieldNames ? '' : 'granted')
    ..aInt64(7, _omitFieldNames ? '' : 'purchased')
    ..aInt64(8, _omitFieldNames ? '' : 'expiring')
    ..aOM<$0.Timestamp>(9, _omitFieldNames ? '' : 'nextExpireTime',
        subBuilder: $0.Timestamp.$_createMessage)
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

  /// granted and purchased split available: what grants gave, and what
  /// top-ups, packs and purchased grants bought.
  @$pb.TagNumber(6)
  $fixnum.Int64 get granted => $_getI64(5);
  @$pb.TagNumber(6)
  set granted($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasGranted() => $_has(5);
  @$pb.TagNumber(6)
  void clearGranted() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get purchased => $_getI64(6);
  @$pb.TagNumber(7)
  set purchased($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasPurchased() => $_has(6);
  @$pb.TagNumber(7)
  void clearPurchased() => $_clearField(7);

  /// expiring is what of available expires first, at next_expire_time;
  /// zero when nothing expires.
  @$pb.TagNumber(8)
  $fixnum.Int64 get expiring => $_getI64(7);
  @$pb.TagNumber(8)
  set expiring($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasExpiring() => $_has(7);
  @$pb.TagNumber(8)
  void clearExpiring() => $_clearField(8);

  @$pb.TagNumber(9)
  $0.Timestamp get nextExpireTime => $_getN(8);
  @$pb.TagNumber(9)
  set nextExpireTime($0.Timestamp value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasNextExpireTime() => $_has(8);
  @$pb.TagNumber(9)
  void clearNextExpireTime() => $_clearField(9);
  @$pb.TagNumber(9)
  $0.Timestamp ensureNextExpireTime() => $_ensure(8);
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
    $core.String? description,
  }) {
    final result = Entry._();
    if (seq != null) result.seq = seq;
    if (kind != null) result.kind = kind;
    if (amount != null) result.amount = amount;
    if (balance != null) result.balance = balance;
    if (reference != null) result.reference = reference;
    if (createTime != null) result.createTime = createTime;
    if (description != null) result.description = description;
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
    ..aOS(7, _omitFieldNames ? '' : 'description')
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

  /// kind is top_up, refund, grant, spend or expiry.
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

  /// reference is the payment, refund, grant or spend that made it; for an
  /// expiry, the grant that expired.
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

  /// description is the spend's description, the grant's reason or the
  /// pack's name.
  @$pb.TagNumber(7)
  $core.String get description => $_getSZ(6);
  @$pb.TagNumber(7)
  set description($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasDescription() => $_has(6);
  @$pb.TagNumber(7)
  void clearDescription() => $_clearField(7);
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
    $0.Timestamp? expireTime,
    $core.bool? purchased,
  }) {
    final result = GrantCreditRequest._();
    if (customerId != null) result.customerId = customerId;
    if (currency != null) result.currency = currency;
    if (amount != null) result.amount = amount;
    if (idempotencyKey != null) result.idempotencyKey = idempotencyKey;
    if (reason != null) result.reason = reason;
    if (expireTime != null) result.expireTime = expireTime;
    if (purchased != null) result.purchased = purchased;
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
    ..aOM<$0.Timestamp>(6, _omitFieldNames ? '' : 'expireTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOB(7, _omitFieldNames ? '' : 'purchased')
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

  /// expire_time, when set, is when what is left of the grant expires. It
  /// is in the future, within ten years.
  @$pb.TagNumber(6)
  $0.Timestamp get expireTime => $_getN(5);
  @$pb.TagNumber(6)
  set expireTime($0.Timestamp value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasExpireTime() => $_has(5);
  @$pb.TagNumber(6)
  void clearExpireTime() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.Timestamp ensureExpireTime() => $_ensure(5);

  /// purchased marks credit the customer paid for outside till, such as an
  /// opening balance moved from another system: it is used after granted
  /// credit, counts as purchased and never expires. It is posted from the
  /// opening account instead of promotions.
  @$pb.TagNumber(7)
  $core.bool get purchased => $_getBF(6);
  @$pb.TagNumber(7)
  set purchased($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasPurchased() => $_has(6);
  @$pb.TagNumber(7)
  void clearPurchased() => $_clearField(7);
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

class SettleSpendRequest extends $pb.GeneratedMessage {
  factory SettleSpendRequest({
    $core.String? id,
    $fixnum.Int64? amount,
  }) {
    final result = SettleSpendRequest._();
    if (id != null) result.id = id;
    if (amount != null) result.amount = amount;
    return result;
  }

  SettleSpendRequest._();

  factory SettleSpendRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SettleSpendRequest()..mergeFromBuffer(data, registry);
  factory SettleSpendRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SettleSpendRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SettleSpendRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: SettleSpendRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'amount')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SettleSpendRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SettleSpendRequest copyWith(void Function(SettleSpendRequest) updates) =>
      super.copyWith((message) => updates(message as SettleSpendRequest)) as SettleSpendRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SettleSpendRequest() / SettleSpendRequest.new instead')
  static SettleSpendRequest create() => SettleSpendRequest._();
  static $pb.GeneratedMessage $_createMessage() => SettleSpendRequest._();
  @$core.override
  SettleSpendRequest createEmptyInstance() => SettleSpendRequest._();
  @$core.pragma('dart2js:noInline')
  static SettleSpendRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SettleSpendRequest>(SettleSpendRequest.$_createMessage);
  static SettleSpendRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  /// amount is what to take, at most what was held. It is required, and 0
  /// means 0.
  @$pb.TagNumber(2)
  $fixnum.Int64 get amount => $_getI64(1);
  @$pb.TagNumber(2)
  set amount($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAmount() => $_has(1);
  @$pb.TagNumber(2)
  void clearAmount() => $_clearField(2);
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

  /// amount is what to take, at most what was held; zero takes it all, which
  /// SettleSpend does not do.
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
    Provider? provider,
    $core.String? manageUrl,
    $core.String? appStoreOriginalTransactionId,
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
    if (provider != null) result.provider = provider;
    if (manageUrl != null) result.manageUrl = manageUrl;
    if (appStoreOriginalTransactionId != null)
      result.appStoreOriginalTransactionId = appStoreOriginalTransactionId;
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
    ..aE<Provider>(18, _omitFieldNames ? '' : 'provider', enumValues: Provider.values)
    ..aOS(19, _omitFieldNames ? '' : 'manageUrl')
    ..aOS(20, _omitFieldNames ? '' : 'appStoreOriginalTransactionId')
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

  /// provider bills it: Stripe, or the App Store.
  @$pb.TagNumber(18)
  Provider get provider => $_getN(17);
  @$pb.TagNumber(18)
  set provider(Provider value) => $_setField(18, value);
  @$pb.TagNumber(18)
  $core.bool hasProvider() => $_has(17);
  @$pb.TagNumber(18)
  void clearProvider() => $_clearField(18);

  /// manage_url, when set, is the page where the customer cancels, resumes or
  /// changes it, which till cannot do: Apple's, for the App Store.
  @$pb.TagNumber(19)
  $core.String get manageUrl => $_getSZ(18);
  @$pb.TagNumber(19)
  set manageUrl($core.String value) => $_setString(18, value);
  @$pb.TagNumber(19)
  $core.bool hasManageUrl() => $_has(18);
  @$pb.TagNumber(19)
  void clearManageUrl() => $_clearField(19);

  /// app_store_original_transaction_id is Apple's ID of a subscription made
  /// in the App Store.
  @$pb.TagNumber(20)
  $core.String get appStoreOriginalTransactionId => $_getSZ(19);
  @$pb.TagNumber(20)
  set appStoreOriginalTransactionId($core.String value) => $_setString(19, value);
  @$pb.TagNumber(20)
  $core.bool hasAppStoreOriginalTransactionId() => $_has(19);
  @$pb.TagNumber(20)
  void clearAppStoreOriginalTransactionId() => $_clearField(20);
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
    $core.String? appStoreTransactionId,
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
    if (appStoreTransactionId != null) result.appStoreTransactionId = appStoreTransactionId;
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
    ..aOS(16, _omitFieldNames ? '' : 'appStoreTransactionId')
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

  /// app_store_transaction_id is the transaction with which the App Store
  /// charged the period, for a subscription made there.
  @$pb.TagNumber(16)
  $core.String get appStoreTransactionId => $_getSZ(15);
  @$pb.TagNumber(16)
  set appStoreTransactionId($core.String value) => $_setString(15, value);
  @$pb.TagNumber(16)
  $core.bool hasAppStoreTransactionId() => $_has(15);
  @$pb.TagNumber(16)
  void clearAppStoreTransactionId() => $_clearField(16);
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

class GetAppStoreAccountRequest extends $pb.GeneratedMessage {
  factory GetAppStoreAccountRequest({
    $core.String? customerId,
  }) {
    final result = GetAppStoreAccountRequest._();
    if (customerId != null) result.customerId = customerId;
    return result;
  }

  GetAppStoreAccountRequest._();

  factory GetAppStoreAccountRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetAppStoreAccountRequest()..mergeFromBuffer(data, registry);
  factory GetAppStoreAccountRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetAppStoreAccountRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetAppStoreAccountRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: GetAppStoreAccountRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'customerId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetAppStoreAccountRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetAppStoreAccountRequest copyWith(void Function(GetAppStoreAccountRequest) updates) =>
      super.copyWith((message) => updates(message as GetAppStoreAccountRequest))
          as GetAppStoreAccountRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetAppStoreAccountRequest() / GetAppStoreAccountRequest.new instead')
  static GetAppStoreAccountRequest create() => GetAppStoreAccountRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetAppStoreAccountRequest._();
  @$core.override
  GetAppStoreAccountRequest createEmptyInstance() => GetAppStoreAccountRequest._();
  @$core.pragma('dart2js:noInline')
  static GetAppStoreAccountRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GetAppStoreAccountRequest>(
          GetAppStoreAccountRequest.$_createMessage);
  static GetAppStoreAccountRequest? _defaultInstance;

  /// customer_id is the customer who buys. A user leaves it empty.
  @$pb.TagNumber(1)
  $core.String get customerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set customerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCustomerId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCustomerId() => $_clearField(1);
}

class AppStoreAccount extends $pb.GeneratedMessage {
  factory AppStoreAccount({
    $core.String? appAccountToken,
    $core.Iterable<AppStoreProduct>? products,
    $core.String? openSubscriptionId,
    AppStoreEnvironment? environment,
  }) {
    final result = AppStoreAccount._();
    if (appAccountToken != null) result.appAccountToken = appAccountToken;
    if (products != null) result.products.addAll(products);
    if (openSubscriptionId != null) result.openSubscriptionId = openSubscriptionId;
    if (environment != null) result.environment = environment;
    return result;
  }

  AppStoreAccount._();

  factory AppStoreAccount.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AppStoreAccount()..mergeFromBuffer(data, registry);
  factory AppStoreAccount.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AppStoreAccount()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'AppStoreAccount',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: AppStoreAccount.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'appAccountToken')
    ..pPM<AppStoreProduct>(2, _omitFieldNames ? '' : 'products',
        subBuilder: AppStoreProduct.$_createMessage)
    ..aOS(3, _omitFieldNames ? '' : 'openSubscriptionId')
    ..aE<AppStoreEnvironment>(4, _omitFieldNames ? '' : 'environment',
        enumValues: AppStoreEnvironment.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AppStoreAccount clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AppStoreAccount copyWith(void Function(AppStoreAccount) updates) =>
      super.copyWith((message) => updates(message as AppStoreAccount)) as AppStoreAccount;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AppStoreAccount() / AppStoreAccount.new instead')
  static AppStoreAccount create() => AppStoreAccount._();
  static $pb.GeneratedMessage $_createMessage() => AppStoreAccount._();
  @$core.override
  AppStoreAccount createEmptyInstance() => AppStoreAccount._();
  @$core.pragma('dart2js:noInline')
  static AppStoreAccount getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AppStoreAccount>(AppStoreAccount.$_createMessage);
  static AppStoreAccount? _defaultInstance;

  /// app_account_token is the UUID to give every purchase of the customer:
  /// Product.PurchaseOption.appAccountToken. till knows whose a transaction is
  /// by it, and refuses one without.
  @$pb.TagNumber(1)
  $core.String get appAccountToken => $_getSZ(0);
  @$pb.TagNumber(1)
  set appAccountToken($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAppAccountToken() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppAccountToken() => $_clearField(1);

  /// products are those the app sells through till, to ask StoreKit for:
  /// StoreKit has their prices in the customer's storefront.
  @$pb.TagNumber(2)
  $pb.PbList<AppStoreProduct> get products => $_getList(1);

  /// open_subscription_id is the customer's subscription that has not ended,
  /// whoever bills it. While it is set, sell no subscription, unless it is the
  /// App Store's own, which StoreKit changes: till would refuse a second one
  /// that the customer has paid.
  @$pb.TagNumber(3)
  $core.String get openSubscriptionId => $_getSZ(2);
  @$pb.TagNumber(3)
  set openSubscriptionId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOpenSubscriptionId() => $_has(2);
  @$pb.TagNumber(3)
  void clearOpenSubscriptionId() => $_clearField(3);

  /// environment is the one till takes purchases of. Do not sell when the
  /// app's AppTransaction is of the other.
  @$pb.TagNumber(4)
  AppStoreEnvironment get environment => $_getN(3);
  @$pb.TagNumber(4)
  set environment(AppStoreEnvironment value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasEnvironment() => $_has(3);
  @$pb.TagNumber(4)
  void clearEnvironment() => $_clearField(4);
}

/// AppStoreProduct is a product in App Store Connect that sells a credit pack
/// or a plan.
class AppStoreProduct extends $pb.GeneratedMessage {
  factory AppStoreProduct({
    $core.String? productId,
    $core.String? pack,
    $fixnum.Int64? credit,
    $core.String? creditCurrency,
    $core.String? planId,
    $core.String? name,
  }) {
    final result = AppStoreProduct._();
    if (productId != null) result.productId = productId;
    if (pack != null) result.pack = pack;
    if (credit != null) result.credit = credit;
    if (creditCurrency != null) result.creditCurrency = creditCurrency;
    if (planId != null) result.planId = planId;
    if (name != null) result.name = name;
    return result;
  }

  AppStoreProduct._();

  factory AppStoreProduct.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AppStoreProduct()..mergeFromBuffer(data, registry);
  factory AppStoreProduct.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AppStoreProduct()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'AppStoreProduct',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: AppStoreProduct.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'productId')
    ..aOS(2, _omitFieldNames ? '' : 'pack')
    ..aInt64(3, _omitFieldNames ? '' : 'credit')
    ..aOS(4, _omitFieldNames ? '' : 'creditCurrency')
    ..aOS(5, _omitFieldNames ? '' : 'planId')
    ..aOS(6, _omitFieldNames ? '' : 'name')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AppStoreProduct clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AppStoreProduct copyWith(void Function(AppStoreProduct) updates) =>
      super.copyWith((message) => updates(message as AppStoreProduct)) as AppStoreProduct;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AppStoreProduct() / AppStoreProduct.new instead')
  static AppStoreProduct create() => AppStoreProduct._();
  static $pb.GeneratedMessage $_createMessage() => AppStoreProduct._();
  @$core.override
  AppStoreProduct createEmptyInstance() => AppStoreProduct._();
  @$core.pragma('dart2js:noInline')
  static AppStoreProduct getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AppStoreProduct>(AppStoreProduct.$_createMessage);
  static AppStoreProduct? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get productId => $_getSZ(0);
  @$pb.TagNumber(1)
  set productId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProductId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProductId() => $_clearField(1);

  /// pack is the credit pack it sells, which credits credit in
  /// credit_currency for each one bought.
  @$pb.TagNumber(2)
  $core.String get pack => $_getSZ(1);
  @$pb.TagNumber(2)
  set pack($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPack() => $_has(1);
  @$pb.TagNumber(2)
  void clearPack() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get credit => $_getI64(2);
  @$pb.TagNumber(3)
  set credit($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCredit() => $_has(2);
  @$pb.TagNumber(3)
  void clearCredit() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get creditCurrency => $_getSZ(3);
  @$pb.TagNumber(4)
  set creditCurrency($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCreditCurrency() => $_has(3);
  @$pb.TagNumber(4)
  void clearCreditCurrency() => $_clearField(4);

  /// plan_id is the plan it sells, for a subscription.
  @$pb.TagNumber(5)
  $core.String get planId => $_getSZ(4);
  @$pb.TagNumber(5)
  set planId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasPlanId() => $_has(4);
  @$pb.TagNumber(5)
  void clearPlanId() => $_clearField(5);

  /// name is the pack's or the plan's.
  @$pb.TagNumber(6)
  $core.String get name => $_getSZ(5);
  @$pb.TagNumber(6)
  set name($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasName() => $_has(5);
  @$pb.TagNumber(6)
  void clearName() => $_clearField(6);
}

class SubmitAppStoreTransactionRequest extends $pb.GeneratedMessage {
  factory SubmitAppStoreTransactionRequest({
    $core.String? customerId,
    $core.String? signedTransaction,
  }) {
    final result = SubmitAppStoreTransactionRequest._();
    if (customerId != null) result.customerId = customerId;
    if (signedTransaction != null) result.signedTransaction = signedTransaction;
    return result;
  }

  SubmitAppStoreTransactionRequest._();

  factory SubmitAppStoreTransactionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubmitAppStoreTransactionRequest()..mergeFromBuffer(data, registry);
  factory SubmitAppStoreTransactionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubmitAppStoreTransactionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SubmitAppStoreTransactionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: SubmitAppStoreTransactionRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'customerId')
    ..aOS(2, _omitFieldNames ? '' : 'signedTransaction')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubmitAppStoreTransactionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubmitAppStoreTransactionRequest copyWith(
          void Function(SubmitAppStoreTransactionRequest) updates) =>
      super.copyWith((message) => updates(message as SubmitAppStoreTransactionRequest))
          as SubmitAppStoreTransactionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SubmitAppStoreTransactionRequest() / SubmitAppStoreTransactionRequest.new instead')
  static SubmitAppStoreTransactionRequest create() => SubmitAppStoreTransactionRequest._();
  static $pb.GeneratedMessage $_createMessage() => SubmitAppStoreTransactionRequest._();
  @$core.override
  SubmitAppStoreTransactionRequest createEmptyInstance() => SubmitAppStoreTransactionRequest._();
  @$core.pragma('dart2js:noInline')
  static SubmitAppStoreTransactionRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SubmitAppStoreTransactionRequest>(
          SubmitAppStoreTransactionRequest.$_createMessage);
  static SubmitAppStoreTransactionRequest? _defaultInstance;

  /// customer_id is the customer who bought. A user leaves it empty.
  @$pb.TagNumber(1)
  $core.String get customerId => $_getSZ(0);
  @$pb.TagNumber(1)
  set customerId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCustomerId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCustomerId() => $_clearField(1);

  /// signed_transaction is the jwsRepresentation of the StoreKit
  /// VerificationResult<Transaction>.
  @$pb.TagNumber(2)
  $core.String get signedTransaction => $_getSZ(1);
  @$pb.TagNumber(2)
  set signedTransaction($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSignedTransaction() => $_has(1);
  @$pb.TagNumber(2)
  void clearSignedTransaction() => $_clearField(2);
}

/// SubmitAppStoreTransactionResponse has what the transaction bought. Finish
/// the transaction once it is here.
class SubmitAppStoreTransactionResponse extends $pb.GeneratedMessage {
  factory SubmitAppStoreTransactionResponse({
    Payment? payment,
    Subscription? subscription,
  }) {
    final result = SubmitAppStoreTransactionResponse._();
    if (payment != null) result.payment = payment;
    if (subscription != null) result.subscription = subscription;
    return result;
  }

  SubmitAppStoreTransactionResponse._();

  factory SubmitAppStoreTransactionResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubmitAppStoreTransactionResponse()..mergeFromBuffer(data, registry);
  factory SubmitAppStoreTransactionResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubmitAppStoreTransactionResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SubmitAppStoreTransactionResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'till.payment.v1'),
      createEmptyInstance: SubmitAppStoreTransactionResponse.$_createMessage)
    ..aOM<Payment>(1, _omitFieldNames ? '' : 'payment', subBuilder: Payment.$_createMessage)
    ..aOM<Subscription>(2, _omitFieldNames ? '' : 'subscription',
        subBuilder: Subscription.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubmitAppStoreTransactionResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubmitAppStoreTransactionResponse copyWith(
          void Function(SubmitAppStoreTransactionResponse) updates) =>
      super.copyWith((message) => updates(message as SubmitAppStoreTransactionResponse))
          as SubmitAppStoreTransactionResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SubmitAppStoreTransactionResponse() / SubmitAppStoreTransactionResponse.new instead')
  static SubmitAppStoreTransactionResponse create() => SubmitAppStoreTransactionResponse._();
  static $pb.GeneratedMessage $_createMessage() => SubmitAppStoreTransactionResponse._();
  @$core.override
  SubmitAppStoreTransactionResponse createEmptyInstance() => SubmitAppStoreTransactionResponse._();
  @$core.pragma('dart2js:noInline')
  static SubmitAppStoreTransactionResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SubmitAppStoreTransactionResponse>(
          SubmitAppStoreTransactionResponse.$_createMessage);
  static SubmitAppStoreTransactionResponse? _defaultInstance;

  /// payment is set for a credit pack. Its amount_refunded says what Apple
  /// gave back since.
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

  /// subscription is set for a subscription, as it stands now.
  @$pb.TagNumber(2)
  Subscription get subscription => $_getN(1);
  @$pb.TagNumber(2)
  set subscription(Subscription value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasSubscription() => $_has(1);
  @$pb.TagNumber(2)
  void clearSubscription() => $_clearField(2);
  @$pb.TagNumber(2)
  Subscription ensureSubscription() => $_ensure(1);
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

/// PaymentService takes payments through Stripe, Alipay and WeChat Pay for
/// the apps till serves. Which providers a till takes depends on its
/// configuration: a flow of a provider it is not configured with fails with
/// TILL_UNSUPPORTED.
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
  /// pay: a PaymentIntent's client_secret for Stripe Elements, the URL of a
  /// Stripe Checkout page, the redirect_url of Alipay's cashier or WeChat
  /// Pay's H5 page, the code_url of WeChat Pay's Native QR code, or the
  /// jsapi parameters of WeChat Pay's JSAPI. Creating a payment again with
  /// the same idempotency_key returns the first one, with what to pay with
  /// made afresh when the provider's lasts a short time.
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

  /// ListPacks lists the credit packs of the caller's app, and the flows
  /// this till takes. Users see the packs they may buy themselves.
  $async.Future<ListPacksResponse> listPacks($pb.ClientContext? ctx, ListPacksRequest request) =>
      _client.invoke<ListPacksResponse>(
          ctx, 'PaymentService', 'ListPacks', request, ListPacksResponse());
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
  /// goodwill gesture, which may expire; or, with purchased, credit the
  /// customer paid for outside till, such as a balance carried over from
  /// another system. Only an app's backend grants.
  $async.Future<Balance> grantCredit($pb.ClientContext? ctx, GrantCreditRequest request) =>
      _client.invoke<Balance>(ctx, 'CreditService', 'GrantCredit', request, Balance());

  /// SpendCredit takes credit, at once or, with hold, by reserving it until
  /// CaptureSpend or ReleaseSpend. It fails with TILL_INSUFFICIENT_CREDIT
  /// when less is available. Only an app's backend spends. Spending again
  /// with the same id returns the first spend. Credit is used in a fixed
  /// order: what expires first, then granted credit, then purchased
  /// credit, each oldest first.
  $async.Future<Spend> spendCredit($pb.ClientContext? ctx, SpendCreditRequest request) =>
      _client.invoke<Spend>(ctx, 'CreditService', 'SpendCredit', request, Spend());

  /// GetSpend returns a spend.
  $async.Future<Spend> getSpend($pb.ClientContext? ctx, GetSpendRequest request) =>
      _client.invoke<Spend>(ctx, 'CreditService', 'GetSpend', request, Spend());

  /// SettleSpend ends a held spend by what was used: it takes the amount and
  /// returns the rest, and for an amount of 0 returns it all.
  $async.Future<Spend> settleSpend($pb.ClientContext? ctx, SettleSpendRequest request) =>
      _client.invoke<Spend>(ctx, 'CreditService', 'SettleSpend', request, Spend());

  /// CaptureSpend takes all or part of a held spend and returns the rest. An
  /// amount of 0 takes it all: where the amount may turn out to be 0, call
  /// SettleSpend instead.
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
/// A till without Stripe fails every call that needs it with
/// TILL_UNSUPPORTED. Subscriptions that customers make in Apple's App Store,
/// with AppStoreService, are listed here with the others; only the customer
/// changes, cancels and resumes them, at their manage_url, and the calls that
/// would fail with TILL_APP_STORE_MANAGED.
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

/// AppStoreService takes the purchases that customers make with StoreKit in
/// an iOS or macOS app: credit packs and subscriptions. Apple takes the money.
/// Before it buys, the app reads the customer's account token and gives it to
/// StoreKit; after, it hands the signed transaction to till, which reads it
/// from Apple, credits the pack or records the subscription, once, and then
/// finishes the transaction. An app that did not get to it is no loss: Apple
/// also notifies till. A till or an app without the App Store fails every call
/// with TILL_UNSUPPORTED.
class AppStoreServiceApi {
  final $pb.RpcClient _client;

  AppStoreServiceApi(this._client);

  /// GetAppStoreAccount returns the app account token of a customer, which is
  /// theirs for good, and the products that they may buy.
  $async.Future<AppStoreAccount> getAppStoreAccount(
          $pb.ClientContext? ctx, GetAppStoreAccountRequest request) =>
      _client.invoke<AppStoreAccount>(
          ctx, 'AppStoreService', 'GetAppStoreAccount', request, AppStoreAccount());

  /// SubmitAppStoreTransaction hands in a transaction that StoreKit gave the
  /// app. Handing one in again, or after Apple told till of it, returns the
  /// same payment or subscription. One bought with another customer's token
  /// fails with TILL_FORBIDDEN: do not finish it, it is theirs.
  $async.Future<SubmitAppStoreTransactionResponse> submitAppStoreTransaction(
          $pb.ClientContext? ctx, SubmitAppStoreTransactionRequest request) =>
      _client.invoke<SubmitAppStoreTransactionResponse>(ctx, 'AppStoreService',
          'SubmitAppStoreTransaction', request, SubmitAppStoreTransactionResponse());
}

const $core.bool _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
