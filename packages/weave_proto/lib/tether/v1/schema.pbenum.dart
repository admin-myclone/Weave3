//
//  Generated code. Do not modify.
//  source: tether/v1/schema.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

/// The origin of the sense.
class Sense_Origin extends $pb.ProtobufEnum {
  static const Sense_Origin ORIGIN_UNSPECIFIED = Sense_Origin._(0, _omitEnumNames ? '' : 'ORIGIN_UNSPECIFIED');
  static const Sense_Origin ORIGIN_USER = Sense_Origin._(1, _omitEnumNames ? '' : 'ORIGIN_USER');
  static const Sense_Origin ORIGIN_CLONE = Sense_Origin._(2, _omitEnumNames ? '' : 'ORIGIN_CLONE');
  static const Sense_Origin ORIGIN_SYSTEM = Sense_Origin._(3, _omitEnumNames ? '' : 'ORIGIN_SYSTEM');

  static const $core.List<Sense_Origin> values = <Sense_Origin> [
    ORIGIN_UNSPECIFIED,
    ORIGIN_USER,
    ORIGIN_CLONE,
    ORIGIN_SYSTEM,
  ];

  static final $core.Map<$core.int, Sense_Origin> _byValue = $pb.ProtobufEnum.initByValue(values);
  static Sense_Origin? valueOf($core.int value) => _byValue[value];

  const Sense_Origin._($core.int v, $core.String n) : super(v, n);
}

/// The type of the sense.
class Sense_Type extends $pb.ProtobufEnum {
  static const Sense_Type TYPE_UNSPECIFIED = Sense_Type._(0, _omitEnumNames ? '' : 'TYPE_UNSPECIFIED');
  static const Sense_Type TYPE_TEXT = Sense_Type._(1, _omitEnumNames ? '' : 'TYPE_TEXT');
  static const Sense_Type TYPE_AUDIO = Sense_Type._(2, _omitEnumNames ? '' : 'TYPE_AUDIO');
  static const Sense_Type TYPE_IMAGE = Sense_Type._(3, _omitEnumNames ? '' : 'TYPE_IMAGE');
  static const Sense_Type TYPE_POSITIONS = Sense_Type._(4, _omitEnumNames ? '' : 'TYPE_POSITIONS');
  static const Sense_Type TYPE_HEALTH = Sense_Type._(5, _omitEnumNames ? '' : 'TYPE_HEALTH');

  static const $core.List<Sense_Type> values = <Sense_Type> [
    TYPE_UNSPECIFIED,
    TYPE_TEXT,
    TYPE_AUDIO,
    TYPE_IMAGE,
    TYPE_POSITIONS,
    TYPE_HEALTH,
  ];

  static final $core.Map<$core.int, Sense_Type> _byValue = $pb.ProtobufEnum.initByValue(values);
  static Sense_Type? valueOf($core.int value) => _byValue[value];

  const Sense_Type._($core.int v, $core.String n) : super(v, n);
}

/// The echo status of the sense.
class Sense_EchoStatus extends $pb.ProtobufEnum {
  static const Sense_EchoStatus ECHO_STATUS_UNSPECIFIED = Sense_EchoStatus._(0, _omitEnumNames ? '' : 'ECHO_STATUS_UNSPECIFIED');
  static const Sense_EchoStatus ECHO_STATUS_SUCCESS = Sense_EchoStatus._(1, _omitEnumNames ? '' : 'ECHO_STATUS_SUCCESS');
  static const Sense_EchoStatus ECHO_STATUS_FAILURE = Sense_EchoStatus._(2, _omitEnumNames ? '' : 'ECHO_STATUS_FAILURE');

  static const $core.List<Sense_EchoStatus> values = <Sense_EchoStatus> [
    ECHO_STATUS_UNSPECIFIED,
    ECHO_STATUS_SUCCESS,
    ECHO_STATUS_FAILURE,
  ];

  static final $core.Map<$core.int, Sense_EchoStatus> _byValue = $pb.ProtobufEnum.initByValue(values);
  static Sense_EchoStatus? valueOf($core.int value) => _byValue[value];

  const Sense_EchoStatus._($core.int v, $core.String n) : super(v, n);
}


const _omitEnumNames = $core.bool.fromEnvironment('protobuf.omit_enum_names');
