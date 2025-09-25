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

import 'tag.pbenum.dart';

export 'tag.pbenum.dart';

class Tag extends $pb.GeneratedMessage {
  factory Tag({
    Tag_Type? type,
    $core.int? startWord,
    $core.int? endWord,
    $core.double? centrality,
  }) {
    final $result = create();
    if (type != null) {
      $result.type = type;
    }
    if (startWord != null) {
      $result.startWord = startWord;
    }
    if (endWord != null) {
      $result.endWord = endWord;
    }
    if (centrality != null) {
      $result.centrality = centrality;
    }
    return $result;
  }
  Tag._() : super();
  factory Tag.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Tag.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Tag', package: const $pb.PackageName(_omitMessageNames ? '' : 'weave.v1'), createEmptyInstance: create)
    ..e<Tag_Type>(1, _omitFieldNames ? '' : 'type', $pb.PbFieldType.OE, defaultOrMaker: Tag_Type.TYPE_UNSPECIFIED, valueOf: Tag_Type.valueOf, enumValues: Tag_Type.values)
    ..a<$core.int>(3, _omitFieldNames ? '' : 'startWord', $pb.PbFieldType.OU3)
    ..a<$core.int>(4, _omitFieldNames ? '' : 'endWord', $pb.PbFieldType.OU3)
    ..a<$core.double>(5, _omitFieldNames ? '' : 'centrality', $pb.PbFieldType.OF)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Tag clone() => Tag()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Tag copyWith(void Function(Tag) updates) => super.copyWith((message) => updates(message as Tag)) as Tag;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Tag create() => Tag._();
  Tag createEmptyInstance() => create();
  static $pb.PbList<Tag> createRepeated() => $pb.PbList<Tag>();
  @$core.pragma('dart2js:noInline')
  static Tag getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Tag>(create);
  static Tag? _defaultInstance;

  @$pb.TagNumber(1)
  Tag_Type get type => $_getN(0);
  @$pb.TagNumber(1)
  set type(Tag_Type v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasType() => $_has(0);
  @$pb.TagNumber(1)
  void clearType() => clearField(1);

  @$pb.TagNumber(3)
  $core.int get startWord => $_getIZ(1);
  @$pb.TagNumber(3)
  set startWord($core.int v) { $_setUnsignedInt32(1, v); }
  @$pb.TagNumber(3)
  $core.bool hasStartWord() => $_has(1);
  @$pb.TagNumber(3)
  void clearStartWord() => clearField(3);

  @$pb.TagNumber(4)
  $core.int get endWord => $_getIZ(2);
  @$pb.TagNumber(4)
  set endWord($core.int v) { $_setUnsignedInt32(2, v); }
  @$pb.TagNumber(4)
  $core.bool hasEndWord() => $_has(2);
  @$pb.TagNumber(4)
  void clearEndWord() => clearField(4);

  @$pb.TagNumber(5)
  $core.double get centrality => $_getN(3);
  @$pb.TagNumber(5)
  set centrality($core.double v) { $_setFloat(3, v); }
  @$pb.TagNumber(5)
  $core.bool hasCentrality() => $_has(3);
  @$pb.TagNumber(5)
  void clearCentrality() => clearField(5);
}


const _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
