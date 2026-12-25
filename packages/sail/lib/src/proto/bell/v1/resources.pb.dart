// This is a generated file - do not edit.
//
// Generated from bell/v1/resources.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;
import 'package:protobuf/well_known_types/google/protobuf/timestamp.pb.dart' as $0;

import 'resources.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'resources.pbenum.dart';

/// Recipient is whom a notification is for: a ward user, whose addresses,
/// devices, inbox and preferences bell looks up, or a bare address, which
/// reaches only its own channel: email, SMS or one of the chat channels.
///
/// ward knows no WeCom, DingTalk or Feishu IDs, so these channels reach only
/// whom the fields below name. For each, name a person or a group, not both.
/// The preferences and quiet hours of user_id, when it is set, apply to these
/// channels too.
class Recipient extends $pb.GeneratedMessage {
  factory Recipient({
    $core.String? userId,
    $core.String? email,
    $core.String? phone,
    $core.String? wecomUserId,
    $core.String? dingtalkUserId,
    $core.String? feishuOpenId,
    $core.String? wechatOpenid,
    $core.String? wecomGroup,
    $core.String? dingtalkGroup,
    $core.String? feishuGroup,
  }) {
    final result = Recipient._();
    if (userId != null) result.userId = userId;
    if (email != null) result.email = email;
    if (phone != null) result.phone = phone;
    if (wecomUserId != null) result.wecomUserId = wecomUserId;
    if (dingtalkUserId != null) result.dingtalkUserId = dingtalkUserId;
    if (feishuOpenId != null) result.feishuOpenId = feishuOpenId;
    if (wechatOpenid != null) result.wechatOpenid = wechatOpenid;
    if (wecomGroup != null) result.wecomGroup = wecomGroup;
    if (dingtalkGroup != null) result.dingtalkGroup = dingtalkGroup;
    if (feishuGroup != null) result.feishuGroup = feishuGroup;
    return result;
  }

  Recipient._();

  factory Recipient.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Recipient()..mergeFromBuffer(data, registry);
  factory Recipient.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Recipient()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Recipient',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: Recipient.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'userId')
    ..aOS(2, _omitFieldNames ? '' : 'email')
    ..aOS(3, _omitFieldNames ? '' : 'phone')
    ..aOS(4, _omitFieldNames ? '' : 'wecomUserId')
    ..aOS(5, _omitFieldNames ? '' : 'dingtalkUserId')
    ..aOS(6, _omitFieldNames ? '' : 'feishuOpenId')
    ..aOS(7, _omitFieldNames ? '' : 'wechatOpenid')
    ..aOS(8, _omitFieldNames ? '' : 'wecomGroup')
    ..aOS(9, _omitFieldNames ? '' : 'dingtalkGroup')
    ..aOS(10, _omitFieldNames ? '' : 'feishuGroup')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Recipient clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Recipient copyWith(void Function(Recipient) updates) =>
      super.copyWith((message) => updates(message as Recipient)) as Recipient;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Recipient() / Recipient.new instead')
  static Recipient create() => Recipient._();
  static $pb.GeneratedMessage $_createMessage() => Recipient._();
  @$core.override
  Recipient createEmptyInstance() => Recipient._();
  @$core.pragma('dart2js:noInline')
  static Recipient getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Recipient>(Recipient.$_createMessage);
  static Recipient? _defaultInstance;

  /// The ward user ID.
  @$pb.TagNumber(1)
  $core.String get userId => $_getSZ(0);
  @$pb.TagNumber(1)
  set userId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUserId() => $_has(0);
  @$pb.TagNumber(1)
  void clearUserId() => $_clearField(1);

