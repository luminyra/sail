// This is a generated file - do not edit.
//
// Generated from lark/chat/v1/chat.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

/// Direction is the order PullMessages reads in.
class Direction extends $pb.ProtobufEnum {
  /// Forward.
  static const Direction DIRECTION_UNSPECIFIED =
      Direction._(0, _omitEnumNames ? '' : 'DIRECTION_UNSPECIFIED');

  /// From from_seq up.
  static const Direction DIRECTION_FORWARD =
      Direction._(1, _omitEnumNames ? '' : 'DIRECTION_FORWARD');

  /// From from_seq down, for scrolling back through history. from_seq 0
  /// starts at the newest message.
  static const Direction DIRECTION_BACKWARD =
      Direction._(2, _omitEnumNames ? '' : 'DIRECTION_BACKWARD');

  static const $core.List<Direction> values = <Direction>[
    DIRECTION_UNSPECIFIED,
    DIRECTION_FORWARD,
    DIRECTION_BACKWARD,
  ];

  static final $core.List<Direction?> _byValue = $pb.ProtobufEnum.$_initByValueList(values, 2);
  static Direction? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const Direction._(super.value, super.name);
}

/// SearchField is a text of a message that SearchMessages reads.
class SearchField extends $pb.ProtobufEnum {
  static const SearchField SEARCH_FIELD_UNSPECIFIED =
      SearchField._(0, _omitEnumNames ? '' : 'SEARCH_FIELD_UNSPECIFIED');

  /// Message.text.
  static const SearchField SEARCH_FIELD_TEXT =
      SearchField._(1, _omitEnumNames ? '' : 'SEARCH_FIELD_TEXT');

  /// Attachment.caption.
  static const SearchField SEARCH_FIELD_CAPTION =
      SearchField._(2, _omitEnumNames ? '' : 'SEARCH_FIELD_CAPTION');

  /// Attachment.name.
  static const SearchField SEARCH_FIELD_FILE_NAME =
      SearchField._(3, _omitEnumNames ? '' : 'SEARCH_FIELD_FILE_NAME');

  /// Custom.fallback_text.
  static const SearchField SEARCH_FIELD_FALLBACK_TEXT =
      SearchField._(4, _omitEnumNames ? '' : 'SEARCH_FIELD_FALLBACK_TEXT');

  static const $core.List<SearchField> values = <SearchField>[
    SEARCH_FIELD_UNSPECIFIED,
    SEARCH_FIELD_TEXT,
    SEARCH_FIELD_CAPTION,
    SEARCH_FIELD_FILE_NAME,
    SEARCH_FIELD_FALLBACK_TEXT,
  ];

  static final $core.List<SearchField?> _byValue = $pb.ProtobufEnum.$_initByValueList(values, 4);
  static SearchField? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const SearchField._(super.value, super.name);
}

/// ConversationOrder is the order of ListConversations.
class ConversationOrder extends $pb.ProtobufEnum {
  /// The most recently updated first.
  static const ConversationOrder CONVERSATION_ORDER_UNSPECIFIED =
      ConversationOrder._(0, _omitEnumNames ? '' : 'CONVERSATION_ORDER_UNSPECIFIED');

  /// The pinned first, the most recently pinned first, then the rest by
  /// update. Its page tokens start with "p1." and serve this order alone.
  static const ConversationOrder CONVERSATION_ORDER_PINNED_FIRST =
      ConversationOrder._(1, _omitEnumNames ? '' : 'CONVERSATION_ORDER_PINNED_FIRST');

  static const $core.List<ConversationOrder> values = <ConversationOrder>[
    CONVERSATION_ORDER_UNSPECIFIED,
    CONVERSATION_ORDER_PINNED_FIRST,
  ];

  static final $core.List<ConversationOrder?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static ConversationOrder? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ConversationOrder._(super.value, super.name);
}

/// UploadMethod is how the client uploads.
class UploadMethod extends $pb.ProtobufEnum {
  /// PUT.
  static const UploadMethod UPLOAD_METHOD_UNSPECIFIED =
      UploadMethod._(0, _omitEnumNames ? '' : 'UPLOAD_METHOD_UNSPECIFIED');

  /// A presigned PUT, which works with every S3-compatible store.
  static const UploadMethod UPLOAD_METHOD_PUT =
      UploadMethod._(1, _omitEnumNames ? '' : 'UPLOAD_METHOD_PUT');

  /// A presigned POST form, for browsers; not on Cloudflare R2.
  static const UploadMethod UPLOAD_METHOD_POST =
      UploadMethod._(2, _omitEnumNames ? '' : 'UPLOAD_METHOD_POST');

  static const $core.List<UploadMethod> values = <UploadMethod>[
    UPLOAD_METHOD_UNSPECIFIED,
    UPLOAD_METHOD_PUT,
    UPLOAD_METHOD_POST,
  ];

  static final $core.List<UploadMethod?> _byValue = $pb.ProtobufEnum.$_initByValueList(values, 2);
  static UploadMethod? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const UploadMethod._(super.value, super.name);
}

const $core.bool _omitEnumNames = $core.bool.fromEnvironment('protobuf.omit_enum_names');
