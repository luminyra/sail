// This is a generated file - do not edit.
//
// Generated from murmur/v1/resources.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

/// Visibility says who sees a post. Its author sees it whichever it is.
class Visibility extends $pb.ProtobufEnum {
  /// Taken as EVERYONE when a post is created; never returned.
  static const Visibility VISIBILITY_UNSPECIFIED =
      Visibility._(0, _omitEnumNames ? '' : 'VISIBILITY_UNSPECIFIED');

  /// Everyone signed in to the app.
  static const Visibility VISIBILITY_EVERYONE =
      Visibility._(1, _omitEnumNames ? '' : 'VISIBILITY_EVERYONE');

  /// The members of the post's audiences.
  static const Visibility VISIBILITY_AUDIENCES =
      Visibility._(2, _omitEnumNames ? '' : 'VISIBILITY_AUDIENCES');

  /// Its author alone.
  static const Visibility VISIBILITY_AUTHOR =
      Visibility._(3, _omitEnumNames ? '' : 'VISIBILITY_AUTHOR');

  static const $core.List<Visibility> values = <Visibility>[
    VISIBILITY_UNSPECIFIED,
    VISIBILITY_EVERYONE,
    VISIBILITY_AUDIENCES,
    VISIBILITY_AUTHOR,
  ];

  static final $core.List<Visibility?> _byValue = $pb.ProtobufEnum.$_initByValueList(values, 3);
  static Visibility? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const Visibility._(super.value, super.name);
}

/// Outcome is what came of one change that carries a revision.
class Outcome extends $pb.ProtobufEnum {
  /// Never sent.
  static const Outcome OUTCOME_UNSPECIFIED =
      Outcome._(0, _omitEnumNames ? '' : 'OUTCOME_UNSPECIFIED');

  /// It took effect.
  static const Outcome OUTCOME_APPLIED = Outcome._(1, _omitEnumNames ? '' : 'OUTCOME_APPLIED');

  /// murmur had it already: a replay.
  static const Outcome OUTCOME_UNCHANGED = Outcome._(2, _omitEnumNames ? '' : 'OUTCOME_UNCHANGED');

  /// murmur has something newer: it came late.
  static const Outcome OUTCOME_STALE = Outcome._(3, _omitEnumNames ? '' : 'OUTCOME_STALE');

  /// murmur has another change of the same revision, which stands: the
  /// backend gave one revision to two states.
  static const Outcome OUTCOME_CONFLICT = Outcome._(4, _omitEnumNames ? '' : 'OUTCOME_CONFLICT');

  /// Refused: the audience has as many members, or the user as many
  /// subscriptions, as they may.
  static const Outcome OUTCOME_LIMIT = Outcome._(5, _omitEnumNames ? '' : 'OUTCOME_LIMIT');

  /// A part of a replacement whose other parts are missing yet.
  static const Outcome OUTCOME_PENDING = Outcome._(6, _omitEnumNames ? '' : 'OUTCOME_PENDING');

  static const $core.List<Outcome> values = <Outcome>[
    OUTCOME_UNSPECIFIED,
    OUTCOME_APPLIED,
    OUTCOME_UNCHANGED,
    OUTCOME_STALE,
    OUTCOME_CONFLICT,
    OUTCOME_LIMIT,
    OUTCOME_PENDING,
  ];

  static final $core.List<Outcome?> _byValue = $pb.ProtobufEnum.$_initByValueList(values, 6);
  static Outcome? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const Outcome._(super.value, super.name);
}

/// Posting says which users may post to an audience. The backend always may.
class Posting extends $pb.ProtobufEnum {
  /// Taken as BACKEND; never returned.
  static const Posting POSTING_UNSPECIFIED =
      Posting._(0, _omitEnumNames ? '' : 'POSTING_UNSPECIFIED');

  /// The backend alone.
  static const Posting POSTING_BACKEND = Posting._(1, _omitEnumNames ? '' : 'POSTING_BACKEND');

  /// The audience's owner alone, member or not.
  static const Posting POSTING_OWNER = Posting._(2, _omitEnumNames ? '' : 'POSTING_OWNER');

  /// Its members.
  static const Posting POSTING_MEMBERS = Posting._(3, _omitEnumNames ? '' : 'POSTING_MEMBERS');

  static const $core.List<Posting> values = <Posting>[
    POSTING_UNSPECIFIED,
    POSTING_BACKEND,
    POSTING_OWNER,
    POSTING_MEMBERS,
  ];

  static final $core.List<Posting?> _byValue = $pb.ProtobufEnum.$_initByValueList(values, 3);
  static Posting? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const Posting._(super.value, super.name);
}

const $core.bool _omitEnumNames = $core.bool.fromEnvironment('protobuf.omit_enum_names');
