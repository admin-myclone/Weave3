//
//  Generated code. Do not modify.
//  source: weave/v1/spindle.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import '../../google/protobuf/timestamp.pb.dart' as $3;

class RQuery extends $pb.GeneratedMessage {
  factory RQuery({
    $core.String? repr,
    $core.Iterable<$core.String>? queries,
    $3.Timestamp? startTs,
    $3.Timestamp? endTs,
  }) {
    final $result = create();
    if (repr != null) {
      $result.repr = repr;
    }
    if (queries != null) {
      $result.queries.addAll(queries);
    }
    if (startTs != null) {
      $result.startTs = startTs;
    }
    if (endTs != null) {
      $result.endTs = endTs;
    }
    return $result;
  }
  RQuery._() : super();
  factory RQuery.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory RQuery.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RQuery', package: const $pb.PackageName(_omitMessageNames ? '' : 'weave.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'repr')
    ..pPS(2, _omitFieldNames ? '' : 'queries')
    ..aOM<$3.Timestamp>(3, _omitFieldNames ? '' : 'startTs', subBuilder: $3.Timestamp.create)
    ..aOM<$3.Timestamp>(4, _omitFieldNames ? '' : 'endTs', subBuilder: $3.Timestamp.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  RQuery clone() => RQuery()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  RQuery copyWith(void Function(RQuery) updates) => super.copyWith((message) => updates(message as RQuery)) as RQuery;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RQuery create() => RQuery._();
  RQuery createEmptyInstance() => create();
  static $pb.PbList<RQuery> createRepeated() => $pb.PbList<RQuery>();
  @$core.pragma('dart2js:noInline')
  static RQuery getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RQuery>(create);
  static RQuery? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get repr => $_getSZ(0);
  @$pb.TagNumber(1)
  set repr($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasRepr() => $_has(0);
  @$pb.TagNumber(1)
  void clearRepr() => clearField(1);

  @$pb.TagNumber(2)
  $core.List<$core.String> get queries => $_getList(1);

  @$pb.TagNumber(3)
  $3.Timestamp get startTs => $_getN(2);
  @$pb.TagNumber(3)
  set startTs($3.Timestamp v) { setField(3, v); }
  @$pb.TagNumber(3)
  $core.bool hasStartTs() => $_has(2);
  @$pb.TagNumber(3)
  void clearStartTs() => clearField(3);
  @$pb.TagNumber(3)
  $3.Timestamp ensureStartTs() => $_ensure(2);

  @$pb.TagNumber(4)
  $3.Timestamp get endTs => $_getN(3);
  @$pb.TagNumber(4)
  set endTs($3.Timestamp v) { setField(4, v); }
  @$pb.TagNumber(4)
  $core.bool hasEndTs() => $_has(3);
  @$pb.TagNumber(4)
  void clearEndTs() => clearField(4);
  @$pb.TagNumber(4)
  $3.Timestamp ensureEndTs() => $_ensure(3);
}


const _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
