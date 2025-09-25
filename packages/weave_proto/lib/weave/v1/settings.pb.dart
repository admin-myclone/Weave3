//
//  Generated code. Do not modify.
//  source: weave/v1/settings.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class Safe extends $pb.GeneratedMessage {
  factory Safe({
    $core.String? openaiApiKey,
  }) {
    final $result = create();
    if (openaiApiKey != null) {
      $result.openaiApiKey = openaiApiKey;
    }
    return $result;
  }
  Safe._() : super();
  factory Safe.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Safe.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Safe', package: const $pb.PackageName(_omitMessageNames ? '' : 'weave.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'openaiApiKey')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Safe clone() => Safe()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Safe copyWith(void Function(Safe) updates) => super.copyWith((message) => updates(message as Safe)) as Safe;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Safe create() => Safe._();
  Safe createEmptyInstance() => create();
  static $pb.PbList<Safe> createRepeated() => $pb.PbList<Safe>();
  @$core.pragma('dart2js:noInline')
  static Safe getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Safe>(create);
  static Safe? _defaultInstance;

  /// The API key for the OpenAI API.
  @$pb.TagNumber(1)
  $core.String get openaiApiKey => $_getSZ(0);
  @$pb.TagNumber(1)
  set openaiApiKey($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasOpenaiApiKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearOpenaiApiKey() => clearField(1);
}

class Personal extends $pb.GeneratedMessage {
  factory Personal({
    $core.String? language,
  }) {
    final $result = create();
    if (language != null) {
      $result.language = language;
    }
    return $result;
  }
  Personal._() : super();
  factory Personal.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Personal.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Personal', package: const $pb.PackageName(_omitMessageNames ? '' : 'weave.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'language')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Personal clone() => Personal()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Personal copyWith(void Function(Personal) updates) => super.copyWith((message) => updates(message as Personal)) as Personal;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Personal create() => Personal._();
  Personal createEmptyInstance() => create();
  static $pb.PbList<Personal> createRepeated() => $pb.PbList<Personal>();
  @$core.pragma('dart2js:noInline')
  static Personal getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Personal>(create);
  static Personal? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get language => $_getSZ(0);
  @$pb.TagNumber(1)
  set language($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasLanguage() => $_has(0);
  @$pb.TagNumber(1)
  void clearLanguage() => clearField(1);
}


const _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
