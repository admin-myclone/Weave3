//
//  Generated code. Do not modify.
//  source: weave/v1/bale.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

/// The transcriber that produced this transcription.
class Txt_Transcriber extends $pb.ProtobufEnum {
  static const Txt_Transcriber TRANSCRIBER_UNSPECIFIED = Txt_Transcriber._(0, _omitEnumNames ? '' : 'TRANSCRIBER_UNSPECIFIED');
  static const Txt_Transcriber TRANSCRIBER_LOCAL = Txt_Transcriber._(1, _omitEnumNames ? '' : 'TRANSCRIBER_LOCAL');
  static const Txt_Transcriber TRANSCRIBER_WHISPER = Txt_Transcriber._(2, _omitEnumNames ? '' : 'TRANSCRIBER_WHISPER');

  static const $core.List<Txt_Transcriber> values = <Txt_Transcriber> [
    TRANSCRIBER_UNSPECIFIED,
    TRANSCRIBER_LOCAL,
    TRANSCRIBER_WHISPER,
  ];

  static final $core.Map<$core.int, Txt_Transcriber> _byValue = $pb.ProtobufEnum.initByValue(values);
  static Txt_Transcriber? valueOf($core.int value) => _byValue[value];

  const Txt_Transcriber._($core.int v, $core.String n) : super(v, n);
}

/// The state of the thot.
class Thot_State extends $pb.ProtobufEnum {
  static const Thot_State STATE_UNSPECIFIED = Thot_State._(0, _omitEnumNames ? '' : 'STATE_UNSPECIFIED');
  static const Thot_State STATE_IDLE = Thot_State._(1, _omitEnumNames ? '' : 'STATE_IDLE');
  static const Thot_State STATE_SPINNING = Thot_State._(2, _omitEnumNames ? '' : 'STATE_SPINNING');
  static const Thot_State STATE_PAUSED = Thot_State._(3, _omitEnumNames ? '' : 'STATE_PAUSED');
  static const Thot_State STATE_STOPPED = Thot_State._(4, _omitEnumNames ? '' : 'STATE_STOPPED');

  static const $core.List<Thot_State> values = <Thot_State> [
    STATE_UNSPECIFIED,
    STATE_IDLE,
    STATE_SPINNING,
    STATE_PAUSED,
    STATE_STOPPED,
  ];

  static final $core.Map<$core.int, Thot_State> _byValue = $pb.ProtobufEnum.initByValue(values);
  static Thot_State? valueOf($core.int value) => _byValue[value];

  const Thot_State._($core.int v, $core.String n) : super(v, n);
}

class Thot_Type extends $pb.ProtobufEnum {
  static const Thot_Type TYPE_UNSPECIFIED = Thot_Type._(0, _omitEnumNames ? '' : 'TYPE_UNSPECIFIED');
  static const Thot_Type TYPE_WEEKLY_SUMMARY = Thot_Type._(1, _omitEnumNames ? '' : 'TYPE_WEEKLY_SUMMARY');
  static const Thot_Type TYPE_CHAT = Thot_Type._(2, _omitEnumNames ? '' : 'TYPE_CHAT');

  static const $core.List<Thot_Type> values = <Thot_Type> [
    TYPE_UNSPECIFIED,
    TYPE_WEEKLY_SUMMARY,
    TYPE_CHAT,
  ];

  static final $core.Map<$core.int, Thot_Type> _byValue = $pb.ProtobufEnum.initByValue(values);
  static Thot_Type? valueOf($core.int value) => _byValue[value];

  const Thot_Type._($core.int v, $core.String n) : super(v, n);
}

/// Postprocessing of thot
class Thot_Lite_PostProcessing extends $pb.ProtobufEnum {
  static const Thot_Lite_PostProcessing POST_PROCESSING_UNSPECIFIED = Thot_Lite_PostProcessing._(0, _omitEnumNames ? '' : 'POST_PROCESSING_UNSPECIFIED');
  static const Thot_Lite_PostProcessing POST_PROCESSING_WHISPER = Thot_Lite_PostProcessing._(1, _omitEnumNames ? '' : 'POST_PROCESSING_WHISPER');
  static const Thot_Lite_PostProcessing POST_PROCESSING_EMBEDDING = Thot_Lite_PostProcessing._(2, _omitEnumNames ? '' : 'POST_PROCESSING_EMBEDDING');
  static const Thot_Lite_PostProcessing POST_PROCESSING_ANNOTATION = Thot_Lite_PostProcessing._(4, _omitEnumNames ? '' : 'POST_PROCESSING_ANNOTATION');
  static const Thot_Lite_PostProcessing POST_PROCESSING_HUMAN_TOUCH = Thot_Lite_PostProcessing._(8, _omitEnumNames ? '' : 'POST_PROCESSING_HUMAN_TOUCH');

  static const $core.List<Thot_Lite_PostProcessing> values = <Thot_Lite_PostProcessing> [
    POST_PROCESSING_UNSPECIFIED,
    POST_PROCESSING_WHISPER,
    POST_PROCESSING_EMBEDDING,
    POST_PROCESSING_ANNOTATION,
    POST_PROCESSING_HUMAN_TOUCH,
  ];

  static final $core.Map<$core.int, Thot_Lite_PostProcessing> _byValue = $pb.ProtobufEnum.initByValue(values);
  static Thot_Lite_PostProcessing? valueOf($core.int value) => _byValue[value];

  const Thot_Lite_PostProcessing._($core.int v, $core.String n) : super(v, n);
}


const _omitEnumNames = $core.bool.fromEnvironment('protobuf.omit_enum_names');
