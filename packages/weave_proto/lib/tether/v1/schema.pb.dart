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

import '../../google/protobuf/struct.pb.dart' as $1;
import '../../google/protobuf/timestamp.pb.dart' as $3;
import 'health.pb.dart' as $5;
import 'positions.pb.dart' as $4;
import 'schema.pbenum.dart';

export 'schema.pbenum.dart';

/// The data of the sense.
class Sense_Data extends $pb.GeneratedMessage {
  factory Sense_Data({
    $core.String? text,
    $core.List<$core.int>? audio,
    $core.List<$core.int>? image,
    $4.Positions? positions,
    $5.HealthData? health,
  }) {
    final $result = create();
    if (text != null) {
      $result.text = text;
    }
    if (audio != null) {
      $result.audio = audio;
    }
    if (image != null) {
      $result.image = image;
    }
    if (positions != null) {
      $result.positions = positions;
    }
    if (health != null) {
      $result.health = health;
    }
    return $result;
  }
  Sense_Data._() : super();
  factory Sense_Data.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Sense_Data.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Sense.Data', package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'text')
    ..a<$core.List<$core.int>>(2, _omitFieldNames ? '' : 'audio', $pb.PbFieldType.OY)
    ..a<$core.List<$core.int>>(3, _omitFieldNames ? '' : 'image', $pb.PbFieldType.OY)
    ..aOM<$4.Positions>(4, _omitFieldNames ? '' : 'positions', subBuilder: $4.Positions.create)
    ..aOM<$5.HealthData>(5, _omitFieldNames ? '' : 'health', subBuilder: $5.HealthData.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Sense_Data clone() => Sense_Data()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Sense_Data copyWith(void Function(Sense_Data) updates) => super.copyWith((message) => updates(message as Sense_Data)) as Sense_Data;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Sense_Data create() => Sense_Data._();
  Sense_Data createEmptyInstance() => create();
  static $pb.PbList<Sense_Data> createRepeated() => $pb.PbList<Sense_Data>();
  @$core.pragma('dart2js:noInline')
  static Sense_Data getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Sense_Data>(create);
  static Sense_Data? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get text => $_getSZ(0);
  @$pb.TagNumber(1)
  set text($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasText() => $_has(0);
  @$pb.TagNumber(1)
  void clearText() => clearField(1);

  @$pb.TagNumber(2)
  $core.List<$core.int> get audio => $_getN(1);
  @$pb.TagNumber(2)
  set audio($core.List<$core.int> v) { $_setBytes(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasAudio() => $_has(1);
  @$pb.TagNumber(2)
  void clearAudio() => clearField(2);

  @$pb.TagNumber(3)
  $core.List<$core.int> get image => $_getN(2);
  @$pb.TagNumber(3)
  set image($core.List<$core.int> v) { $_setBytes(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasImage() => $_has(2);
  @$pb.TagNumber(3)
  void clearImage() => clearField(3);

  @$pb.TagNumber(4)
  $4.Positions get positions => $_getN(3);
  @$pb.TagNumber(4)
  set positions($4.Positions v) { setField(4, v); }
  @$pb.TagNumber(4)
  $core.bool hasPositions() => $_has(3);
  @$pb.TagNumber(4)
  void clearPositions() => clearField(4);
  @$pb.TagNumber(4)
  $4.Positions ensurePositions() => $_ensure(3);

  @$pb.TagNumber(5)
  $5.HealthData get health => $_getN(4);
  @$pb.TagNumber(5)
  set health($5.HealthData v) { setField(5, v); }
  @$pb.TagNumber(5)
  $core.bool hasHealth() => $_has(4);
  @$pb.TagNumber(5)
  void clearHealth() => clearField(5);
  @$pb.TagNumber(5)
  $5.HealthData ensureHealth() => $_ensure(4);
}

/// Sense is the data that is sent and received.
class Sense extends $pb.GeneratedMessage {
  factory Sense({
    $core.String? path,
    $core.String? hash,
    Sense_Origin? origin,
    Sense_Data? data,
    Sense_Type? type,
    $1.Struct? metadata,
    $3.Timestamp? updatedAt,
    Sense_EchoStatus? echoStatus,
  }) {
    final $result = create();
    if (path != null) {
      $result.path = path;
    }
    if (hash != null) {
      $result.hash = hash;
    }
    if (origin != null) {
      $result.origin = origin;
    }
    if (data != null) {
      $result.data = data;
    }
    if (type != null) {
      $result.type = type;
    }
    if (metadata != null) {
      $result.metadata = metadata;
    }
    if (updatedAt != null) {
      $result.updatedAt = updatedAt;
    }
    if (echoStatus != null) {
      $result.echoStatus = echoStatus;
    }
    return $result;
  }
  Sense._() : super();
  factory Sense.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Sense.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Sense', package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'path')
    ..aOS(2, _omitFieldNames ? '' : 'hash')
    ..e<Sense_Origin>(3, _omitFieldNames ? '' : 'origin', $pb.PbFieldType.OE, defaultOrMaker: Sense_Origin.ORIGIN_UNSPECIFIED, valueOf: Sense_Origin.valueOf, enumValues: Sense_Origin.values)
    ..aOM<Sense_Data>(4, _omitFieldNames ? '' : 'data', subBuilder: Sense_Data.create)
    ..e<Sense_Type>(5, _omitFieldNames ? '' : 'type', $pb.PbFieldType.OE, defaultOrMaker: Sense_Type.TYPE_UNSPECIFIED, valueOf: Sense_Type.valueOf, enumValues: Sense_Type.values)
    ..aOM<$1.Struct>(6, _omitFieldNames ? '' : 'metadata', subBuilder: $1.Struct.create)
    ..aOM<$3.Timestamp>(7, _omitFieldNames ? '' : 'updatedAt', subBuilder: $3.Timestamp.create)
    ..e<Sense_EchoStatus>(8, _omitFieldNames ? '' : 'echoStatus', $pb.PbFieldType.OE, defaultOrMaker: Sense_EchoStatus.ECHO_STATUS_UNSPECIFIED, valueOf: Sense_EchoStatus.valueOf, enumValues: Sense_EchoStatus.values)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Sense clone() => Sense()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Sense copyWith(void Function(Sense) updates) => super.copyWith((message) => updates(message as Sense)) as Sense;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Sense create() => Sense._();
  Sense createEmptyInstance() => create();
  static $pb.PbList<Sense> createRepeated() => $pb.PbList<Sense>();
  @$core.pragma('dart2js:noInline')
  static Sense getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Sense>(create);
  static Sense? _defaultInstance;

  /// The path is the unique identifier of the sense.
  @$pb.TagNumber(1)
  $core.String get path => $_getSZ(0);
  @$pb.TagNumber(1)
  set path($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasPath() => $_has(0);
  @$pb.TagNumber(1)
  void clearPath() => clearField(1);

  /// The hash of the sense.
  @$pb.TagNumber(2)
  $core.String get hash => $_getSZ(1);
  @$pb.TagNumber(2)
  set hash($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasHash() => $_has(1);
  @$pb.TagNumber(2)
  void clearHash() => clearField(2);

  /// The origin of the sense.
  @$pb.TagNumber(3)
  Sense_Origin get origin => $_getN(2);
  @$pb.TagNumber(3)
  set origin(Sense_Origin v) { setField(3, v); }
  @$pb.TagNumber(3)
  $core.bool hasOrigin() => $_has(2);
  @$pb.TagNumber(3)
  void clearOrigin() => clearField(3);

  /// The data of the sense.
  @$pb.TagNumber(4)
  Sense_Data get data => $_getN(3);
  @$pb.TagNumber(4)
  set data(Sense_Data v) { setField(4, v); }
  @$pb.TagNumber(4)
  $core.bool hasData() => $_has(3);
  @$pb.TagNumber(4)
  void clearData() => clearField(4);
  @$pb.TagNumber(4)
  Sense_Data ensureData() => $_ensure(3);

  /// The type of the sense.
  @$pb.TagNumber(5)
  Sense_Type get type => $_getN(4);
  @$pb.TagNumber(5)
  set type(Sense_Type v) { setField(5, v); }
  @$pb.TagNumber(5)
  $core.bool hasType() => $_has(4);
  @$pb.TagNumber(5)
  void clearType() => clearField(5);

  /// The metadata of the sense.
  @$pb.TagNumber(6)
  $1.Struct get metadata => $_getN(5);
  @$pb.TagNumber(6)
  set metadata($1.Struct v) { setField(6, v); }
  @$pb.TagNumber(6)
  $core.bool hasMetadata() => $_has(5);
  @$pb.TagNumber(6)
  void clearMetadata() => clearField(6);
  @$pb.TagNumber(6)
  $1.Struct ensureMetadata() => $_ensure(5);

  /// The timestamp of the last update.
  @$pb.TagNumber(7)
  $3.Timestamp get updatedAt => $_getN(6);
  @$pb.TagNumber(7)
  set updatedAt($3.Timestamp v) { setField(7, v); }
  @$pb.TagNumber(7)
  $core.bool hasUpdatedAt() => $_has(6);
  @$pb.TagNumber(7)
  void clearUpdatedAt() => clearField(7);
  @$pb.TagNumber(7)
  $3.Timestamp ensureUpdatedAt() => $_ensure(6);

  /// The echo status of the sense.
  @$pb.TagNumber(8)
  Sense_EchoStatus get echoStatus => $_getN(7);
  @$pb.TagNumber(8)
  set echoStatus(Sense_EchoStatus v) { setField(8, v); }
  @$pb.TagNumber(8)
  $core.bool hasEchoStatus() => $_has(7);
  @$pb.TagNumber(8)
  void clearEchoStatus() => clearField(8);
}


const _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
