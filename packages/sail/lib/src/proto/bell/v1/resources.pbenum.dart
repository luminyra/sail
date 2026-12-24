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

import 'package:protobuf/protobuf.dart' as $pb;

/// Channel is a way a notification reaches someone.
class Channel extends $pb.ProtobufEnum {
  static const Channel CHANNEL_UNSPECIFIED =
      Channel._(0, _omitEnumNames ? '' : 'CHANNEL_UNSPECIFIED');

  /// A mail, over SMTP.
  static const Channel CHANNEL_EMAIL = Channel._(1, _omitEnumNames ? '' : 'CHANNEL_EMAIL');

  /// A text message, through the app's SMS provider.
  static const Channel CHANNEL_SMS = Channel._(2, _omitEnumNames ? '' : 'CHANNEL_SMS');

  /// A push notification to the devices of the user's open sessions,
  /// through APNs, FCM or WNS.
  static const Channel CHANNEL_PUSH = Channel._(3, _omitEnumNames ? '' : 'CHANNEL_PUSH');

  /// An item in the user's inbox, which the app shows in its own screens.
  static const Channel CHANNEL_INBOX = Channel._(4, _omitEnumNames ? '' : 'CHANNEL_INBOX');

  /// A signed webhook to the app's endpoint.
  static const Channel CHANNEL_WEBHOOK = Channel._(5, _omitEnumNames ? '' : 'CHANNEL_WEBHOOK');

  /// A text message in WeCom: from the company's app to a person, or from a
  /// group robot to a group.
  static const Channel CHANNEL_WECOM = Channel._(6, _omitEnumNames ? '' : 'CHANNEL_WECOM');

  /// A text message in DingTalk, to a person or a group.
  static const Channel CHANNEL_DINGTALK = Channel._(7, _omitEnumNames ? '' : 'CHANNEL_DINGTALK');

  /// A text message in Feishu or Lark, to a person or a group.
  static const Channel CHANNEL_FEISHU = Channel._(8, _omitEnumNames ? '' : 'CHANNEL_FEISHU');

  /// A template message of the app's WeChat Official Account, to a follower.
  static const Channel CHANNEL_WECHAT = Channel._(9, _omitEnumNames ? '' : 'CHANNEL_WECHAT');

  static const $core.List<Channel> values = <Channel>[
    CHANNEL_UNSPECIFIED,
    CHANNEL_EMAIL,
    CHANNEL_SMS,
    CHANNEL_PUSH,
    CHANNEL_INBOX,
    CHANNEL_WEBHOOK,
    CHANNEL_WECOM,
    CHANNEL_DINGTALK,
    CHANNEL_FEISHU,
    CHANNEL_WECHAT,
  ];

  static final $core.List<Channel?> _byValue = $pb.ProtobufEnum.$_initByValueList(values, 9);
  static Channel? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const Channel._(super.value, super.name);
}

/// NotificationState is how far a notification has gone.
class NotificationState extends $pb.ProtobufEnum {
  static const NotificationState NOTIFICATION_STATE_UNSPECIFIED =
      NotificationState._(0, _omitEnumNames ? '' : 'NOTIFICATION_STATE_UNSPECIFIED');

  /// Accepted and waiting to be planned: bell has not yet looked up the
  /// recipient and chosen its channels.
  static const NotificationState NOTIFICATION_STATE_ACCEPTED =
      NotificationState._(1, _omitEnumNames ? '' : 'NOTIFICATION_STATE_ACCEPTED');

  /// Planned: each channel has a delivery.
  static const NotificationState NOTIFICATION_STATE_PLANNED =
      NotificationState._(2, _omitEnumNames ? '' : 'NOTIFICATION_STATE_PLANNED');

  /// Planning failed for good, such as when ward could not be reached for
  /// longer than the retries last.
  static const NotificationState NOTIFICATION_STATE_FAILED =
      NotificationState._(3, _omitEnumNames ? '' : 'NOTIFICATION_STATE_FAILED');

  static const $core.List<NotificationState> values = <NotificationState>[
    NOTIFICATION_STATE_UNSPECIFIED,
    NOTIFICATION_STATE_ACCEPTED,
    NOTIFICATION_STATE_PLANNED,
    NOTIFICATION_STATE_FAILED,
  ];

  static final $core.List<NotificationState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static NotificationState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const NotificationState._(super.value, super.name);
}

/// DeliveryState is what became of a notification on one channel.
class DeliveryState extends $pb.ProtobufEnum {
  static const DeliveryState DELIVERY_STATE_UNSPECIFIED =
      DeliveryState._(0, _omitEnumNames ? '' : 'DELIVERY_STATE_UNSPECIFIED');

  /// Waiting to be sent, or to be sent again after a failure.
  static const DeliveryState DELIVERY_STATE_PENDING =
      DeliveryState._(1, _omitEnumNames ? '' : 'DELIVERY_STATE_PENDING');

  /// Taken by the mail server, the SMS or chat provider, a push service, or queued
  /// for the webhook endpoint.
  static const DeliveryState DELIVERY_STATE_SENT =
      DeliveryState._(2, _omitEnumNames ? '' : 'DELIVERY_STATE_SENT');

  /// In the inbox, or accepted by the webhook endpoint.
  static const DeliveryState DELIVERY_STATE_DELIVERED =
      DeliveryState._(3, _omitEnumNames ? '' : 'DELIVERY_STATE_DELIVERED');

  /// Refused, or failed after every attempt.
  static const DeliveryState DELIVERY_STATE_FAILED =
      DeliveryState._(4, _omitEnumNames ? '' : 'DELIVERY_STATE_FAILED');

  /// Not sent, for the reason in reason.
  static const DeliveryState DELIVERY_STATE_SKIPPED =
      DeliveryState._(5, _omitEnumNames ? '' : 'DELIVERY_STATE_SKIPPED');

  /// Not sent because a rate limit was reached.
  static const DeliveryState DELIVERY_STATE_THROTTLED =
      DeliveryState._(6, _omitEnumNames ? '' : 'DELIVERY_STATE_THROTTLED');

  /// Not sent before the notification's expire_time.
  static const DeliveryState DELIVERY_STATE_EXPIRED =
      DeliveryState._(7, _omitEnumNames ? '' : 'DELIVERY_STATE_EXPIRED');

  static const $core.List<DeliveryState> values = <DeliveryState>[
    DELIVERY_STATE_UNSPECIFIED,
    DELIVERY_STATE_PENDING,
    DELIVERY_STATE_SENT,
    DELIVERY_STATE_DELIVERED,
    DELIVERY_STATE_FAILED,
    DELIVERY_STATE_SKIPPED,
    DELIVERY_STATE_THROTTLED,
    DELIVERY_STATE_EXPIRED,
  ];

  static final $core.List<DeliveryState?> _byValue = $pb.ProtobufEnum.$_initByValueList(values, 7);
  static DeliveryState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const DeliveryState._(super.value, super.name);
}

const $core.bool _omitEnumNames = $core.bool.fromEnvironment('protobuf.omit_enum_names');
