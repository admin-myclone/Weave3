//
//  Generated code. Do not modify.
//  source: weave/v1/yarn.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class Yarn_Cycle extends $pb.ProtobufEnum {
  static const Yarn_Cycle CYCLE_UNSPECIFIED = Yarn_Cycle._(0, _omitEnumNames ? '' : 'CYCLE_UNSPECIFIED');
  static const Yarn_Cycle CYCLE_DAILY = Yarn_Cycle._(1, _omitEnumNames ? '' : 'CYCLE_DAILY');
  static const Yarn_Cycle CYCLE_WEEKLY = Yarn_Cycle._(2, _omitEnumNames ? '' : 'CYCLE_WEEKLY');
  static const Yarn_Cycle CYCLE_MONTHLY = Yarn_Cycle._(3, _omitEnumNames ? '' : 'CYCLE_MONTHLY');

  static const $core.List<Yarn_Cycle> values = <Yarn_Cycle> [
    CYCLE_UNSPECIFIED,
    CYCLE_DAILY,
    CYCLE_WEEKLY,
    CYCLE_MONTHLY,
  ];

  static final $core.Map<$core.int, Yarn_Cycle> _byValue = $pb.ProtobufEnum.initByValue(values);
  static Yarn_Cycle? valueOf($core.int value) => _byValue[value];

  const Yarn_Cycle._($core.int v, $core.String n) : super(v, n);
}


const _omitEnumNames = $core.bool.fromEnvironment('protobuf.omit_enum_names');
