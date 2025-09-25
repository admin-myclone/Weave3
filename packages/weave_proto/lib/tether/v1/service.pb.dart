//
//  Generated code. Do not modify.
//  source: tether/v1/service.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'geo.pb.dart' as $2;
import 'schema.pb.dart' as $6;

/// EchoRequest is the request to send and receive data.
class EchoRequest extends $pb.GeneratedMessage {
  factory EchoRequest({
    $core.Iterable<$6.Sense>? senses,
  }) {
    final $result = create();
    if (senses != null) {
      $result.senses.addAll(senses);
    }
    return $result;
  }
  EchoRequest._() : super();
  factory EchoRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory EchoRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'EchoRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'), createEmptyInstance: create)
    ..pc<$6.Sense>(1, _omitFieldNames ? '' : 'senses', $pb.PbFieldType.PM, subBuilder: $6.Sense.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  EchoRequest clone() => EchoRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  EchoRequest copyWith(void Function(EchoRequest) updates) => super.copyWith((message) => updates(message as EchoRequest)) as EchoRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static EchoRequest create() => EchoRequest._();
  EchoRequest createEmptyInstance() => create();
  static $pb.PbList<EchoRequest> createRepeated() => $pb.PbList<EchoRequest>();
  @$core.pragma('dart2js:noInline')
  static EchoRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<EchoRequest>(create);
  static EchoRequest? _defaultInstance;

  /// The senses to send.
  @$pb.TagNumber(1)
  $core.List<$6.Sense> get senses => $_getList(0);
}

/// EchoResponse is the response to an EchoRequest.
class EchoResponse extends $pb.GeneratedMessage {
  factory EchoResponse({
    $core.Iterable<$6.Sense>? senses,
  }) {
    final $result = create();
    if (senses != null) {
      $result.senses.addAll(senses);
    }
    return $result;
  }
  EchoResponse._() : super();
  factory EchoResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory EchoResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'EchoResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'), createEmptyInstance: create)
    ..pc<$6.Sense>(1, _omitFieldNames ? '' : 'senses', $pb.PbFieldType.PM, subBuilder: $6.Sense.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  EchoResponse clone() => EchoResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  EchoResponse copyWith(void Function(EchoResponse) updates) => super.copyWith((message) => updates(message as EchoResponse)) as EchoResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static EchoResponse create() => EchoResponse._();
  EchoResponse createEmptyInstance() => create();
  static $pb.PbList<EchoResponse> createRepeated() => $pb.PbList<EchoResponse>();
  @$core.pragma('dart2js:noInline')
  static EchoResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<EchoResponse>(create);
  static EchoResponse? _defaultInstance;

  /// The echoes of the senses.
  @$pb.TagNumber(1)
  $core.List<$6.Sense> get senses => $_getList(0);
}

/// ReverseGeocodeRequest is the request to reverse geocode a location.
class ReverseGeocodeRequest extends $pb.GeneratedMessage {
  factory ReverseGeocodeRequest({
    $2.LatLng? latlng,
    $core.List<$core.int>? mapImage,
  }) {
    final $result = create();
    if (latlng != null) {
      $result.latlng = latlng;
    }
    if (mapImage != null) {
      $result.mapImage = mapImage;
    }
    return $result;
  }
  ReverseGeocodeRequest._() : super();
  factory ReverseGeocodeRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ReverseGeocodeRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ReverseGeocodeRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'), createEmptyInstance: create)
    ..aOM<$2.LatLng>(1, _omitFieldNames ? '' : 'latlng', subBuilder: $2.LatLng.create)
    ..a<$core.List<$core.int>>(2, _omitFieldNames ? '' : 'mapImage', $pb.PbFieldType.OY)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ReverseGeocodeRequest clone() => ReverseGeocodeRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ReverseGeocodeRequest copyWith(void Function(ReverseGeocodeRequest) updates) => super.copyWith((message) => updates(message as ReverseGeocodeRequest)) as ReverseGeocodeRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ReverseGeocodeRequest create() => ReverseGeocodeRequest._();
  ReverseGeocodeRequest createEmptyInstance() => create();
  static $pb.PbList<ReverseGeocodeRequest> createRepeated() => $pb.PbList<ReverseGeocodeRequest>();
  @$core.pragma('dart2js:noInline')
  static ReverseGeocodeRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ReverseGeocodeRequest>(create);
  static ReverseGeocodeRequest? _defaultInstance;

