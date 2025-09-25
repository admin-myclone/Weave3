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

import 'context.pbenum.dart';

export 'context.pbenum.dart';

class Context_Mind extends $pb.GeneratedMessage {
  factory Context_Mind({
    Context_Mind_Type? type,
    $core.double? value,
  }) {
    final $result = create();
    if (type != null) {
      $result.type = type;
    }
    if (value != null) {
      $result.value = value;
    }
    return $result;
  }
  Context_Mind._() : super();
  factory Context_Mind.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Context_Mind.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Context.Mind', package: const $pb.PackageName(_omitMessageNames ? '' : 'weave.v1'), createEmptyInstance: create)
    ..e<Context_Mind_Type>(1, _omitFieldNames ? '' : 'type', $pb.PbFieldType.OE, defaultOrMaker: Context_Mind_Type.TYPE_UNSPECIFIED, valueOf: Context_Mind_Type.valueOf, enumValues: Context_Mind_Type.values)
    ..a<$core.double>(2, _omitFieldNames ? '' : 'value', $pb.PbFieldType.OF)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Context_Mind clone() => Context_Mind()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Context_Mind copyWith(void Function(Context_Mind) updates) => super.copyWith((message) => updates(message as Context_Mind)) as Context_Mind;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Context_Mind create() => Context_Mind._();
  Context_Mind createEmptyInstance() => create();
  static $pb.PbList<Context_Mind> createRepeated() => $pb.PbList<Context_Mind>();
  @$core.pragma('dart2js:noInline')
  static Context_Mind getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Context_Mind>(create);
  static Context_Mind? _defaultInstance;

  @$pb.TagNumber(1)
  Context_Mind_Type get type => $_getN(0);
  @$pb.TagNumber(1)
  set type(Context_Mind_Type v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasType() => $_has(0);
  @$pb.TagNumber(1)
  void clearType() => clearField(1);

  @$pb.TagNumber(2)
  $core.double get value => $_getN(1);
  @$pb.TagNumber(2)
  set value($core.double v) { $_setFloat(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasValue() => $_has(1);
  @$pb.TagNumber(2)
  void clearValue() => clearField(2);
}

class Context_Body extends $pb.GeneratedMessage {
  factory Context_Body({
    Context_Body_Type? type,
    $core.double? value,
  }) {
    final $result = create();
    if (type != null) {
      $result.type = type;
    }
    if (value != null) {
      $result.value = value;
    }
    return $result;
  }
  Context_Body._() : super();
  factory Context_Body.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Context_Body.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Context.Body', package: const $pb.PackageName(_omitMessageNames ? '' : 'weave.v1'), createEmptyInstance: create)
    ..e<Context_Body_Type>(1, _omitFieldNames ? '' : 'type', $pb.PbFieldType.OE, defaultOrMaker: Context_Body_Type.TYPE_UNSPECIFIED, valueOf: Context_Body_Type.valueOf, enumValues: Context_Body_Type.values)
    ..a<$core.double>(2, _omitFieldNames ? '' : 'value', $pb.PbFieldType.OF)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Context_Body clone() => Context_Body()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Context_Body copyWith(void Function(Context_Body) updates) => super.copyWith((message) => updates(message as Context_Body)) as Context_Body;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Context_Body create() => Context_Body._();
  Context_Body createEmptyInstance() => create();
  static $pb.PbList<Context_Body> createRepeated() => $pb.PbList<Context_Body>();
  @$core.pragma('dart2js:noInline')
  static Context_Body getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Context_Body>(create);
  static Context_Body? _defaultInstance;

  @$pb.TagNumber(1)
  Context_Body_Type get type => $_getN(0);
  @$pb.TagNumber(1)
  set type(Context_Body_Type v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasType() => $_has(0);
  @$pb.TagNumber(1)
  void clearType() => clearField(1);

  @$pb.TagNumber(2)
  $core.double get value => $_getN(1);
  @$pb.TagNumber(2)
  set value($core.double v) { $_setFloat(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasValue() => $_has(1);
  @$pb.TagNumber(2)
  void clearValue() => clearField(2);
}

class Context extends $pb.GeneratedMessage {
  factory Context({
    $core.Iterable<Context_Mind>? mind,
    $core.Iterable<Context_Body>? body,
  }) {
    final $result = create();
    if (mind != null) {
      $result.mind.addAll(mind);
    }
    if (body != null) {
      $result.body.addAll(body);
    }
    return $result;
  }
  Context._() : super();
  factory Context.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Context.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Context', package: const $pb.PackageName(_omitMessageNames ? '' : 'weave.v1'), createEmptyInstance: create)
    ..pc<Context_Mind>(1, _omitFieldNames ? '' : 'mind', $pb.PbFieldType.PM, subBuilder: Context_Mind.create)
    ..pc<Context_Body>(2, _omitFieldNames ? '' : 'body', $pb.PbFieldType.PM, subBuilder: Context_Body.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Context clone() => Context()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Context copyWith(void Function(Context) updates) => super.copyWith((message) => updates(message as Context)) as Context;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Context create() => Context._();
  Context createEmptyInstance() => create();
  static $pb.PbList<Context> createRepeated() => $pb.PbList<Context>();
  @$core.pragma('dart2js:noInline')
  static Context getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Context>(create);
  static Context? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<Context_Mind> get mind => $_getList(0);

  @$pb.TagNumber(2)
  $core.List<Context_Body> get body => $_getList(1);
}


const _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
