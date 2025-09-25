//
//  Generated code. Do not modify.
//  source: weave/v1/concept.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class Concept_Type extends $pb.ProtobufEnum {
  static const Concept_Type TYPE_UNSPECIFIED = Concept_Type._(0, _omitEnumNames ? '' : 'TYPE_UNSPECIFIED');
  static const Concept_Type TYPE_WHO = Concept_Type._(1, _omitEnumNames ? '' : 'TYPE_WHO');
  static const Concept_Type TYPE_WHAT = Concept_Type._(2, _omitEnumNames ? '' : 'TYPE_WHAT');
  static const Concept_Type TYPE_WHEN = Concept_Type._(3, _omitEnumNames ? '' : 'TYPE_WHEN');
  static const Concept_Type TYPE_WHERE = Concept_Type._(4, _omitEnumNames ? '' : 'TYPE_WHERE');
  static const Concept_Type TYPE_WHY = Concept_Type._(5, _omitEnumNames ? '' : 'TYPE_WHY');
  static const Concept_Type TYPE_HOW = Concept_Type._(6, _omitEnumNames ? '' : 'TYPE_HOW');

  static const $core.List<Concept_Type> values = <Concept_Type> [
    TYPE_UNSPECIFIED,
    TYPE_WHO,
    TYPE_WHAT,
    TYPE_WHEN,
    TYPE_WHERE,
    TYPE_WHY,
    TYPE_HOW,
  ];

  static final $core.Map<$core.int, Concept_Type> _byValue = $pb.ProtobufEnum.initByValue(values);
  static Concept_Type? valueOf($core.int value) => _byValue[value];

  const Concept_Type._($core.int v, $core.String n) : super(v, n);
}


const _omitEnumNames = $core.bool.fromEnvironment('protobuf.omit_enum_names');
