//
//  Generated code. Do not modify.
//  source: weave/v1/block.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import '../../google/protobuf/timestamp.pb.dart' as $3;
import '../../tether/v1/schema.pb.dart' as $6;
import '../../tether/v1/schema.pbenum.dart' as $6;

class Blob extends $pb.GeneratedMessage {
  factory Blob({
    $3.Timestamp? peher,
    $core.Iterable<$6.Sense>? senses,
  }) {
    final $result = create();
    if (peher != null) {
      $result.peher = peher;
    }
    if (senses != null) {
      $result.senses.addAll(senses);
    }
    return $result;
  }
  Blob._() : super();
  factory Blob.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Blob.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Blob', package: const $pb.PackageName(_omitMessageNames ? '' : 'weave.v1'), createEmptyInstance: create)
    ..aOM<$3.Timestamp>(1, _omitFieldNames ? '' : 'peher', subBuilder: $3.Timestamp.create)
    ..pc<$6.Sense>(2, _omitFieldNames ? '' : 'senses', $pb.PbFieldType.PM, subBuilder: $6.Sense.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Blob clone() => Blob()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Blob copyWith(void Function(Blob) updates) => super.copyWith((message) => updates(message as Blob)) as Blob;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Blob create() => Blob._();
  Blob createEmptyInstance() => create();
  static $pb.PbList<Blob> createRepeated() => $pb.PbList<Blob>();
  @$core.pragma('dart2js:noInline')
  static Blob getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Blob>(create);
  static Blob? _defaultInstance;

  /// The peher of the block.
  @$pb.TagNumber(1)
  $3.Timestamp get peher => $_getN(0);
  @$pb.TagNumber(1)
  set peher($3.Timestamp v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasPeher() => $_has(0);
  @$pb.TagNumber(1)
  void clearPeher() => clearField(1);
  @$pb.TagNumber(1)
  $3.Timestamp ensurePeher() => $_ensure(0);

  /// The senses in the block.
  /// Sorted by the sense's "path|updatedAt".
  @$pb.TagNumber(2)
  $core.List<$6.Sense> get senses => $_getList(1);
}

/// The hashes of the senses in the block.
class Block_Hash extends $pb.GeneratedMessage {
  factory Block_Hash({
    $core.String? sensePath,
    $core.String? hash,
    $6.Sense_Type? type,
    $6.Sense_EchoStatus? echoStatus,
    $6.Sense_Origin? origin,
  }) {
    final $result = create();
    if (sensePath != null) {
      $result.sensePath = sensePath;
    }
    if (hash != null) {
      $result.hash = hash;
    }
    if (type != null) {
      $result.type = type;
    }
    if (echoStatus != null) {
      $result.echoStatus = echoStatus;
    }
    if (origin != null) {
      $result.origin = origin;
    }
    return $result;
  }
  Block_Hash._() : super();
  factory Block_Hash.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Block_Hash.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Block.Hash', package: const $pb.PackageName(_omitMessageNames ? '' : 'weave.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'sensePath')
    ..aOS(2, _omitFieldNames ? '' : 'hash')
    ..e<$6.Sense_Type>(3, _omitFieldNames ? '' : 'type', $pb.PbFieldType.OE, defaultOrMaker: $6.Sense_Type.TYPE_UNSPECIFIED, valueOf: $6.Sense_Type.valueOf, enumValues: $6.Sense_Type.values)
    ..e<$6.Sense_EchoStatus>(4, _omitFieldNames ? '' : 'echoStatus', $pb.PbFieldType.OE, defaultOrMaker: $6.Sense_EchoStatus.ECHO_STATUS_UNSPECIFIED, valueOf: $6.Sense_EchoStatus.valueOf, enumValues: $6.Sense_EchoStatus.values)
    ..e<$6.Sense_Origin>(5, _omitFieldNames ? '' : 'origin', $pb.PbFieldType.OE, defaultOrMaker: $6.Sense_Origin.ORIGIN_UNSPECIFIED, valueOf: $6.Sense_Origin.valueOf, enumValues: $6.Sense_Origin.values)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Block_Hash clone() => Block_Hash()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Block_Hash copyWith(void Function(Block_Hash) updates) => super.copyWith((message) => updates(message as Block_Hash)) as Block_Hash;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Block_Hash create() => Block_Hash._();
  Block_Hash createEmptyInstance() => create();
  static $pb.PbList<Block_Hash> createRepeated() => $pb.PbList<Block_Hash>();
  @$core.pragma('dart2js:noInline')
  static Block_Hash getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Block_Hash>(create);
  static Block_Hash? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sensePath => $_getSZ(0);
  @$pb.TagNumber(1)
  set sensePath($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasSensePath() => $_has(0);
  @$pb.TagNumber(1)
  void clearSensePath() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get hash => $_getSZ(1);
  @$pb.TagNumber(2)
  set hash($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasHash() => $_has(1);
  @$pb.TagNumber(2)
  void clearHash() => clearField(2);

  @$pb.TagNumber(3)
  $6.Sense_Type get type => $_getN(2);
  @$pb.TagNumber(3)
  set type($6.Sense_Type v) { setField(3, v); }
  @$pb.TagNumber(3)
  $core.bool hasType() => $_has(2);
  @$pb.TagNumber(3)
  void clearType() => clearField(3);

  @$pb.TagNumber(4)
  $6.Sense_EchoStatus get echoStatus => $_getN(3);
  @$pb.TagNumber(4)
  set echoStatus($6.Sense_EchoStatus v) { setField(4, v); }
  @$pb.TagNumber(4)
  $core.bool hasEchoStatus() => $_has(3);
  @$pb.TagNumber(4)
  void clearEchoStatus() => clearField(4);

  @$pb.TagNumber(5)
  $6.Sense_Origin get origin => $_getN(4);
  @$pb.TagNumber(5)
  set origin($6.Sense_Origin v) { setField(5, v); }
  @$pb.TagNumber(5)
  $core.bool hasOrigin() => $_has(4);
  @$pb.TagNumber(5)
  void clearOrigin() => clearField(5);
}

class Block extends $pb.GeneratedMessage {
  factory Block({
    $fixnum.Int64? index,
    $3.Timestamp? peher,
    $core.String? hash,
    $core.String? prevHash,
    $core.Iterable<Block_Hash>? senseHashes,
  }) {
    final $result = create();
    if (index != null) {
      $result.index = index;
    }
    if (peher != null) {
      $result.peher = peher;
    }
    if (hash != null) {
      $result.hash = hash;
    }
    if (prevHash != null) {
      $result.prevHash = prevHash;
    }
    if (senseHashes != null) {
      $result.senseHashes.addAll(senseHashes);
    }
    return $result;
  }
  Block._() : super();
  factory Block.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Block.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Block', package: const $pb.PackageName(_omitMessageNames ? '' : 'weave.v1'), createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'index')
    ..aOM<$3.Timestamp>(2, _omitFieldNames ? '' : 'peher', subBuilder: $3.Timestamp.create)
    ..aOS(3, _omitFieldNames ? '' : 'hash')
    ..aOS(4, _omitFieldNames ? '' : 'prevHash')
    ..pc<Block_Hash>(5, _omitFieldNames ? '' : 'senseHashes', $pb.PbFieldType.PM, subBuilder: Block_Hash.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Block clone() => Block()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Block copyWith(void Function(Block) updates) => super.copyWith((message) => updates(message as Block)) as Block;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Block create() => Block._();
  Block createEmptyInstance() => create();
  static $pb.PbList<Block> createRepeated() => $pb.PbList<Block>();
  @$core.pragma('dart2js:noInline')
  static Block getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Block>(create);
  static Block? _defaultInstance;

  /// The index of the block.
  @$pb.TagNumber(1)
  $fixnum.Int64 get index => $_getI64(0);
  @$pb.TagNumber(1)
  set index($fixnum.Int64 v) { $_setInt64(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasIndex() => $_has(0);
  @$pb.TagNumber(1)
  void clearIndex() => clearField(1);

  /// The peher of the block.
  @$pb.TagNumber(2)
  $3.Timestamp get peher => $_getN(1);
  @$pb.TagNumber(2)
  set peher($3.Timestamp v) { setField(2, v); }
  @$pb.TagNumber(2)
  $core.bool hasPeher() => $_has(1);
  @$pb.TagNumber(2)
  void clearPeher() => clearField(2);
  @$pb.TagNumber(2)
  $3.Timestamp ensurePeher() => $_ensure(1);

  /// The hash of the block.
  @$pb.TagNumber(3)
  $core.String get hash => $_getSZ(2);
  @$pb.TagNumber(3)
  set hash($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasHash() => $_has(2);
  @$pb.TagNumber(3)
  void clearHash() => clearField(3);

  /// The hash of the previous block.
  @$pb.TagNumber(4)
  $core.String get prevHash => $_getSZ(3);
  @$pb.TagNumber(4)
  set prevHash($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasPrevHash() => $_has(3);
  @$pb.TagNumber(4)
  void clearPrevHash() => clearField(4);

  @$pb.TagNumber(5)
  $core.List<Block_Hash> get senseHashes => $_getList(4);
}


const _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
