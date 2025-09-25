//
//  Generated code. Do not modify.
//  source: weave/v1/tag.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class Tag_Type extends $pb.ProtobufEnum {
  static const Tag_Type TYPE_UNSPECIFIED = Tag_Type._(0, _omitEnumNames ? '' : 'TYPE_UNSPECIFIED');
  static const Tag_Type TYPE_PERSONAL_RELATIONSHIPS = Tag_Type._(1, _omitEnumNames ? '' : 'TYPE_PERSONAL_RELATIONSHIPS');
  static const Tag_Type TYPE_PLACES_CULTURAL_EVENTS = Tag_Type._(2, _omitEnumNames ? '' : 'TYPE_PLACES_CULTURAL_EVENTS');
  static const Tag_Type TYPE_GOALS_PERSONAL_GROWTH = Tag_Type._(3, _omitEnumNames ? '' : 'TYPE_GOALS_PERSONAL_GROWTH');
  static const Tag_Type TYPE_HEALTH_LIFESTYLE = Tag_Type._(4, _omitEnumNames ? '' : 'TYPE_HEALTH_LIFESTYLE');
  static const Tag_Type TYPE_WORK_PROFESSIONAL_DEVELOPMENT = Tag_Type._(5, _omitEnumNames ? '' : 'TYPE_WORK_PROFESSIONAL_DEVELOPMENT');
  static const Tag_Type TYPE_CREATIVE_EXPRESSIVE_ACTIVITIES = Tag_Type._(6, _omitEnumNames ? '' : 'TYPE_CREATIVE_EXPRESSIVE_ACTIVITIES');
  static const Tag_Type TYPE_MEDIA_TECHNOLOGY = Tag_Type._(7, _omitEnumNames ? '' : 'TYPE_MEDIA_TECHNOLOGY');
  static const Tag_Type TYPE_FINANCIAL_ECONOMIC = Tag_Type._(8, _omitEnumNames ? '' : 'TYPE_FINANCIAL_ECONOMIC');
  static const Tag_Type TYPE_SPIRITUAL_ENVIRONMENTAL = Tag_Type._(9, _omitEnumNames ? '' : 'TYPE_SPIRITUAL_ENVIRONMENTAL');
  static const Tag_Type TYPE_SOCIAL_COMMUNITY_ENGAGEMENT = Tag_Type._(10, _omitEnumNames ? '' : 'TYPE_SOCIAL_COMMUNITY_ENGAGEMENT');
  static const Tag_Type TYPE_POLITICAL_VIEWS = Tag_Type._(11, _omitEnumNames ? '' : 'TYPE_POLITICAL_VIEWS');

  static const $core.List<Tag_Type> values = <Tag_Type> [
    TYPE_UNSPECIFIED,
    TYPE_PERSONAL_RELATIONSHIPS,
    TYPE_PLACES_CULTURAL_EVENTS,
    TYPE_GOALS_PERSONAL_GROWTH,
    TYPE_HEALTH_LIFESTYLE,
    TYPE_WORK_PROFESSIONAL_DEVELOPMENT,
    TYPE_CREATIVE_EXPRESSIVE_ACTIVITIES,
    TYPE_MEDIA_TECHNOLOGY,
    TYPE_FINANCIAL_ECONOMIC,
    TYPE_SPIRITUAL_ENVIRONMENTAL,
    TYPE_SOCIAL_COMMUNITY_ENGAGEMENT,
    TYPE_POLITICAL_VIEWS,
  ];

  static final $core.Map<$core.int, Tag_Type> _byValue = $pb.ProtobufEnum.initByValue(values);
  static Tag_Type? valueOf($core.int value) => _byValue[value];

  const Tag_Type._($core.int v, $core.String n) : super(v, n);
}


const _omitEnumNames = $core.bool.fromEnvironment('protobuf.omit_enum_names');
