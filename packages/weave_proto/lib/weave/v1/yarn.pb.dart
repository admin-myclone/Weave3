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

import '../../google/protobuf/timestamp.pb.dart' as $3;
import 'yarn.pbenum.dart';

export 'yarn.pbenum.dart';

class Yarn extends $pb.GeneratedMessage {
  factory Yarn({
    $core.String? id,
    $core.String? title,
    $core.String? prompt,
    Yarn_Cycle? cycle,
    $3.Timestamp? startDate,
    $3.Timestamp? endDate,
  }) {
    final $result = create();
    if (id != null) {
      $result.id = id;
    }
    if (title != null) {
      $result.title = title;
    }
    if (prompt != null) {
      $result.prompt = prompt;
    }
    if (cycle != null) {
      $result.cycle = cycle;
    }
    if (startDate != null) {
      $result.startDate = startDate;
    }
    if (endDate != null) {
      $result.endDate = endDate;
    }
    return $result;
  }
  Yarn._() : super();
  factory Yarn.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Yarn.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Yarn', package: const $pb.PackageName(_omitMessageNames ? '' : 'weave.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'title')
    ..aOS(3, _omitFieldNames ? '' : 'prompt')
    ..e<Yarn_Cycle>(4, _omitFieldNames ? '' : 'cycle', $pb.PbFieldType.OE, defaultOrMaker: Yarn_Cycle.CYCLE_UNSPECIFIED, valueOf: Yarn_Cycle.valueOf, enumValues: Yarn_Cycle.values)
    ..aOM<$3.Timestamp>(5, _omitFieldNames ? '' : 'startDate', subBuilder: $3.Timestamp.create)
    ..aOM<$3.Timestamp>(6, _omitFieldNames ? '' : 'endDate', subBuilder: $3.Timestamp.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Yarn clone() => Yarn()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Yarn copyWith(void Function(Yarn) updates) => super.copyWith((message) => updates(message as Yarn)) as Yarn;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Yarn create() => Yarn._();
  Yarn createEmptyInstance() => create();
  static $pb.PbList<Yarn> createRepeated() => $pb.PbList<Yarn>();
  @$core.pragma('dart2js:noInline')
  static Yarn getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Yarn>(create);
  static Yarn? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get title => $_getSZ(1);
  @$pb.TagNumber(2)
  set title($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasTitle() => $_has(1);
  @$pb.TagNumber(2)
  void clearTitle() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get prompt => $_getSZ(2);
  @$pb.TagNumber(3)
  set prompt($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasPrompt() => $_has(2);
  @$pb.TagNumber(3)
  void clearPrompt() => clearField(3);

  @$pb.TagNumber(4)
  Yarn_Cycle get cycle => $_getN(3);
  @$pb.TagNumber(4)
  set cycle(Yarn_Cycle v) { setField(4, v); }
  @$pb.TagNumber(4)
  $core.bool hasCycle() => $_has(3);
  @$pb.TagNumber(4)
  void clearCycle() => clearField(4);

  /// These are in UTC. It exists only to extract the date.
  @$pb.TagNumber(5)
  $3.Timestamp get startDate => $_getN(4);
  @$pb.TagNumber(5)
  set startDate($3.Timestamp v) { setField(5, v); }
  @$pb.TagNumber(5)
  $core.bool hasStartDate() => $_has(4);
  @$pb.TagNumber(5)
  void clearStartDate() => clearField(5);
  @$pb.TagNumber(5)
  $3.Timestamp ensureStartDate() => $_ensure(4);

  @$pb.TagNumber(6)
  $3.Timestamp get endDate => $_getN(5);
  @$pb.TagNumber(6)
  set endDate($3.Timestamp v) { setField(6, v); }
  @$pb.TagNumber(6)
  $core.bool hasEndDate() => $_has(5);
  @$pb.TagNumber(6)
  void clearEndDate() => clearField(6);
  @$pb.TagNumber(6)
  $3.Timestamp ensureEndDate() => $_ensure(5);
}

/// TODO: Create a generic String message.
class WeeklySummaryResponse extends $pb.GeneratedMessage {
  factory WeeklySummaryResponse({
    $core.String? storeResponse,
  }) {
    final $result = create();
    if (storeResponse != null) {
      $result.storeResponse = storeResponse;
    }
    return $result;
  }
  WeeklySummaryResponse._() : super();
  factory WeeklySummaryResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory WeeklySummaryResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WeeklySummaryResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'weave.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'storeResponse')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  WeeklySummaryResponse clone() => WeeklySummaryResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  WeeklySummaryResponse copyWith(void Function(WeeklySummaryResponse) updates) => super.copyWith((message) => updates(message as WeeklySummaryResponse)) as WeeklySummaryResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static WeeklySummaryResponse create() => WeeklySummaryResponse._();
  WeeklySummaryResponse createEmptyInstance() => create();
  static $pb.PbList<WeeklySummaryResponse> createRepeated() => $pb.PbList<WeeklySummaryResponse>();
  @$core.pragma('dart2js:noInline')
  static WeeklySummaryResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WeeklySummaryResponse>(create);
  static WeeklySummaryResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get storeResponse => $_getSZ(0);
  @$pb.TagNumber(1)
  set storeResponse($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasStoreResponse() => $_has(0);
  @$pb.TagNumber(1)
  void clearStoreResponse() => clearField(1);
}

class TodoResponse extends $pb.GeneratedMessage {
  factory TodoResponse({
    $core.Iterable<$core.String>? pendinglist,
    $core.Iterable<$core.String>? donelist,
  }) {
    final $result = create();
    if (pendinglist != null) {
      $result.pendinglist.addAll(pendinglist);
    }
    if (donelist != null) {
      $result.donelist.addAll(donelist);
    }
    return $result;
  }
  TodoResponse._() : super();
  factory TodoResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory TodoResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'TodoResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'weave.v1'), createEmptyInstance: create)
    ..pPS(1, _omitFieldNames ? '' : 'pendinglist')
    ..pPS(2, _omitFieldNames ? '' : 'donelist')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  TodoResponse clone() => TodoResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  TodoResponse copyWith(void Function(TodoResponse) updates) => super.copyWith((message) => updates(message as TodoResponse)) as TodoResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TodoResponse create() => TodoResponse._();
  TodoResponse createEmptyInstance() => create();
  static $pb.PbList<TodoResponse> createRepeated() => $pb.PbList<TodoResponse>();
  @$core.pragma('dart2js:noInline')
  static TodoResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TodoResponse>(create);
  static TodoResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.String> get pendinglist => $_getList(0);

  @$pb.TagNumber(2)
  $core.List<$core.String> get donelist => $_getList(1);
}


const _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
