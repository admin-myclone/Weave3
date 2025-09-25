//
//  Generated code. Do not modify.
//  source: tether/v1/geo.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

/// LatLng represents a geographical point
class LatLng extends $pb.GeneratedMessage {
  factory LatLng({
    $core.double? latitude,
    $core.double? longitude,
  }) {
    final $result = create();
    if (latitude != null) {
      $result.latitude = latitude;
    }
    if (longitude != null) {
      $result.longitude = longitude;
    }
    return $result;
  }
  LatLng._() : super();
  factory LatLng.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory LatLng.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'LatLng', package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'), createEmptyInstance: create)
    ..a<$core.double>(1, _omitFieldNames ? '' : 'latitude', $pb.PbFieldType.OD)
    ..a<$core.double>(2, _omitFieldNames ? '' : 'longitude', $pb.PbFieldType.OD)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  LatLng clone() => LatLng()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  LatLng copyWith(void Function(LatLng) updates) => super.copyWith((message) => updates(message as LatLng)) as LatLng;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static LatLng create() => LatLng._();
  LatLng createEmptyInstance() => create();
  static $pb.PbList<LatLng> createRepeated() => $pb.PbList<LatLng>();
  @$core.pragma('dart2js:noInline')
  static LatLng getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LatLng>(create);
  static LatLng? _defaultInstance;