  /// The location to reverse geocode.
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

  /// The map image to assist in reverse geocoding.
  @$pb.TagNumber(2)
  $core.List<$core.int> get mapImage => $_getN(1);
  @$pb.TagNumber(2)
  set mapImage($core.List<$core.int> v) { $_setBytes(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasMapImage() => $_has(1);
  @$pb.TagNumber(2)
  void clearMapImage() => clearField(2);
}

/// ReverseGeocodeResponse is the response to a ReverseGeocodeRequest.
class ReverseGeocodeResponse extends $pb.GeneratedMessage {
  factory ReverseGeocodeResponse({
    $2.Address? address,
    $2.GeoFeatures? geoFeatures,
    $fixnum.Int64? mercatorTileId,
  }) {
    final $result = create();
    if (address != null) {
      $result.address = address;
    }
    if (geoFeatures != null) {
      $result.geoFeatures = geoFeatures;
    }
    if (mercatorTileId != null) {
      $result.mercatorTileId = mercatorTileId;
    }
    return $result;
  }
  ReverseGeocodeResponse._() : super();
  factory ReverseGeocodeResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ReverseGeocodeResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ReverseGeocodeResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'), createEmptyInstance: create)
    ..aOM<$2.Address>(1, _omitFieldNames ? '' : 'address', subBuilder: $2.Address.create)
    ..aOM<$2.GeoFeatures>(2, _omitFieldNames ? '' : 'geoFeatures', subBuilder: $2.GeoFeatures.create)
    ..a<$fixnum.Int64>(3, _omitFieldNames ? '' : 'mercatorTileId', $pb.PbFieldType.OU6, defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ReverseGeocodeResponse clone() => ReverseGeocodeResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ReverseGeocodeResponse copyWith(void Function(ReverseGeocodeResponse) updates) => super.copyWith((message) => updates(message as ReverseGeocodeResponse)) as ReverseGeocodeResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ReverseGeocodeResponse create() => ReverseGeocodeResponse._();
  ReverseGeocodeResponse createEmptyInstance() => create();
  static $pb.PbList<ReverseGeocodeResponse> createRepeated() => $pb.PbList<ReverseGeocodeResponse>();
  @$core.pragma('dart2js:noInline')
  static ReverseGeocodeResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ReverseGeocodeResponse>(create);
  static ReverseGeocodeResponse? _defaultInstance;

  /// The address that was reverse geocoded.
  @$pb.TagNumber(1)
  $2.Address get address => $_getN(0);
  @$pb.TagNumber(1)
  set address($2.Address v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasAddress() => $_has(0);
  @$pb.TagNumber(1)
  void clearAddress() => clearField(1);
  @$pb.TagNumber(1)
  $2.Address ensureAddress() => $_ensure(0);

  /// The geofeatures that were reverse geocoded.
  @$pb.TagNumber(2)
  $2.GeoFeatures get geoFeatures => $_getN(1);
  @$pb.TagNumber(2)
  set geoFeatures($2.GeoFeatures v) { setField(2, v); }
  @$pb.TagNumber(2)
  $core.bool hasGeoFeatures() => $_has(1);
  @$pb.TagNumber(2)
  void clearGeoFeatures() => clearField(2);
  @$pb.TagNumber(2)
  $2.GeoFeatures ensureGeoFeatures() => $_ensure(1);

  /// Mercator tile id, that was reverse geocoded.
  @$pb.TagNumber(3)
  $fixnum.Int64 get mercatorTileId => $_getI64(2);
  @$pb.TagNumber(3)
  set mercatorTileId($fixnum.Int64 v) { $_setInt64(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasMercatorTileId() => $_has(2);
  @$pb.TagNumber(3)
  void clearMercatorTileId() => clearField(3);
}


const _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
