//
//  Generated code. Do not modify.
//  source: tether/v1/positions.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import '../../google/protobuf/timestamp.pb.dart' as $3;
import 'geo.pb.dart' as $2;

/// Position message represents a single geographical point with detailed information
class Position extends $pb.GeneratedMessage {
  factory Position({
    $2.LatLng? latlng,
    $core.double? accuracy,
    $core.double? altitude,
    $core.double? altitudeAccuracy,
    $core.double? heading,
    $core.double? headingAccuracy,
    $core.double? speed,
    $core.double? speedAccuracy,
    $core.int? floor,
    $3.Timestamp? timestamp,
    $core.double? elevation,
  }) {
    final $result = create();
    if (latlng != null) {
      $result.latlng = latlng;
    }
    if (accuracy != null) {
      $result.accuracy = accuracy;
    }
    if (altitude != null) {
      $result.altitude = altitude;
    }
    if (altitudeAccuracy != null) {
      $result.altitudeAccuracy = altitudeAccuracy;
    }
    if (heading != null) {
      $result.heading = heading;
    }
    if (headingAccuracy != null) {
      $result.headingAccuracy = headingAccuracy;
    }
    if (speed != null) {
      $result.speed = speed;
    }
    if (speedAccuracy != null) {
      $result.speedAccuracy = speedAccuracy;
    }
    if (floor != null) {
      $result.floor = floor;
    }
    if (timestamp != null) {
      $result.timestamp = timestamp;
    }
    if (elevation != null) {
      $result.elevation = elevation;
    }
    return $result;
  }
  Position._() : super();
  factory Position.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Position.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Position', package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'), createEmptyInstance: create)
    ..aOM<$2.LatLng>(1, _omitFieldNames ? '' : 'latlng', subBuilder: $2.LatLng.create)
    ..a<$core.double>(2, _omitFieldNames ? '' : 'accuracy', $pb.PbFieldType.OD)
    ..a<$core.double>(3, _omitFieldNames ? '' : 'altitude', $pb.PbFieldType.OD)
    ..a<$core.double>(4, _omitFieldNames ? '' : 'altitudeAccuracy', $pb.PbFieldType.OD)
    ..a<$core.double>(5, _omitFieldNames ? '' : 'heading', $pb.PbFieldType.OD)
    ..a<$core.double>(6, _omitFieldNames ? '' : 'headingAccuracy', $pb.PbFieldType.OD)
    ..a<$core.double>(7, _omitFieldNames ? '' : 'speed', $pb.PbFieldType.OD)
    ..a<$core.double>(8, _omitFieldNames ? '' : 'speedAccuracy', $pb.PbFieldType.OD)
    ..a<$core.int>(9, _omitFieldNames ? '' : 'floor', $pb.PbFieldType.O3)
    ..aOM<$3.Timestamp>(10, _omitFieldNames ? '' : 'timestamp', subBuilder: $3.Timestamp.create)
    ..a<$core.double>(11, _omitFieldNames ? '' : 'elevation', $pb.PbFieldType.OD)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Position clone() => Position()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Position copyWith(void Function(Position) updates) => super.copyWith((message) => updates(message as Position)) as Position;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Position create() => Position._();
  Position createEmptyInstance() => create();
  static $pb.PbList<Position> createRepeated() => $pb.PbList<Position>();
  @$core.pragma('dart2js:noInline')
  static Position getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Position>(create);
  static Position? _defaultInstance;

  /// Geographical coordinates
  @$pb.TagNumber(1)
  $2.LatLng get latlng => $_getN(0);
  @$pb.TagNumber(1)
  set latlng($2.LatLng v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasLatlng() => $_has(0);
  @$pb.TagNumber(1)
  void clearLatlng() => clearField(1);
  @$pb.TagNumber(1)
  $2.LatLng ensureLatlng() => $_ensure(0);

  /// The estimated horizontal accuracy of the position in meters
  @$pb.TagNumber(2)
  $core.double get accuracy => $_getN(1);
  @$pb.TagNumber(2)
  set accuracy($core.double v) { $_setDouble(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasAccuracy() => $_has(1);
  @$pb.TagNumber(2)
  void clearAccuracy() => clearField(2);

  /// The altitude in meters above the WGS 84 reference ellipsoid
  @$pb.TagNumber(3)
  $core.double get altitude => $_getN(2);
  @$pb.TagNumber(3)
  set altitude($core.double v) { $_setDouble(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasAltitude() => $_has(2);
  @$pb.TagNumber(3)
  void clearAltitude() => clearField(3);

  /// The estimated vertical accuracy of the position in meters
  @$pb.TagNumber(4)
  $core.double get altitudeAccuracy => $_getN(3);
  @$pb.TagNumber(4)
  set altitudeAccuracy($core.double v) { $_setDouble(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasAltitudeAccuracy() => $_has(3);
  @$pb.TagNumber(4)
  void clearAltitudeAccuracy() => clearField(4);

  /// The heading in degrees east of true north
  @$pb.TagNumber(5)
  $core.double get heading => $_getN(4);
  @$pb.TagNumber(5)
  set heading($core.double v) { $_setDouble(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasHeading() => $_has(4);
  @$pb.TagNumber(5)
  void clearHeading() => clearField(5);

  /// The estimated accuracy of the heading in degrees
  @$pb.TagNumber(6)
  $core.double get headingAccuracy => $_getN(5);
  @$pb.TagNumber(6)
  set headingAccuracy($core.double v) { $_setDouble(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasHeadingAccuracy() => $_has(5);
  @$pb.TagNumber(6)
  void clearHeadingAccuracy() => clearField(6);

  /// The speed in meters per second
  @$pb.TagNumber(7)
  $core.double get speed => $_getN(6);
  @$pb.TagNumber(7)
  set speed($core.double v) { $_setDouble(6, v); }
  @$pb.TagNumber(7)
  $core.bool hasSpeed() => $_has(6);
  @$pb.TagNumber(7)
  void clearSpeed() => clearField(7);

  /// The estimated accuracy of the speed in meters per second
  @$pb.TagNumber(8)
  $core.double get speedAccuracy => $_getN(7);
  @$pb.TagNumber(8)
  set speedAccuracy($core.double v) { $_setDouble(7, v); }
  @$pb.TagNumber(8)
  $core.bool hasSpeedAccuracy() => $_has(7);
  @$pb.TagNumber(8)
  void clearSpeedAccuracy() => clearField(8);

  /// The floor of the building on which the device is located
  @$pb.TagNumber(9)
  $core.int get floor => $_getIZ(8);
  @$pb.TagNumber(9)
  set floor($core.int v) { $_setSignedInt32(8, v); }
  @$pb.TagNumber(9)
  $core.bool hasFloor() => $_has(8);
  @$pb.TagNumber(9)
  void clearFloor() => clearField(9);

  /// The timestamp of the position
  @$pb.TagNumber(10)
  $3.Timestamp get timestamp => $_getN(9);
  @$pb.TagNumber(10)
  set timestamp($3.Timestamp v) { setField(10, v); }
  @$pb.TagNumber(10)
  $core.bool hasTimestamp() => $_has(9);
  @$pb.TagNumber(10)
  void clearTimestamp() => clearField(10);
  @$pb.TagNumber(10)
  $3.Timestamp ensureTimestamp() => $_ensure(9);

  /// The elevation of the device in meters
  @$pb.TagNumber(11)
  $core.double get elevation => $_getN(10);
  @$pb.TagNumber(11)
  set elevation($core.double v) { $_setDouble(10, v); }
  @$pb.TagNumber(11)
  $core.bool hasElevation() => $_has(10);
  @$pb.TagNumber(11)
  void clearElevation() => clearField(11);
}

/// Positions represents a collection of positions
class Positions extends $pb.GeneratedMessage {
  factory Positions({
    $core.Iterable<Position>? positions,
  }) {
    final $result = create();
    if (positions != null) {
      $result.positions.addAll(positions);
    }
    return $result;
  }
  Positions._() : super();
  factory Positions.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Positions.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Positions', package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'), createEmptyInstance: create)
    ..pc<Position>(1, _omitFieldNames ? '' : 'positions', $pb.PbFieldType.PM, subBuilder: Position.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Positions clone() => Positions()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Positions copyWith(void Function(Positions) updates) => super.copyWith((message) => updates(message as Positions)) as Positions;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Positions create() => Positions._();
  Positions createEmptyInstance() => create();
  static $pb.PbList<Positions> createRepeated() => $pb.PbList<Positions>();
  @$core.pragma('dart2js:noInline')
  static Positions getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Positions>(create);
  static Positions? _defaultInstance;

  /// Collection of positions
  @$pb.TagNumber(1)
  $core.List<Position> get positions => $_getList(0);
}


const _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