  /// Latitude in degrees (-90 to +90)
  @$pb.TagNumber(1)
  $core.double get latitude => $_getN(0);
  @$pb.TagNumber(1)
  set latitude($core.double v) { $_setDouble(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasLatitude() => $_has(0);
  @$pb.TagNumber(1)
  void clearLatitude() => clearField(1);

  /// Longitude in degrees (-180 to +180)
  @$pb.TagNumber(2)
  $core.double get longitude => $_getN(1);
  @$pb.TagNumber(2)
  set longitude($core.double v) { $_setDouble(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasLongitude() => $_has(1);
  @$pb.TagNumber(2)
  void clearLongitude() => clearField(2);
}

/// BoundingBox represents a rectangular area on the map
class BoundingBox extends $pb.GeneratedMessage {
  factory BoundingBox({
    LatLng? northeast,
    LatLng? southwest,
  }) {
    final $result = create();
    if (northeast != null) {
      $result.northeast = northeast;
    }
    if (southwest != null) {
      $result.southwest = southwest;
    }
    return $result;
  }
  BoundingBox._() : super();
  factory BoundingBox.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory BoundingBox.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'BoundingBox', package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'), createEmptyInstance: create)
    ..aOM<LatLng>(1, _omitFieldNames ? '' : 'northeast', subBuilder: LatLng.create)
    ..aOM<LatLng>(2, _omitFieldNames ? '' : 'southwest', subBuilder: LatLng.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  BoundingBox clone() => BoundingBox()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  BoundingBox copyWith(void Function(BoundingBox) updates) => super.copyWith((message) => updates(message as BoundingBox)) as BoundingBox;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BoundingBox create() => BoundingBox._();
  BoundingBox createEmptyInstance() => create();
  static $pb.PbList<BoundingBox> createRepeated() => $pb.PbList<BoundingBox>();
  @$core.pragma('dart2js:noInline')
  static BoundingBox getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<BoundingBox>(create);
  static BoundingBox? _defaultInstance;

  /// Northeast corner of the bounding box
  @$pb.TagNumber(1)
  LatLng get northeast => $_getN(0);
  @$pb.TagNumber(1)
  set northeast(LatLng v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasNortheast() => $_has(0);
  @$pb.TagNumber(1)
  void clearNortheast() => clearField(1);
  @$pb.TagNumber(1)
  LatLng ensureNortheast() => $_ensure(0);

  /// Southwest corner of the bounding box
  @$pb.TagNumber(2)
  LatLng get southwest => $_getN(1);
  @$pb.TagNumber(2)
  set southwest(LatLng v) { setField(2, v); }
  @$pb.TagNumber(2)
  $core.bool hasSouthwest() => $_has(1);
  @$pb.TagNumber(2)
  void clearSouthwest() => clearField(2);
  @$pb.TagNumber(2)
  LatLng ensureSouthwest() => $_ensure(1);
}

/// Address represents a structured address
class Address extends $pb.GeneratedMessage {
  factory Address({
    $core.String? address,
    $core.String? number,
    $core.String? street,
    $core.String? hood,
    $core.String? city,
    $core.String? state,
    $core.String? country,
    $core.String? zip,
    $core.double? elevation,
  }) {
    final $result = create();
    if (address != null) {
      $result.address = address;
    }
    if (number != null) {
      $result.number = number;
    }
    if (street != null) {
      $result.street = street;
    }
    if (hood != null) {
      $result.hood = hood;
    }
    if (city != null) {
      $result.city = city;
    }
    if (state != null) {
      $result.state = state;
    }
    if (country != null) {
      $result.country = country;
    }
    if (zip != null) {
      $result.zip = zip;
    }
    if (elevation != null) {
      $result.elevation = elevation;
    }
    return $result;
  }
  Address._() : super();
  factory Address.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Address.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Address', package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'address')
    ..aOS(2, _omitFieldNames ? '' : 'number')
    ..aOS(3, _omitFieldNames ? '' : 'street')
    ..aOS(4, _omitFieldNames ? '' : 'hood')
    ..aOS(5, _omitFieldNames ? '' : 'city')
    ..aOS(6, _omitFieldNames ? '' : 'state')
    ..aOS(7, _omitFieldNames ? '' : 'country')
    ..aOS(8, _omitFieldNames ? '' : 'zip')
    ..a<$core.double>(9, _omitFieldNames ? '' : 'elevation', $pb.PbFieldType.OD)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Address clone() => Address()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Address copyWith(void Function(Address) updates) => super.copyWith((message) => updates(message as Address)) as Address;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Address create() => Address._();
  Address createEmptyInstance() => create();
  static $pb.PbList<Address> createRepeated() => $pb.PbList<Address>();
  @$core.pragma('dart2js:noInline')
  static Address getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Address>(create);
  static Address? _defaultInstance;

  /// Address string
  @$pb.TagNumber(1)
  $core.String get address => $_getSZ(0);
  @$pb.TagNumber(1)
  set address($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasAddress() => $_has(0);
  @$pb.TagNumber(1)
  void clearAddress() => clearField(1);

  /// Address components
  @$pb.TagNumber(2)
  $core.String get number => $_getSZ(1);
  @$pb.TagNumber(2)
  set number($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasNumber() => $_has(1);
  @$pb.TagNumber(2)
  void clearNumber() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get street => $_getSZ(2);
  @$pb.TagNumber(3)
  set street($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasStreet() => $_has(2);
  @$pb.TagNumber(3)
  void clearStreet() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get hood => $_getSZ(3);
  @$pb.TagNumber(4)
  set hood($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasHood() => $_has(3);
  @$pb.TagNumber(4)
  void clearHood() => clearField(4);

  @$pb.TagNumber(5)
  $core.String get city => $_getSZ(4);
  @$pb.TagNumber(5)
  set city($core.String v) { $_setString(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasCity() => $_has(4);
  @$pb.TagNumber(5)
  void clearCity() => clearField(5);

  @$pb.TagNumber(6)
  $core.String get state => $_getSZ(5);
  @$pb.TagNumber(6)
  set state($core.String v) { $_setString(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasState() => $_has(5);
  @$pb.TagNumber(6)
  void clearState() => clearField(6);

  @$pb.TagNumber(7)
  $core.String get country => $_getSZ(6);
  @$pb.TagNumber(7)
  set country($core.String v) { $_setString(6, v); }
  @$pb.TagNumber(7)
  $core.bool hasCountry() => $_has(6);
  @$pb.TagNumber(7)
  void clearCountry() => clearField(7);

  @$pb.TagNumber(8)
  $core.String get zip => $_getSZ(7);
  @$pb.TagNumber(8)
  set zip($core.String v) { $_setString(7, v); }
  @$pb.TagNumber(8)
  $core.bool hasZip() => $_has(7);
  @$pb.TagNumber(8)
  void clearZip() => clearField(8);

  /// Elevation
  @$pb.TagNumber(9)
  $core.double get elevation => $_getN(8);
  @$pb.TagNumber(9)
  set elevation($core.double v) { $_setDouble(8, v); }
  @$pb.TagNumber(9)
  $core.bool hasElevation() => $_has(8);
  @$pb.TagNumber(9)
  void clearElevation() => clearField(9);
}

/// GeoFeature represents a single geo feature
class GeoFeature extends $pb.GeneratedMessage {
  factory GeoFeature({
    $core.String? name,
    LatLng? latlng,
    BoundingBox? bounds,
    $core.Iterable<$core.String>? types,
    $core.String? id,
  }) {
    final $result = create();
    if (name != null) {
      $result.name = name;
    }
    if (latlng != null) {
      $result.latlng = latlng;
    }
    if (bounds != null) {
      $result.bounds = bounds;
    }
    if (types != null) {
      $result.types.addAll(types);
    }
    if (id != null) {
      $result.id = id;
    }
    return $result;
  }
  GeoFeature._() : super();
  factory GeoFeature.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory GeoFeature.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'GeoFeature', package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOM<LatLng>(2, _omitFieldNames ? '' : 'latlng', subBuilder: LatLng.create)
    ..aOM<BoundingBox>(3, _omitFieldNames ? '' : 'bounds', subBuilder: BoundingBox.create)
    ..pPS(4, _omitFieldNames ? '' : 'types')
    ..aOS(5, _omitFieldNames ? '' : 'id')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  GeoFeature clone() => GeoFeature()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  GeoFeature copyWith(void Function(GeoFeature) updates) => super.copyWith((message) => updates(message as GeoFeature)) as GeoFeature;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GeoFeature create() => GeoFeature._();
  GeoFeature createEmptyInstance() => create();
  static $pb.PbList<GeoFeature> createRepeated() => $pb.PbList<GeoFeature>();
  @$core.pragma('dart2js:noInline')
  static GeoFeature getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GeoFeature>(create);
  static GeoFeature? _defaultInstance;

  /// Feature name
  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => clearField(1);

  /// Position of the feature
  @$pb.TagNumber(2)
  LatLng get latlng => $_getN(1);
  @$pb.TagNumber(2)
  set latlng(LatLng v) { setField(2, v); }
  @$pb.TagNumber(2)
  $core.bool hasLatlng() => $_has(1);
  @$pb.TagNumber(2)
  void clearLatlng() => clearField(2);
  @$pb.TagNumber(2)
  LatLng ensureLatlng() => $_ensure(1);

  /// Feature bounds
  @$pb.TagNumber(3)
  BoundingBox get bounds => $_getN(2);
  @$pb.TagNumber(3)
  set bounds(BoundingBox v) { setField(3, v); }
  @$pb.TagNumber(3)
  $core.bool hasBounds() => $_has(2);
  @$pb.TagNumber(3)
  void clearBounds() => clearField(3);
  @$pb.TagNumber(3)
  BoundingBox ensureBounds() => $_ensure(2);

  /// Feature types
  @$pb.TagNumber(4)
  $core.List<$core.String> get types => $_getList(3);

  /// Feature id
  @$pb.TagNumber(5)
  $core.String get id => $_getSZ(4);
  @$pb.TagNumber(5)
  set id($core.String v) { $_setString(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasId() => $_has(4);
  @$pb.TagNumber(5)
  void clearId() => clearField(5);
}

/// GeoFeatures represents a collection of geo features
class GeoFeatures extends $pb.GeneratedMessage {
  factory GeoFeatures({
    $core.Iterable<GeoFeature>? features,
  }) {
    final $result = create();
    if (features != null) {
      $result.features.addAll(features);
    }
    return $result;
  }
  GeoFeatures._() : super();
  factory GeoFeatures.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory GeoFeatures.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'GeoFeatures', package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'), createEmptyInstance: create)
    ..pc<GeoFeature>(1, _omitFieldNames ? '' : 'features', $pb.PbFieldType.PM, subBuilder: GeoFeature.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  GeoFeatures clone() => GeoFeatures()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  GeoFeatures copyWith(void Function(GeoFeatures) updates) => super.copyWith((message) => updates(message as GeoFeatures)) as GeoFeatures;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GeoFeatures create() => GeoFeatures._();
  GeoFeatures createEmptyInstance() => create();
  static $pb.PbList<GeoFeatures> createRepeated() => $pb.PbList<GeoFeatures>();
  @$core.pragma('dart2js:noInline')
  static GeoFeatures getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GeoFeatures>(create);
  static GeoFeatures? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<GeoFeature> get features => $_getList(0);
}


const _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
