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

import 'concept.pbenum.dart';

export 'concept.pbenum.dart';

class Concept extends $pb.GeneratedMessage {
  factory Concept({
    Concept_Type? type,
    $core.String? concept,
    $core.Iterable<$core.String>? attributes,
    $core.Iterable<$core.String>? synonyms,
  }) {
    final $result = create();
    if (type != null) {
      $result.type = type;
    }
    if (concept != null) {
      $result.concept = concept;
    }
    if (attributes != null) {
      $result.attributes.addAll(attributes);
    }
    if (synonyms != null) {
      $result.synonyms.addAll(synonyms);
    }
    return $result;
  }
  Concept._() : super();
  factory Concept.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Concept.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Concept', package: const $pb.PackageName(_omitMessageNames ? '' : 'weave.v1'), createEmptyInstance: create)
    ..e<Concept_Type>(1, _omitFieldNames ? '' : 'type', $pb.PbFieldType.OE, defaultOrMaker: Concept_Type.TYPE_UNSPECIFIED, valueOf: Concept_Type.valueOf, enumValues: Concept_Type.values)
    ..aOS(2, _omitFieldNames ? '' : 'concept')
    ..pPS(3, _omitFieldNames ? '' : 'attributes')
    ..pPS(4, _omitFieldNames ? '' : 'synonyms')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Concept clone() => Concept()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Concept copyWith(void Function(Concept) updates) => super.copyWith((message) => updates(message as Concept)) as Concept;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Concept create() => Concept._();
  Concept createEmptyInstance() => create();
  static $pb.PbList<Concept> createRepeated() => $pb.PbList<Concept>();
  @$core.pragma('dart2js:noInline')
  static Concept getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Concept>(create);
  static Concept? _defaultInstance;

  @$pb.TagNumber(1)
  Concept_Type get type => $_getN(0);
  @$pb.TagNumber(1)
  set type(Concept_Type v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasType() => $_has(0);
  @$pb.TagNumber(1)
  void clearType() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get concept => $_getSZ(1);
  @$pb.TagNumber(2)
  set concept($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasConcept() => $_has(1);
  @$pb.TagNumber(2)
  void clearConcept() => clearField(2);

  @$pb.TagNumber(3)
  $core.List<$core.String> get attributes => $_getList(2);

  @$pb.TagNumber(4)
  $core.List<$core.String> get synonyms => $_getList(3);
}


const _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
