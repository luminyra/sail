// This is a generated file - do not edit.
//
// Generated from crate/v1/resources.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

/// FileStatus says where a file stands.
class FileStatus extends $pb.ProtobufEnum {
  static const FileStatus FILE_STATUS_UNSPECIFIED =
      FileStatus._(0, _omitEnumNames ? '' : 'FILE_STATUS_UNSPECIFIED');

  /// The upload was allowed and is not completed.
  static const FileStatus FILE_STATUS_PENDING =
      FileStatus._(1, _omitEnumNames ? '' : 'FILE_STATUS_PENDING');

  /// The file is there and can be downloaded.
  static const FileStatus FILE_STATUS_READY =
      FileStatus._(2, _omitEnumNames ? '' : 'FILE_STATUS_READY');

  static const $core.List<FileStatus> values = <FileStatus>[
    FILE_STATUS_UNSPECIFIED,
    FILE_STATUS_PENDING,
    FILE_STATUS_READY,
  ];

  static final $core.List<FileStatus?> _byValue = $pb.ProtobufEnum.$_initByValueList(values, 2);
  static FileStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const FileStatus._(super.value, super.name);
}

const $core.bool _omitEnumNames = $core.bool.fromEnvironment('protobuf.omit_enum_names');