  /// An email address, used in place of the user's.
  @$pb.TagNumber(2)
  $core.String get email => $_getSZ(1);
  @$pb.TagNumber(2)
  set email($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEmail() => $_has(1);
  @$pb.TagNumber(2)
  void clearEmail() => $_clearField(2);

  /// A phone number in E.164 form, such as +8613800138000, used in place of
  /// the user's.
  @$pb.TagNumber(3)
  $core.String get phone => $_getSZ(2);
  @$pb.TagNumber(3)
  set phone($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPhone() => $_has(2);
  @$pb.TagNumber(3)
  void clearPhone() => $_clearField(3);

  /// The person's user ID (userid) in the company's WeCom.
  @$pb.TagNumber(4)
  $core.String get wecomUserId => $_getSZ(3);
  @$pb.TagNumber(4)
  set wecomUserId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasWecomUserId() => $_has(3);
  @$pb.TagNumber(4)
  void clearWecomUserId() => $_clearField(4);

  /// The person's user ID (userId, once staffId) in the company's DingTalk.
  @$pb.TagNumber(5)
  $core.String get dingtalkUserId => $_getSZ(4);
  @$pb.TagNumber(5)
  set dingtalkUserId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDingtalkUserId() => $_has(4);
  @$pb.TagNumber(5)
  void clearDingtalkUserId() => $_clearField(5);

  /// The person's open_id (ou_...) for the app's Feishu or Lark app.
  @$pb.TagNumber(6)
  $core.String get feishuOpenId => $_getSZ(5);
  @$pb.TagNumber(6)
  set feishuOpenId($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasFeishuOpenId() => $_has(5);
  @$pb.TagNumber(6)
  void clearFeishuOpenId() => $_clearField(6);

  /// The follower's openid for the app's WeChat Official Account, used in
  /// place of the one that ward has of a user who signed in with that
  /// account.
  @$pb.TagNumber(7)
  $core.String get wechatOpenid => $_getSZ(6);
  @$pb.TagNumber(7)
  set wechatOpenid($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasWechatOpenid() => $_has(6);
  @$pb.TagNumber(7)
  void clearWechatOpenid() => $_clearField(7);

  /// The name of a WeCom group robot that the app has set up, for a
  /// message to its group.
  @$pb.TagNumber(8)
  $core.String get wecomGroup => $_getSZ(7);
  @$pb.TagNumber(8)
  set wecomGroup($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasWecomGroup() => $_has(7);
  @$pb.TagNumber(8)
  void clearWecomGroup() => $_clearField(8);

  /// The name of a DingTalk group robot that the app has set up.
  @$pb.TagNumber(9)
  $core.String get dingtalkGroup => $_getSZ(8);
  @$pb.TagNumber(9)
  set dingtalkGroup($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasDingtalkGroup() => $_has(8);
  @$pb.TagNumber(9)
  void clearDingtalkGroup() => $_clearField(9);

  /// The name of a Feishu or Lark group robot that the app has set up.
  @$pb.TagNumber(10)
  $core.String get feishuGroup => $_getSZ(9);
  @$pb.TagNumber(10)
  set feishuGroup($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasFeishuGroup() => $_has(9);
  @$pb.TagNumber(10)
  void clearFeishuGroup() => $_clearField(10);
}

/// Notification is something an app's backend asked bell to tell someone.
class Notification extends $pb.GeneratedMessage {
  factory Notification({
    $core.String? id,
    Recipient? recipient,
    $core.String? template,
    $core.String? category,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? data,
    $core.String? locale,
    $core.String? idempotencyKey,
    NotificationState? state,
    $0.Timestamp? createTime,
    $0.Timestamp? expireTime,
    $core.Iterable<Delivery>? deliveries,
    $core.int? templateVersion,
  }) {
    final result = Notification._();
    if (id != null) result.id = id;
    if (recipient != null) result.recipient = recipient;
    if (template != null) result.template = template;
    if (category != null) result.category = category;
    if (data != null) result.data.addEntries(data);
    if (locale != null) result.locale = locale;
    if (idempotencyKey != null) result.idempotencyKey = idempotencyKey;
    if (state != null) result.state = state;
    if (createTime != null) result.createTime = createTime;
    if (expireTime != null) result.expireTime = expireTime;
    if (deliveries != null) result.deliveries.addAll(deliveries);
    if (templateVersion != null) result.templateVersion = templateVersion;
    return result;
  }

  Notification._();

  factory Notification.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Notification()..mergeFromBuffer(data, registry);
  factory Notification.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Notification()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Notification',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: Notification.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOM<Recipient>(2, _omitFieldNames ? '' : 'recipient', subBuilder: Recipient.$_createMessage)
    ..aOS(3, _omitFieldNames ? '' : 'template')
    ..aOS(4, _omitFieldNames ? '' : 'category')
    ..m<$core.String, $core.String>(5, _omitFieldNames ? '' : 'data',
        entryClassName: 'Notification.DataEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('bell.v1'))
    ..aOS(6, _omitFieldNames ? '' : 'locale')
    ..aOS(7, _omitFieldNames ? '' : 'idempotencyKey')
    ..aE<NotificationState>(8, _omitFieldNames ? '' : 'state', enumValues: NotificationState.values)
    ..aOM<$0.Timestamp>(9, _omitFieldNames ? '' : 'createTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOM<$0.Timestamp>(10, _omitFieldNames ? '' : 'expireTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..pPM<Delivery>(11, _omitFieldNames ? '' : 'deliveries', subBuilder: Delivery.$_createMessage)
    ..aI(12, _omitFieldNames ? '' : 'templateVersion')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Notification clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Notification copyWith(void Function(Notification) updates) =>
      super.copyWith((message) => updates(message as Notification)) as Notification;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Notification() / Notification.new instead')
  static Notification create() => Notification._();
  static $pb.GeneratedMessage $_createMessage() => Notification._();
  @$core.override
  Notification createEmptyInstance() => Notification._();
  @$core.pragma('dart2js:noInline')
  static Notification getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Notification>(Notification.$_createMessage);
  static Notification? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  Recipient get recipient => $_getN(1);
  @$pb.TagNumber(2)
  set recipient(Recipient value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasRecipient() => $_has(1);
  @$pb.TagNumber(2)
  void clearRecipient() => $_clearField(2);
  @$pb.TagNumber(2)
  Recipient ensureRecipient() => $_ensure(1);

  /// The template that words it, and the template's category.
  @$pb.TagNumber(3)
  $core.String get template => $_getSZ(2);
  @$pb.TagNumber(3)
  set template($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTemplate() => $_has(2);
  @$pb.TagNumber(3)
  void clearTemplate() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get category => $_getSZ(3);
  @$pb.TagNumber(4)
  set category($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCategory() => $_has(3);
  @$pb.TagNumber(4)
  void clearCategory() => $_clearField(4);

  /// The values of the template's placeholders.
  @$pb.TagNumber(5)
  $pb.PbMap<$core.String, $core.String> get data => $_getMap(4);

  /// The locale it is worded in, once planned.
  @$pb.TagNumber(6)
  $core.String get locale => $_getSZ(5);
  @$pb.TagNumber(6)
  set locale($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasLocale() => $_has(5);
  @$pb.TagNumber(6)
  void clearLocale() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get idempotencyKey => $_getSZ(6);
  @$pb.TagNumber(7)
  set idempotencyKey($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasIdempotencyKey() => $_has(6);
  @$pb.TagNumber(7)
  void clearIdempotencyKey() => $_clearField(7);

  @$pb.TagNumber(8)
  NotificationState get state => $_getN(7);
  @$pb.TagNumber(8)
  set state(NotificationState value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasState() => $_has(7);
  @$pb.TagNumber(8)
  void clearState() => $_clearField(8);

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

  /// After this time nothing more of it is sent. Unset is never.
  @$pb.TagNumber(10)
  $0.Timestamp get expireTime => $_getN(9);
  @$pb.TagNumber(10)
  set expireTime($0.Timestamp value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasExpireTime() => $_has(9);
  @$pb.TagNumber(10)
  void clearExpireTime() => $_clearField(10);
  @$pb.TagNumber(10)
  $0.Timestamp ensureExpireTime() => $_ensure(9);

  /// One per channel, in the order they were planned, fallbacks last.
  @$pb.TagNumber(11)
  $pb.PbList<Delivery> get deliveries => $_getList(10);

  /// The published version of the app's template in the database that words
  /// it, chosen when it was accepted. 0 is the template that comes with
  /// bell.
  @$pb.TagNumber(12)
  $core.int get templateVersion => $_getIZ(11);
  @$pb.TagNumber(12)
  set templateVersion($core.int value) => $_setSignedInt32(11, value);
  @$pb.TagNumber(12)
  $core.bool hasTemplateVersion() => $_has(11);
  @$pb.TagNumber(12)
  void clearTemplateVersion() => $_clearField(12);
}

/// Delivery is a notification on one channel.
class Delivery extends $pb.GeneratedMessage {
  factory Delivery({
    $core.String? id,
    Channel? channel,
    DeliveryState? state,
    $core.String? address,
    $core.String? reason,
    $core.String? error,
    $core.int? attempts,
    $core.String? providerId,
    $core.String? fallbackOf,
    $0.Timestamp? createTime,
    $0.Timestamp? updateTime,
    $0.Timestamp? deliverTime,
    $core.String? resendOf,
  }) {
    final result = Delivery._();
    if (id != null) result.id = id;
    if (channel != null) result.channel = channel;
    if (state != null) result.state = state;
    if (address != null) result.address = address;
    if (reason != null) result.reason = reason;
    if (error != null) result.error = error;
    if (attempts != null) result.attempts = attempts;
    if (providerId != null) result.providerId = providerId;
    if (fallbackOf != null) result.fallbackOf = fallbackOf;
    if (createTime != null) result.createTime = createTime;
    if (updateTime != null) result.updateTime = updateTime;
    if (deliverTime != null) result.deliverTime = deliverTime;
    if (resendOf != null) result.resendOf = resendOf;
    return result;
  }

  Delivery._();

  factory Delivery.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Delivery()..mergeFromBuffer(data, registry);
  factory Delivery.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Delivery()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Delivery',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: Delivery.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aE<Channel>(2, _omitFieldNames ? '' : 'channel', enumValues: Channel.values)
    ..aE<DeliveryState>(3, _omitFieldNames ? '' : 'state', enumValues: DeliveryState.values)
    ..aOS(4, _omitFieldNames ? '' : 'address')
    ..aOS(5, _omitFieldNames ? '' : 'reason')
    ..aOS(6, _omitFieldNames ? '' : 'error')
    ..aI(7, _omitFieldNames ? '' : 'attempts')
    ..aOS(8, _omitFieldNames ? '' : 'providerId')
    ..aOS(9, _omitFieldNames ? '' : 'fallbackOf')
    ..aOM<$0.Timestamp>(10, _omitFieldNames ? '' : 'createTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOM<$0.Timestamp>(11, _omitFieldNames ? '' : 'updateTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOM<$0.Timestamp>(12, _omitFieldNames ? '' : 'deliverTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOS(13, _omitFieldNames ? '' : 'resendOf')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Delivery clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Delivery copyWith(void Function(Delivery) updates) =>
      super.copyWith((message) => updates(message as Delivery)) as Delivery;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Delivery() / Delivery.new instead')
  static Delivery create() => Delivery._();
  static $pb.GeneratedMessage $_createMessage() => Delivery._();
  @$core.override
  Delivery createEmptyInstance() => Delivery._();
  @$core.pragma('dart2js:noInline')
  static Delivery getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Delivery>(Delivery.$_createMessage);
  static Delivery? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  Channel get channel => $_getN(1);
  @$pb.TagNumber(2)
  set channel(Channel value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasChannel() => $_has(1);
  @$pb.TagNumber(2)
  void clearChannel() => $_clearField(2);

  @$pb.TagNumber(3)
  DeliveryState get state => $_getN(2);
  @$pb.TagNumber(3)
  set state(DeliveryState value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasState() => $_has(2);
  @$pb.TagNumber(3)
  void clearState() => $_clearField(3);

  /// Where it goes, partly masked: a***@example.com, +86*******8000. A group
  /// is group: and its robot's name. Empty for push, inbox and webhook.
  @$pb.TagNumber(4)
  $core.String get address => $_getSZ(3);
  @$pb.TagNumber(4)
  set address($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAddress() => $_has(3);
  @$pb.TagNumber(4)
  void clearAddress() => $_clearField(4);

  /// Why it was skipped or failed, as a lower-case word: opted_out,
  /// no_address, no_devices, not_configured, unknown_user,
  /// country_not_allowed, not_allowed, undelivered, rate_limited, expired,
  /// refused or error.
  @$pb.TagNumber(5)
  $core.String get reason => $_getSZ(4);
  @$pb.TagNumber(5)
  set reason($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasReason() => $_has(4);
  @$pb.TagNumber(5)
  void clearReason() => $_clearField(5);

  /// The last error, when it failed.
  @$pb.TagNumber(6)
  $core.String get error => $_getSZ(5);
  @$pb.TagNumber(6)
  set error($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasError() => $_has(5);
  @$pb.TagNumber(6)
  void clearError() => $_clearField(6);

  /// How many times it was tried.
  @$pb.TagNumber(7)
  $core.int get attempts => $_getIZ(6);
  @$pb.TagNumber(7)
  set attempts($core.int value) => $_setSignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasAttempts() => $_has(6);
  @$pb.TagNumber(7)
  void clearAttempts() => $_clearField(7);

  /// The ID that the provider gave the message, when it gave one.
  @$pb.TagNumber(8)
  $core.String get providerId => $_getSZ(7);
  @$pb.TagNumber(8)
  set providerId($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasProviderId() => $_has(7);
  @$pb.TagNumber(8)
  void clearProviderId() => $_clearField(8);

  /// The delivery this one stands in for, when it is a fallback.
  @$pb.TagNumber(9)
  $core.String get fallbackOf => $_getSZ(8);
  @$pb.TagNumber(9)
  set fallbackOf($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasFallbackOf() => $_has(8);
  @$pb.TagNumber(9)
  void clearFallbackOf() => $_clearField(9);

  @$pb.TagNumber(10)
  $0.Timestamp get createTime => $_getN(9);
  @$pb.TagNumber(10)
  set createTime($0.Timestamp value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasCreateTime() => $_has(9);
  @$pb.TagNumber(10)
  void clearCreateTime() => $_clearField(10);
  @$pb.TagNumber(10)
  $0.Timestamp ensureCreateTime() => $_ensure(9);

  @$pb.TagNumber(11)
  $0.Timestamp get updateTime => $_getN(10);
  @$pb.TagNumber(11)
  set updateTime($0.Timestamp value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasUpdateTime() => $_has(10);
  @$pb.TagNumber(11)
  void clearUpdateTime() => $_clearField(11);
  @$pb.TagNumber(11)
  $0.Timestamp ensureUpdateTime() => $_ensure(10);

  /// When it waits for the end of the user's quiet hours, the time it is due.
  @$pb.TagNumber(12)
  $0.Timestamp get deliverTime => $_getN(11);
  @$pb.TagNumber(12)
  set deliverTime($0.Timestamp value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasDeliverTime() => $_has(11);
  @$pb.TagNumber(12)
  void clearDeliverTime() => $_clearField(12);
  @$pb.TagNumber(12)
  $0.Timestamp ensureDeliverTime() => $_ensure(11);

  /// The failed delivery that an operator had sent again as this one.
  @$pb.TagNumber(13)
  $core.String get resendOf => $_getSZ(12);
  @$pb.TagNumber(13)
  set resendOf($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasResendOf() => $_has(12);
  @$pb.TagNumber(13)
  void clearResendOf() => $_clearField(13);
}

/// InboxItem is a notification in a user's inbox.
class InboxItem extends $pb.GeneratedMessage {
  factory InboxItem({
    $core.String? id,
    $core.String? notificationId,
    $core.String? template,
    $core.String? category,
    $core.String? title,
    $core.String? body,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? data,
    $0.Timestamp? createTime,
    $0.Timestamp? readTime,
    $0.Timestamp? expireTime,
    $0.Timestamp? closeTime,
    $core.String? outcome,
  }) {
    final result = InboxItem._();
    if (id != null) result.id = id;
    if (notificationId != null) result.notificationId = notificationId;
    if (template != null) result.template = template;
    if (category != null) result.category = category;
    if (title != null) result.title = title;
    if (body != null) result.body = body;
    if (data != null) result.data.addEntries(data);
    if (createTime != null) result.createTime = createTime;
    if (readTime != null) result.readTime = readTime;
    if (expireTime != null) result.expireTime = expireTime;
    if (closeTime != null) result.closeTime = closeTime;
    if (outcome != null) result.outcome = outcome;
    return result;
  }

  InboxItem._();

  factory InboxItem.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InboxItem()..mergeFromBuffer(data, registry);
  factory InboxItem.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InboxItem()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'InboxItem',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: InboxItem.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'notificationId')
    ..aOS(3, _omitFieldNames ? '' : 'template')
    ..aOS(4, _omitFieldNames ? '' : 'category')
    ..aOS(5, _omitFieldNames ? '' : 'title')
    ..aOS(6, _omitFieldNames ? '' : 'body')
    ..m<$core.String, $core.String>(7, _omitFieldNames ? '' : 'data',
        entryClassName: 'InboxItem.DataEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('bell.v1'))
    ..aOM<$0.Timestamp>(8, _omitFieldNames ? '' : 'createTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOM<$0.Timestamp>(9, _omitFieldNames ? '' : 'readTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOM<$0.Timestamp>(10, _omitFieldNames ? '' : 'expireTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOM<$0.Timestamp>(11, _omitFieldNames ? '' : 'closeTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOS(12, _omitFieldNames ? '' : 'outcome')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InboxItem clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InboxItem copyWith(void Function(InboxItem) updates) =>
      super.copyWith((message) => updates(message as InboxItem)) as InboxItem;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use InboxItem() / InboxItem.new instead')
  static InboxItem create() => InboxItem._();
  static $pb.GeneratedMessage $_createMessage() => InboxItem._();
  @$core.override
  InboxItem createEmptyInstance() => InboxItem._();
  @$core.pragma('dart2js:noInline')
  static InboxItem getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<InboxItem>(InboxItem.$_createMessage);
  static InboxItem? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get notificationId => $_getSZ(1);
  @$pb.TagNumber(2)
  set notificationId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNotificationId() => $_has(1);
  @$pb.TagNumber(2)
  void clearNotificationId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get template => $_getSZ(2);
  @$pb.TagNumber(3)
  set template($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTemplate() => $_has(2);
  @$pb.TagNumber(3)
  void clearTemplate() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get category => $_getSZ(3);
  @$pb.TagNumber(4)
  set category($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCategory() => $_has(3);
  @$pb.TagNumber(4)
  void clearCategory() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get title => $_getSZ(4);
  @$pb.TagNumber(5)
  set title($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTitle() => $_has(4);
  @$pb.TagNumber(5)
  void clearTitle() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get body => $_getSZ(5);
  @$pb.TagNumber(6)
  set body($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasBody() => $_has(5);
  @$pb.TagNumber(6)
  void clearBody() => $_clearField(6);

  /// The notification's data, for the app to link the item to its screens.
  @$pb.TagNumber(7)
  $pb.PbMap<$core.String, $core.String> get data => $_getMap(6);

  @$pb.TagNumber(8)
  $0.Timestamp get createTime => $_getN(7);
  @$pb.TagNumber(8)
  set createTime($0.Timestamp value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasCreateTime() => $_has(7);
  @$pb.TagNumber(8)
  void clearCreateTime() => $_clearField(8);
  @$pb.TagNumber(8)
  $0.Timestamp ensureCreateTime() => $_ensure(7);

  /// When the user read it; unset while unread.
  @$pb.TagNumber(9)
  $0.Timestamp get readTime => $_getN(8);
  @$pb.TagNumber(9)
  set readTime($0.Timestamp value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasReadTime() => $_has(8);
  @$pb.TagNumber(9)
  void clearReadTime() => $_clearField(9);
  @$pb.TagNumber(9)
  $0.Timestamp ensureReadTime() => $_ensure(8);

  /// Until when the item asks for something, such as a decision; unset for
  /// one that asks for nothing. After it, or once close_time is set, show the
  /// item as done with.
  @$pb.TagNumber(10)
  $0.Timestamp get expireTime => $_getN(9);
  @$pb.TagNumber(10)
  set expireTime($0.Timestamp value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasExpireTime() => $_has(9);
  @$pb.TagNumber(10)
  void clearExpireTime() => $_clearField(10);
  @$pb.TagNumber(10)
  $0.Timestamp ensureExpireTime() => $_ensure(9);

  /// When what the item asked for was settled; unset while it is open. bell
  /// has then reworded title and body to say so.
  @$pb.TagNumber(11)
  $0.Timestamp get closeTime => $_getN(10);
  @$pb.TagNumber(11)
  set closeTime($0.Timestamp value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasCloseTime() => $_has(10);
  @$pb.TagNumber(11)
  void clearCloseTime() => $_clearField(11);
  @$pb.TagNumber(11)
  $0.Timestamp ensureCloseTime() => $_ensure(10);

  /// What came of it, once closed: approved, denied, expired, canceled,
  /// superseded by a newer item, or withdrawn from this user, who may no longer
  /// decide. Others may follow.
  @$pb.TagNumber(12)
  $core.String get outcome => $_getSZ(11);
  @$pb.TagNumber(12)
  set outcome($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasOutcome() => $_has(11);
  @$pb.TagNumber(12)
  void clearOutcome() => $_clearField(12);
}

/// Preferences are what a user chose about their notifications.
class Preferences extends $pb.GeneratedMessage {
  factory Preferences({
    $core.String? locale,
    $core.String? timeZone,
    QuietHours? quietHours,
    $core.Iterable<OptOut>? optOuts,
  }) {
    final result = Preferences._();
    if (locale != null) result.locale = locale;
    if (timeZone != null) result.timeZone = timeZone;
    if (quietHours != null) result.quietHours = quietHours;
    if (optOuts != null) result.optOuts.addAll(optOuts);
    return result;
  }

  Preferences._();

  factory Preferences.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Preferences()..mergeFromBuffer(data, registry);
  factory Preferences.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Preferences()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Preferences',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: Preferences.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'locale')
    ..aOS(2, _omitFieldNames ? '' : 'timeZone')
    ..aOM<QuietHours>(3, _omitFieldNames ? '' : 'quietHours',
        subBuilder: QuietHours.$_createMessage)
    ..pPM<OptOut>(4, _omitFieldNames ? '' : 'optOuts', subBuilder: OptOut.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Preferences clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Preferences copyWith(void Function(Preferences) updates) =>
      super.copyWith((message) => updates(message as Preferences)) as Preferences;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Preferences() / Preferences.new instead')
  static Preferences create() => Preferences._();
  static $pb.GeneratedMessage $_createMessage() => Preferences._();
  @$core.override
  Preferences createEmptyInstance() => Preferences._();
  @$core.pragma('dart2js:noInline')
  static Preferences getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Preferences>(Preferences.$_createMessage);
  static Preferences? _defaultInstance;

  /// The BCP 47 tag of the language notifications are worded in, such as
  /// zh-CN. Empty takes the app's default.
  @$pb.TagNumber(1)
  $core.String get locale => $_getSZ(0);
  @$pb.TagNumber(1)
  set locale($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLocale() => $_has(0);
  @$pb.TagNumber(1)
  void clearLocale() => $_clearField(1);

  /// The IANA time zone of quiet_hours, such as Asia/Shanghai. Empty is UTC.
  @$pb.TagNumber(2)
  $core.String get timeZone => $_getSZ(1);
  @$pb.TagNumber(2)
  set timeZone($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTimeZone() => $_has(1);
  @$pb.TagNumber(2)
  void clearTimeZone() => $_clearField(2);

  /// While quiet, push notifications, texts and chat messages wait, unless
  /// their category is one that cannot wait.
  @$pb.TagNumber(3)
  QuietHours get quietHours => $_getN(2);
  @$pb.TagNumber(3)
  set quietHours(QuietHours value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasQuietHours() => $_has(2);
  @$pb.TagNumber(3)
  void clearQuietHours() => $_clearField(3);
  @$pb.TagNumber(3)
  QuietHours ensureQuietHours() => $_ensure(2);

  /// The categories, or channels of a category, the user turned off.
  @$pb.TagNumber(4)
  $pb.PbList<OptOut> get optOuts => $_getList(3);
}

/// QuietHours are a daily span of local time, which may cross midnight, such
/// as 22:00 to 07:00. Both empty is none.
class QuietHours extends $pb.GeneratedMessage {
  factory QuietHours({
    $core.String? start,
    $core.String? end,
  }) {
    final result = QuietHours._();
    if (start != null) result.start = start;
    if (end != null) result.end = end;
    return result;
  }

  QuietHours._();

  factory QuietHours.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QuietHours()..mergeFromBuffer(data, registry);
  factory QuietHours.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QuietHours()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'QuietHours',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: QuietHours.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'start')
    ..aOS(2, _omitFieldNames ? '' : 'end')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QuietHours clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QuietHours copyWith(void Function(QuietHours) updates) =>
      super.copyWith((message) => updates(message as QuietHours)) as QuietHours;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use QuietHours() / QuietHours.new instead')
  static QuietHours create() => QuietHours._();
  static $pb.GeneratedMessage $_createMessage() => QuietHours._();
  @$core.override
  QuietHours createEmptyInstance() => QuietHours._();
  @$core.pragma('dart2js:noInline')
  static QuietHours getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<QuietHours>(QuietHours.$_createMessage);
  static QuietHours? _defaultInstance;

  /// HH:MM, 24-hour.
  @$pb.TagNumber(1)
  $core.String get start => $_getSZ(0);
  @$pb.TagNumber(1)
  set start($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasStart() => $_has(0);
  @$pb.TagNumber(1)
  void clearStart() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get end => $_getSZ(1);
  @$pb.TagNumber(2)
  set end($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEnd() => $_has(1);
  @$pb.TagNumber(2)
  void clearEnd() => $_clearField(2);
}

/// OptOut turns off a category on one channel, or on every channel when
/// channel is unspecified.
class OptOut extends $pb.GeneratedMessage {
  factory OptOut({
    $core.String? category,
    Channel? channel,
  }) {
    final result = OptOut._();
    if (category != null) result.category = category;
    if (channel != null) result.channel = channel;
    return result;
  }

  OptOut._();

  factory OptOut.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      OptOut()..mergeFromBuffer(data, registry);
  factory OptOut.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      OptOut()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'OptOut',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: OptOut.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'category')
    ..aE<Channel>(2, _omitFieldNames ? '' : 'channel', enumValues: Channel.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OptOut clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OptOut copyWith(void Function(OptOut) updates) =>
      super.copyWith((message) => updates(message as OptOut)) as OptOut;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use OptOut() / OptOut.new instead')
  static OptOut create() => OptOut._();
  static $pb.GeneratedMessage $_createMessage() => OptOut._();
  @$core.override
  OptOut createEmptyInstance() => OptOut._();
  @$core.pragma('dart2js:noInline')
  static OptOut getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<OptOut>(OptOut.$_createMessage);
  static OptOut? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get category => $_getSZ(0);
  @$pb.TagNumber(1)
  set category($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCategory() => $_has(0);
  @$pb.TagNumber(1)
  void clearCategory() => $_clearField(1);

  @$pb.TagNumber(2)
  Channel get channel => $_getN(1);
  @$pb.TagNumber(2)
  set channel(Channel value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasChannel() => $_has(1);
  @$pb.TagNumber(2)
  void clearChannel() => $_clearField(2);
}

/// Template is a template that an app keeps in bell's database, with its
/// draft. While a version of it is live, it takes the place of the template
/// of the same name that comes with bell, texts included, for that app.
class Template extends $pb.GeneratedMessage {
  factory Template({
    $core.String? name,
    TemplateContent? content,
    $fixnum.Int64? revision,
    $core.int? liveVersion,
    $core.int? latestVersion,
    $0.Timestamp? createTime,
    $0.Timestamp? updateTime,
    $core.Iterable<$core.String>? problems,
  }) {
    final result = Template._();
    if (name != null) result.name = name;
    if (content != null) result.content = content;
    if (revision != null) result.revision = revision;
    if (liveVersion != null) result.liveVersion = liveVersion;
    if (latestVersion != null) result.latestVersion = latestVersion;
    if (createTime != null) result.createTime = createTime;
    if (updateTime != null) result.updateTime = updateTime;
    if (problems != null) result.problems.addAll(problems);
    return result;
  }

  Template._();

  factory Template.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Template()..mergeFromBuffer(data, registry);
  factory Template.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Template()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Template',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: Template.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOM<TemplateContent>(2, _omitFieldNames ? '' : 'content',
        subBuilder: TemplateContent.$_createMessage)
    ..aInt64(3, _omitFieldNames ? '' : 'revision')
    ..aI(4, _omitFieldNames ? '' : 'liveVersion')
    ..aI(5, _omitFieldNames ? '' : 'latestVersion')
    ..aOM<$0.Timestamp>(6, _omitFieldNames ? '' : 'createTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..aOM<$0.Timestamp>(7, _omitFieldNames ? '' : 'updateTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..pPS(8, _omitFieldNames ? '' : 'problems')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Template clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Template copyWith(void Function(Template) updates) =>
      super.copyWith((message) => updates(message as Template)) as Template;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Template() / Template.new instead')
  static Template create() => Template._();
  static $pb.GeneratedMessage $_createMessage() => Template._();
  @$core.override
  Template createEmptyInstance() => Template._();
  @$core.pragma('dart2js:noInline')
  static Template getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Template>(Template.$_createMessage);
  static Template? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  /// The draft. It words nothing until it is published.
  @$pb.TagNumber(2)
  TemplateContent get content => $_getN(1);
  @$pb.TagNumber(2)
  set content(TemplateContent value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasContent() => $_has(1);
  @$pb.TagNumber(2)
  void clearContent() => $_clearField(2);
  @$pb.TagNumber(2)
  TemplateContent ensureContent() => $_ensure(1);

  /// Counts the changes of the draft, from 1.
  @$pb.TagNumber(3)
  $fixnum.Int64 get revision => $_getI64(2);
  @$pb.TagNumber(3)
  set revision($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRevision() => $_has(2);
  @$pb.TagNumber(3)
  void clearRevision() => $_clearField(3);

  /// The published version that words notifications from now on; 0 is none,
  /// which leaves them to the template that comes with bell.
  @$pb.TagNumber(4)
  $core.int get liveVersion => $_getIZ(3);
  @$pb.TagNumber(4)
  set liveVersion($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasLiveVersion() => $_has(3);
  @$pb.TagNumber(4)
  void clearLiveVersion() => $_clearField(4);

  /// The last version published; 0 is none yet.
  @$pb.TagNumber(5)
  $core.int get latestVersion => $_getIZ(4);
  @$pb.TagNumber(5)
  set latestVersion($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasLatestVersion() => $_has(4);
  @$pb.TagNumber(5)
  void clearLatestVersion() => $_clearField(5);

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

  @$pb.TagNumber(7)
  $0.Timestamp get updateTime => $_getN(6);
  @$pb.TagNumber(7)
  set updateTime($0.Timestamp value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasUpdateTime() => $_has(6);
  @$pb.TagNumber(7)
  void clearUpdateTime() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.Timestamp ensureUpdateTime() => $_ensure(6);

  /// What keeps the draft from being published. Empty in a list, which does
  /// not check.
  @$pb.TagNumber(8)
  $pb.PbList<$core.String> get problems => $_getList(7);
}

/// TemplateVersion is a published version of a template. It never changes.
class TemplateVersion extends $pb.GeneratedMessage {
  factory TemplateVersion({
    $core.String? name,
    $core.int? version,
    TemplateContent? content,
    $fixnum.Int64? revision,
    $core.bool? live,
    $0.Timestamp? createTime,
    $core.Iterable<$core.String>? problems,
  }) {
    final result = TemplateVersion._();
    if (name != null) result.name = name;
    if (version != null) result.version = version;
    if (content != null) result.content = content;
    if (revision != null) result.revision = revision;
    if (live != null) result.live = live;
    if (createTime != null) result.createTime = createTime;
    if (problems != null) result.problems.addAll(problems);
    return result;
  }

  TemplateVersion._();

  factory TemplateVersion.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TemplateVersion()..mergeFromBuffer(data, registry);
  factory TemplateVersion.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TemplateVersion()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'TemplateVersion',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: TemplateVersion.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aI(2, _omitFieldNames ? '' : 'version')
    ..aOM<TemplateContent>(3, _omitFieldNames ? '' : 'content',
        subBuilder: TemplateContent.$_createMessage)
    ..aInt64(4, _omitFieldNames ? '' : 'revision')
    ..aOB(5, _omitFieldNames ? '' : 'live')
    ..aOM<$0.Timestamp>(6, _omitFieldNames ? '' : 'createTime',
        subBuilder: $0.Timestamp.$_createMessage)
    ..pPS(7, _omitFieldNames ? '' : 'problems')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TemplateVersion clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TemplateVersion copyWith(void Function(TemplateVersion) updates) =>
      super.copyWith((message) => updates(message as TemplateVersion)) as TemplateVersion;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TemplateVersion() / TemplateVersion.new instead')
  static TemplateVersion create() => TemplateVersion._();
  static $pb.GeneratedMessage $_createMessage() => TemplateVersion._();
  @$core.override
  TemplateVersion createEmptyInstance() => TemplateVersion._();
  @$core.pragma('dart2js:noInline')
  static TemplateVersion getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TemplateVersion>(TemplateVersion.$_createMessage);
  static TemplateVersion? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get version => $_getIZ(1);
  @$pb.TagNumber(2)
  set version($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearVersion() => $_clearField(2);

  @$pb.TagNumber(3)
  TemplateContent get content => $_getN(2);
  @$pb.TagNumber(3)
  set content(TemplateContent value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasContent() => $_has(2);
  @$pb.TagNumber(3)
  void clearContent() => $_clearField(3);
  @$pb.TagNumber(3)
  TemplateContent ensureContent() => $_ensure(2);

  /// The revision of the draft it was published from.
  @$pb.TagNumber(4)
  $fixnum.Int64 get revision => $_getI64(3);
  @$pb.TagNumber(4)
  set revision($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRevision() => $_has(3);
  @$pb.TagNumber(4)
  void clearRevision() => $_clearField(4);

  /// Whether it words notifications from now on.
  @$pb.TagNumber(5)
  $core.bool get live => $_getBF(4);
  @$pb.TagNumber(5)
  set live($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasLive() => $_has(4);
  @$pb.TagNumber(5)
  void clearLive() => $_clearField(5);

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

  /// What does not fit the app's settings, when they have changed since.
  /// Empty in a list.
  @$pb.TagNumber(7)
  $pb.PbList<$core.String> get problems => $_getList(6);
}

/// TemplateContent is what a template says and where it goes.
class TemplateContent extends $pb.GeneratedMessage {
  factory TemplateContent({
    $core.String? category,
    $core.Iterable<Channel>? channels,
    $core.Iterable<TemplateFallback>? fallbacks,
    SmsTemplate? sms,
    WechatTemplate? wechat,
    $core.Iterable<TemplateText>? texts,
  }) {
    final result = TemplateContent._();
    if (category != null) result.category = category;
    if (channels != null) result.channels.addAll(channels);
    if (fallbacks != null) result.fallbacks.addAll(fallbacks);
    if (sms != null) result.sms = sms;
    if (wechat != null) result.wechat = wechat;
    if (texts != null) result.texts.addAll(texts);
    return result;
  }

  TemplateContent._();

  factory TemplateContent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TemplateContent()..mergeFromBuffer(data, registry);
  factory TemplateContent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TemplateContent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'TemplateContent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: TemplateContent.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'category')
    ..pc<Channel>(2, _omitFieldNames ? '' : 'channels', $pb.PbFieldType.KE,
        valueOf: Channel.valueOf,
        enumValues: Channel.values,
        defaultEnumValue: Channel.CHANNEL_UNSPECIFIED)
    ..pPM<TemplateFallback>(3, _omitFieldNames ? '' : 'fallbacks',
        subBuilder: TemplateFallback.$_createMessage)
    ..aOM<SmsTemplate>(4, _omitFieldNames ? '' : 'sms', subBuilder: SmsTemplate.$_createMessage)
    ..aOM<WechatTemplate>(5, _omitFieldNames ? '' : 'wechat',
        subBuilder: WechatTemplate.$_createMessage)
    ..pPM<TemplateText>(6, _omitFieldNames ? '' : 'texts', subBuilder: TemplateText.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TemplateContent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TemplateContent copyWith(void Function(TemplateContent) updates) =>
      super.copyWith((message) => updates(message as TemplateContent)) as TemplateContent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TemplateContent() / TemplateContent.new instead')
  static TemplateContent create() => TemplateContent._();
  static $pb.GeneratedMessage $_createMessage() => TemplateContent._();
  @$core.override
  TemplateContent createEmptyInstance() => TemplateContent._();
  @$core.pragma('dart2js:noInline')
  static TemplateContent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TemplateContent>(TemplateContent.$_createMessage);
  static TemplateContent? _defaultInstance;

  /// The category for users' opt-outs, a built-in one or one of the app's.
  @$pb.TagNumber(1)
  $core.String get category => $_getSZ(0);
  @$pb.TagNumber(1)
  set category($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCategory() => $_has(0);
  @$pb.TagNumber(1)
  void clearCategory() => $_clearField(1);

  /// The channels it goes to unless Send names others.
  @$pb.TagNumber(2)
  $pb.PbList<Channel> get channels => $_getList(1);

  /// The channel to try when one does not reach the recipient.
  @$pb.TagNumber(3)
  $pb.PbList<TemplateFallback> get fallbacks => $_getList(2);

  /// The SMS provider's approved template, for Alibaba Cloud and Tencent
  /// Cloud.
  @$pb.TagNumber(4)
  SmsTemplate get sms => $_getN(3);
  @$pb.TagNumber(4)
  set sms(SmsTemplate value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasSms() => $_has(3);
  @$pb.TagNumber(4)
  void clearSms() => $_clearField(4);
  @$pb.TagNumber(4)
  SmsTemplate ensureSms() => $_ensure(3);

  /// The WeChat Official Account's template, for the wechat channel.
  @$pb.TagNumber(5)
  WechatTemplate get wechat => $_getN(4);
  @$pb.TagNumber(5)
  set wechat(WechatTemplate value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasWechat() => $_has(4);
  @$pb.TagNumber(5)
  void clearWechat() => $_clearField(5);
  @$pb.TagNumber(5)
  WechatTemplate ensureWechat() => $_ensure(4);

  /// The words, at most one entry per locale and channel. The default locale
  /// must word every channel that the template can reach. Placeholders are
  /// {name}. Empty in a list.
  @$pb.TagNumber(6)
  $pb.PbList<TemplateText> get texts => $_getList(5);
}

/// TemplateFallback names the channel to try when another does not deliver.
class TemplateFallback extends $pb.GeneratedMessage {
  factory TemplateFallback({
    Channel? channel,
    Channel? fallback,
  }) {
    final result = TemplateFallback._();
    if (channel != null) result.channel = channel;
    if (fallback != null) result.fallback = fallback;
    return result;
  }

  TemplateFallback._();

  factory TemplateFallback.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TemplateFallback()..mergeFromBuffer(data, registry);
  factory TemplateFallback.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TemplateFallback()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'TemplateFallback',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: TemplateFallback.$_createMessage)
    ..aE<Channel>(1, _omitFieldNames ? '' : 'channel', enumValues: Channel.values)
    ..aE<Channel>(2, _omitFieldNames ? '' : 'fallback', enumValues: Channel.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TemplateFallback clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TemplateFallback copyWith(void Function(TemplateFallback) updates) =>
      super.copyWith((message) => updates(message as TemplateFallback)) as TemplateFallback;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TemplateFallback() / TemplateFallback.new instead')
  static TemplateFallback create() => TemplateFallback._();
  static $pb.GeneratedMessage $_createMessage() => TemplateFallback._();
  @$core.override
  TemplateFallback createEmptyInstance() => TemplateFallback._();
  @$core.pragma('dart2js:noInline')
  static TemplateFallback getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TemplateFallback>(TemplateFallback.$_createMessage);
  static TemplateFallback? _defaultInstance;

  @$pb.TagNumber(1)
  Channel get channel => $_getN(0);
  @$pb.TagNumber(1)
  set channel(Channel value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasChannel() => $_has(0);
  @$pb.TagNumber(1)
  void clearChannel() => $_clearField(1);

  @$pb.TagNumber(2)
  Channel get fallback => $_getN(1);
  @$pb.TagNumber(2)
  set fallback(Channel value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasFallback() => $_has(1);
  @$pb.TagNumber(2)
  void clearFallback() => $_clearField(2);
}

/// SmsTemplate is a template approved by an SMS provider.
class SmsTemplate extends $pb.GeneratedMessage {
  factory SmsTemplate({
    $core.String? template,
    $core.Iterable<$core.String>? params,
  }) {
    final result = SmsTemplate._();
    if (template != null) result.template = template;
    if (params != null) result.params.addAll(params);
    return result;
  }

  SmsTemplate._();

  factory SmsTemplate.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SmsTemplate()..mergeFromBuffer(data, registry);
  factory SmsTemplate.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SmsTemplate()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SmsTemplate',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: SmsTemplate.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'template')
    ..pPS(2, _omitFieldNames ? '' : 'params')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SmsTemplate clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SmsTemplate copyWith(void Function(SmsTemplate) updates) =>
      super.copyWith((message) => updates(message as SmsTemplate)) as SmsTemplate;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SmsTemplate() / SmsTemplate.new instead')
  static SmsTemplate create() => SmsTemplate._();
  static $pb.GeneratedMessage $_createMessage() => SmsTemplate._();
  @$core.override
  SmsTemplate createEmptyInstance() => SmsTemplate._();
  @$core.pragma('dart2js:noInline')
  static SmsTemplate getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SmsTemplate>(SmsTemplate.$_createMessage);
  static SmsTemplate? _defaultInstance;

  /// The provider's template code or ID.
  @$pb.TagNumber(1)
  $core.String get template => $_getSZ(0);
  @$pb.TagNumber(1)
  set template($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTemplate() => $_has(0);
  @$pb.TagNumber(1)
  void clearTemplate() => $_clearField(1);

  /// The data keys of its parameters, in its order.
  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get params => $_getList(1);
}

/// WechatTemplate is a template of a WeChat Official Account.
class WechatTemplate extends $pb.GeneratedMessage {
  factory WechatTemplate({
    $core.String? template,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? params,
    $core.String? url,
  }) {
    final result = WechatTemplate._();
    if (template != null) result.template = template;
    if (params != null) result.params.addEntries(params);
    if (url != null) result.url = url;
    return result;
  }

  WechatTemplate._();

  factory WechatTemplate.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WechatTemplate()..mergeFromBuffer(data, registry);
  factory WechatTemplate.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WechatTemplate()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WechatTemplate',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: WechatTemplate.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'template')
    ..m<$core.String, $core.String>(2, _omitFieldNames ? '' : 'params',
        entryClassName: 'WechatTemplate.ParamsEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('bell.v1'))
    ..aOS(3, _omitFieldNames ? '' : 'url')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WechatTemplate clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WechatTemplate copyWith(void Function(WechatTemplate) updates) =>
      super.copyWith((message) => updates(message as WechatTemplate)) as WechatTemplate;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WechatTemplate() / WechatTemplate.new instead')
  static WechatTemplate create() => WechatTemplate._();
  static $pb.GeneratedMessage $_createMessage() => WechatTemplate._();
  @$core.override
  WechatTemplate createEmptyInstance() => WechatTemplate._();
  @$core.pragma('dart2js:noInline')
  static WechatTemplate getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WechatTemplate>(WechatTemplate.$_createMessage);
  static WechatTemplate? _defaultInstance;

  /// The template's ID in the account.
  @$pb.TagNumber(1)
  $core.String get template => $_getSZ(0);
  @$pb.TagNumber(1)
  set template($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTemplate() => $_has(0);
  @$pb.TagNumber(1)
  void clearTemplate() => $_clearField(1);

  /// The data key of each keyword's value, by keyword, such as thing1.
  @$pb.TagNumber(2)
  $pb.PbMap<$core.String, $core.String> get params => $_getMap(1);

  /// The data key of the page that the message opens.
  @$pb.TagNumber(3)
  $core.String get url => $_getSZ(2);
  @$pb.TagNumber(3)
  set url($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUrl() => $_has(2);
  @$pb.TagNumber(3)
  void clearUrl() => $_clearField(3);
}

/// TemplateText is the words of a template for one channel in one locale.
/// Email has a subject, a text and optionally html; SMS and the chat channels
/// a text; push, the inbox and webhooks a title and a body.
class TemplateText extends $pb.GeneratedMessage {
  factory TemplateText({
    $core.String? locale,
    Channel? channel,
    $core.String? subject,
    $core.String? text,
    $core.String? html,
    $core.String? title,
    $core.String? body,
  }) {
    final result = TemplateText._();
    if (locale != null) result.locale = locale;
    if (channel != null) result.channel = channel;
    if (subject != null) result.subject = subject;
    if (text != null) result.text = text;
    if (html != null) result.html = html;
    if (title != null) result.title = title;
    if (body != null) result.body = body;
    return result;
  }

  TemplateText._();

  factory TemplateText.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TemplateText()..mergeFromBuffer(data, registry);
  factory TemplateText.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TemplateText()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'TemplateText',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: TemplateText.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'locale')
    ..aE<Channel>(2, _omitFieldNames ? '' : 'channel', enumValues: Channel.values)
    ..aOS(3, _omitFieldNames ? '' : 'subject')
    ..aOS(4, _omitFieldNames ? '' : 'text')
    ..aOS(5, _omitFieldNames ? '' : 'html')
    ..aOS(6, _omitFieldNames ? '' : 'title')
    ..aOS(7, _omitFieldNames ? '' : 'body')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TemplateText clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TemplateText copyWith(void Function(TemplateText) updates) =>
      super.copyWith((message) => updates(message as TemplateText)) as TemplateText;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TemplateText() / TemplateText.new instead')
  static TemplateText create() => TemplateText._();
  static $pb.GeneratedMessage $_createMessage() => TemplateText._();
  @$core.override
  TemplateText createEmptyInstance() => TemplateText._();
  @$core.pragma('dart2js:noInline')
  static TemplateText getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TemplateText>(TemplateText.$_createMessage);
  static TemplateText? _defaultInstance;

  /// A BCP 47 tag, such as zh-CN.
  @$pb.TagNumber(1)
  $core.String get locale => $_getSZ(0);
  @$pb.TagNumber(1)
  set locale($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLocale() => $_has(0);
  @$pb.TagNumber(1)
  void clearLocale() => $_clearField(1);

  @$pb.TagNumber(2)
  Channel get channel => $_getN(1);
  @$pb.TagNumber(2)
  set channel(Channel value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasChannel() => $_has(1);
  @$pb.TagNumber(2)
  void clearChannel() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get subject => $_getSZ(2);
  @$pb.TagNumber(3)
  set subject($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSubject() => $_has(2);
  @$pb.TagNumber(3)
  void clearSubject() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get text => $_getSZ(3);
  @$pb.TagNumber(4)
  set text($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasText() => $_has(3);
  @$pb.TagNumber(4)
  void clearText() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get html => $_getSZ(4);
  @$pb.TagNumber(5)
  set html($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasHtml() => $_has(4);
  @$pb.TagNumber(5)
  void clearHtml() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get title => $_getSZ(5);
  @$pb.TagNumber(6)
  set title($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTitle() => $_has(5);
  @$pb.TagNumber(6)
  void clearTitle() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get body => $_getSZ(6);
  @$pb.TagNumber(7)
  set body($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasBody() => $_has(6);
  @$pb.TagNumber(7)
  void clearBody() => $_clearField(7);
}

/// ChannelPreview is what a template would send on one channel.
class ChannelPreview extends $pb.GeneratedMessage {
  factory ChannelPreview({
    Channel? channel,
    $core.String? subject,
    $core.String? text,
    $core.String? html,
    $core.String? title,
    $core.String? body,
    $core.String? providerTemplate,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? providerParams,
    $core.String? error,
  }) {
    final result = ChannelPreview._();
    if (channel != null) result.channel = channel;
    if (subject != null) result.subject = subject;
    if (text != null) result.text = text;
    if (html != null) result.html = html;
    if (title != null) result.title = title;
    if (body != null) result.body = body;
    if (providerTemplate != null) result.providerTemplate = providerTemplate;
    if (providerParams != null) result.providerParams.addEntries(providerParams);
    if (error != null) result.error = error;
    return result;
  }

  ChannelPreview._();

  factory ChannelPreview.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ChannelPreview()..mergeFromBuffer(data, registry);
  factory ChannelPreview.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ChannelPreview()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ChannelPreview',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'bell.v1'),
      createEmptyInstance: ChannelPreview.$_createMessage)
    ..aE<Channel>(1, _omitFieldNames ? '' : 'channel', enumValues: Channel.values)
    ..aOS(2, _omitFieldNames ? '' : 'subject')
    ..aOS(3, _omitFieldNames ? '' : 'text')
    ..aOS(4, _omitFieldNames ? '' : 'html')
    ..aOS(5, _omitFieldNames ? '' : 'title')
    ..aOS(6, _omitFieldNames ? '' : 'body')
    ..aOS(7, _omitFieldNames ? '' : 'providerTemplate')
    ..m<$core.String, $core.String>(8, _omitFieldNames ? '' : 'providerParams',
        entryClassName: 'ChannelPreview.ProviderParamsEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('bell.v1'))
    ..aOS(9, _omitFieldNames ? '' : 'error')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChannelPreview clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChannelPreview copyWith(void Function(ChannelPreview) updates) =>
      super.copyWith((message) => updates(message as ChannelPreview)) as ChannelPreview;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ChannelPreview() / ChannelPreview.new instead')
  static ChannelPreview create() => ChannelPreview._();
  static $pb.GeneratedMessage $_createMessage() => ChannelPreview._();
  @$core.override
  ChannelPreview createEmptyInstance() => ChannelPreview._();
  @$core.pragma('dart2js:noInline')
  static ChannelPreview getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ChannelPreview>(ChannelPreview.$_createMessage);
  static ChannelPreview? _defaultInstance;

  @$pb.TagNumber(1)
  Channel get channel => $_getN(0);
  @$pb.TagNumber(1)
  set channel(Channel value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasChannel() => $_has(0);
  @$pb.TagNumber(1)
  void clearChannel() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get subject => $_getSZ(1);
  @$pb.TagNumber(2)
  set subject($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSubject() => $_has(1);
  @$pb.TagNumber(2)
  void clearSubject() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get text => $_getSZ(2);
  @$pb.TagNumber(3)
  set text($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasText() => $_has(2);
  @$pb.TagNumber(3)
  void clearText() => $_clearField(3);

  /// As the template wrote it, with the data escaped: show it in a sandboxed
  /// frame.
  @$pb.TagNumber(4)
  $core.String get html => $_getSZ(3);
  @$pb.TagNumber(4)
  set html($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasHtml() => $_has(3);
  @$pb.TagNumber(4)
  void clearHtml() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get title => $_getSZ(4);
  @$pb.TagNumber(5)
  set title($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTitle() => $_has(4);
  @$pb.TagNumber(5)
  void clearTitle() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get body => $_getSZ(5);
  @$pb.TagNumber(6)
  set body($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasBody() => $_has(5);
  @$pb.TagNumber(6)
  void clearBody() => $_clearField(6);

  /// The provider's template of a text or a WeChat message, and its
  /// parameters.
  @$pb.TagNumber(7)
  $core.String get providerTemplate => $_getSZ(6);
  @$pb.TagNumber(7)
  set providerTemplate($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasProviderTemplate() => $_has(6);
  @$pb.TagNumber(7)
  void clearProviderTemplate() => $_clearField(7);

  @$pb.TagNumber(8)
  $pb.PbMap<$core.String, $core.String> get providerParams => $_getMap(7);

  /// Why the channel cannot be worded, such as a value the data lacks.
  @$pb.TagNumber(9)
  $core.String get error => $_getSZ(8);
  @$pb.TagNumber(9)
  set error($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasError() => $_has(8);
  @$pb.TagNumber(9)
  void clearError() => $_clearField(9);
}

const $core.bool _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
