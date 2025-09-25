//
//  Generated code. Do not modify.
//  source: weave/v1/context.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class Context_Mind_Type extends $pb.ProtobufEnum {
  static const Context_Mind_Type TYPE_UNSPECIFIED = Context_Mind_Type._(0, _omitEnumNames ? '' : 'TYPE_UNSPECIFIED');
  static const Context_Mind_Type TYPE_VALENCE = Context_Mind_Type._(1, _omitEnumNames ? '' : 'TYPE_VALENCE');
  static const Context_Mind_Type TYPE_AROUSAL = Context_Mind_Type._(2, _omitEnumNames ? '' : 'TYPE_AROUSAL');
  static const Context_Mind_Type TYPE_DOMINANCE = Context_Mind_Type._(3, _omitEnumNames ? '' : 'TYPE_DOMINANCE');
  static const Context_Mind_Type TYPE_STRESS = Context_Mind_Type._(4, _omitEnumNames ? '' : 'TYPE_STRESS');
  static const Context_Mind_Type TYPE_SOCIAL = Context_Mind_Type._(5, _omitEnumNames ? '' : 'TYPE_SOCIAL');

  static const $core.List<Context_Mind_Type> values = <Context_Mind_Type> [
    TYPE_UNSPECIFIED,
    TYPE_VALENCE,
    TYPE_AROUSAL,
    TYPE_DOMINANCE,
    TYPE_STRESS,
    TYPE_SOCIAL,
  ];

  static final $core.Map<$core.int, Context_Mind_Type> _byValue = $pb.ProtobufEnum.initByValue(values);
  static Context_Mind_Type? valueOf($core.int value) => _byValue[value];

  const Context_Mind_Type._($core.int v, $core.String n) : super(v, n);
}

class Context_Body_Type extends $pb.ProtobufEnum {
  static const Context_Body_Type TYPE_UNSPECIFIED = Context_Body_Type._(0, _omitEnumNames ? '' : 'TYPE_UNSPECIFIED');
  static const Context_Body_Type TYPE_CONDITION = Context_Body_Type._(1, _omitEnumNames ? '' : 'TYPE_CONDITION');
  static const Context_Body_Type TYPE_SLEEP = Context_Body_Type._(2, _omitEnumNames ? '' : 'TYPE_SLEEP');
  static const Context_Body_Type TYPE_ACTIVITY = Context_Body_Type._(3, _omitEnumNames ? '' : 'TYPE_ACTIVITY');
  static const Context_Body_Type TYPE_NUTRITION = Context_Body_Type._(4, _omitEnumNames ? '' : 'TYPE_NUTRITION');

  static const $core.List<Context_Body_Type> values = <Context_Body_Type> [
    TYPE_UNSPECIFIED,
    TYPE_CONDITION,
    TYPE_SLEEP,
    TYPE_ACTIVITY,
    TYPE_NUTRITION,
  ];

  static final $core.Map<$core.int, Context_Body_Type> _byValue = $pb.ProtobufEnum.initByValue(values);
  static Context_Body_Type? valueOf($core.int value) => _byValue[value];

  const Context_Body_Type._($core.int v, $core.String n) : super(v, n);
}


const _omitEnumNames = $core.bool.fromEnvironment('protobuf.omit_enum_names');
