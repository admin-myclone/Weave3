//
//  Generated code. Do not modify.
//  source: weave/v1/bale.proto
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
import 'bale.pbenum.dart';
import 'concept.pb.dart' as $7;
import 'tag.pb.dart' as $8;

export 'bale.pbenum.dart';

/// An object that represents a latitude/longitude pair. This is expressed as a
/// pair of doubles to represent degrees latitude and degrees longitude. Unless
/// specified otherwise, this must conform to the
/// <a href="http://www.unoosa.org/pdf/icg/2012/template/WGS_84.pdf">WGS84
/// standard</a>. Values must be within normalized ranges.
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

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'LatLng', package: const $pb.PackageName(_omitMessageNames ? '' : 'weave.v1'), createEmptyInstance: create)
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

  /// The latitude in degrees. It must be in the range [-90.0, +90.0].
  @$pb.TagNumber(1)
  $core.double get latitude => $_getN(0);
  @$pb.TagNumber(1)
  set latitude($core.double v) { $_setDouble(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasLatitude() => $_has(0);
  @$pb.TagNumber(1)
  void clearLatitude() => clearField(1);

  /// The longitude in degrees. It must be in the range [-180.0, +180.0].
  @$pb.TagNumber(2)
  $core.double get longitude => $_getN(1);
  @$pb.TagNumber(2)
  set longitude($core.double v) { $_setDouble(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasLongitude() => $_has(1);
  @$pb.TagNumber(2)
  void clearLongitude() => clearField(2);
}

/// *
///  Represents a text message.
class Txt extends $pb.GeneratedMessage {
  factory Txt({
    $core.String? data,
    $core.double? conf,
    Txt_Transcriber? transcriber,
    $3.Timestamp? startTs,
  }) {
    final $result = create();
    if (data != null) {
      $result.data = data;
    }
    if (conf != null) {
      $result.conf = conf;
    }
    if (transcriber != null) {
      $result.transcriber = transcriber;
    }
    if (startTs != null) {
      $result.startTs = startTs;
    }
    return $result;
  }
  Txt._() : super();
  factory Txt.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Txt.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Txt', package: const $pb.PackageName(_omitMessageNames ? '' : 'weave.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'data')
    ..a<$core.double>(2, _omitFieldNames ? '' : 'conf', $pb.PbFieldType.OD)
    ..e<Txt_Transcriber>(3, _omitFieldNames ? '' : 'transcriber', $pb.PbFieldType.OE, defaultOrMaker: Txt_Transcriber.TRANSCRIBER_UNSPECIFIED, valueOf: Txt_Transcriber.valueOf, enumValues: Txt_Transcriber.values)
    ..aOM<$3.Timestamp>(4, _omitFieldNames ? '' : 'startTs', subBuilder: $3.Timestamp.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Txt clone() => Txt()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Txt copyWith(void Function(Txt) updates) => super.copyWith((message) => updates(message as Txt)) as Txt;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Txt create() => Txt._();
  Txt createEmptyInstance() => create();
  static $pb.PbList<Txt> createRepeated() => $pb.PbList<Txt>();
  @$core.pragma('dart2js:noInline')
  static Txt getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Txt>(create);
  static Txt? _defaultInstance;

  /// The text message.
  @$pb.TagNumber(1)
  $core.String get data => $_getSZ(0);
  @$pb.TagNumber(1)
  set data($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasData() => $_has(0);
  @$pb.TagNumber(1)
  void clearData() => clearField(1);

  /// The confidence of the transcription.
  @$pb.TagNumber(2)
  $core.double get conf => $_getN(1);
  @$pb.TagNumber(2)
  set conf($core.double v) { $_setDouble(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasConf() => $_has(1);
  @$pb.TagNumber(2)
  void clearConf() => clearField(2);

  @$pb.TagNumber(3)
  Txt_Transcriber get transcriber => $_getN(2);
  @$pb.TagNumber(3)
  set transcriber(Txt_Transcriber v) { setField(3, v); }
  @$pb.TagNumber(3)
  $core.bool hasTranscriber() => $_has(2);
  @$pb.TagNumber(3)
  void clearTranscriber() => clearField(3);

  /// The start time of the text message.
  @$pb.TagNumber(4)
  $3.Timestamp get startTs => $_getN(3);
  @$pb.TagNumber(4)
  set startTs($3.Timestamp v) { setField(4, v); }
  @$pb.TagNumber(4)
  $core.bool hasStartTs() => $_has(3);
  @$pb.TagNumber(4)
  void clearStartTs() => clearField(4);
  @$pb.TagNumber(4)
  $3.Timestamp ensureStartTs() => $_ensure(3);
}

/// *
///  Represents a metadata.
class Metadata extends $pb.GeneratedMessage {
  factory Metadata({
    $core.Map<$core.String, $1.Value>? kv,
  }) {
    final $result = create();
    if (kv != null) {
      $result.kv.addAll(kv);
    }
    return $result;
  }
  Metadata._() : super();
  factory Metadata.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Metadata.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Metadata', package: const $pb.PackageName(_omitMessageNames ? '' : 'weave.v1'), createEmptyInstance: create)
    ..m<$core.String, $1.Value>(1, _omitFieldNames ? '' : 'kv', entryClassName: 'Metadata.KvEntry', keyFieldType: $pb.PbFieldType.OS, valueFieldType: $pb.PbFieldType.OM, valueCreator: $1.Value.create, valueDefaultOrMaker: $1.Value.getDefault, packageName: const $pb.PackageName('weave.v1'))
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Metadata clone() => Metadata()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Metadata copyWith(void Function(Metadata) updates) => super.copyWith((message) => updates(message as Metadata)) as Metadata;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Metadata create() => Metadata._();
  Metadata createEmptyInstance() => create();
  static $pb.PbList<Metadata> createRepeated() => $pb.PbList<Metadata>();
  @$core.pragma('dart2js:noInline')
  static Metadata getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Metadata>(create);
  static Metadata? _defaultInstance;

  /// Represents a value in string format
  @$pb.TagNumber(1)
  $core.Map<$core.String, $1.Value> get kv => $_getMap(0);
}

/// *
///  Represents a wav message.
class Wav extends $pb.GeneratedMessage {
  factory Wav({
    $core.List<$core.int>? bytes,
    $3.Timestamp? startTs,
  }) {
    final $result = create();
    if (bytes != null) {
      $result.bytes = bytes;
    }
    if (startTs != null) {
      $result.startTs = startTs;
    }
    return $result;
  }
  Wav._() : super();
  factory Wav.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Wav.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Wav', package: const $pb.PackageName(_omitMessageNames ? '' : 'weave.v1'), createEmptyInstance: create)
    ..a<$core.List<$core.int>>(1, _omitFieldNames ? '' : 'bytes', $pb.PbFieldType.OY)
    ..aOM<$3.Timestamp>(2, _omitFieldNames ? '' : 'startTs', subBuilder: $3.Timestamp.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Wav clone() => Wav()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Wav copyWith(void Function(Wav) updates) => super.copyWith((message) => updates(message as Wav)) as Wav;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Wav create() => Wav._();
  Wav createEmptyInstance() => create();
  static $pb.PbList<Wav> createRepeated() => $pb.PbList<Wav>();
  @$core.pragma('dart2js:noInline')
  static Wav getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Wav>(create);
  static Wav? _defaultInstance;

  /// pcm16 wav data.
  @$pb.TagNumber(1)
  $core.List<$core.int> get bytes => $_getN(0);
  @$pb.TagNumber(1)
  set bytes($core.List<$core.int> v) { $_setBytes(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasBytes() => $_has(0);
  @$pb.TagNumber(1)
  void clearBytes() => clearField(1);

  /// The start time of the wav.
  @$pb.TagNumber(2)
  $3.Timestamp get startTs => $_getN(1);
  @$pb.TagNumber(2)
  set startTs($3.Timestamp v) { setField(2, v); }
  @$pb.TagNumber(2)
  $core.bool hasStartTs() => $_has(1);
  @$pb.TagNumber(2)
  void clearStartTs() => clearField(2);
  @$pb.TagNumber(2)
  $3.Timestamp ensureStartTs() => $_ensure(1);
}

/// *
///  Represents a postprocessed Image.
class ProcessedImage extends $pb.GeneratedMessage {
  factory ProcessedImage({
    $core.List<$core.int>? rawData,
    $core.String? processedDataJson,
    $core.String? path,
  }) {
    final $result = create();
    if (rawData != null) {
      $result.rawData = rawData;
    }
    if (processedDataJson != null) {
      $result.processedDataJson = processedDataJson;
    }
    if (path != null) {
      $result.path = path;
    }
    return $result;
  }
  ProcessedImage._() : super();
  factory ProcessedImage.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ProcessedImage.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ProcessedImage', package: const $pb.PackageName(_omitMessageNames ? '' : 'weave.v1'), createEmptyInstance: create)
    ..a<$core.List<$core.int>>(1, _omitFieldNames ? '' : 'rawData', $pb.PbFieldType.OY)
    ..aOS(2, _omitFieldNames ? '' : 'processedDataJson')
    ..aOS(3, _omitFieldNames ? '' : 'path')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ProcessedImage clone() => ProcessedImage()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ProcessedImage copyWith(void Function(ProcessedImage) updates) => super.copyWith((message) => updates(message as ProcessedImage)) as ProcessedImage;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ProcessedImage create() => ProcessedImage._();
  ProcessedImage createEmptyInstance() => create();
  static $pb.PbList<ProcessedImage> createRepeated() => $pb.PbList<ProcessedImage>();
  @$core.pragma('dart2js:noInline')
  static ProcessedImage getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ProcessedImage>(create);
  static ProcessedImage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get rawData => $_getN(0);
  @$pb.TagNumber(1)
  set rawData($core.List<$core.int> v) { $_setBytes(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasRawData() => $_has(0);
  @$pb.TagNumber(1)
  void clearRawData() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get processedDataJson => $_getSZ(1);
  @$pb.TagNumber(2)
  set processedDataJson($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasProcessedDataJson() => $_has(1);
  @$pb.TagNumber(2)
  void clearProcessedDataJson() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get path => $_getSZ(2);
  @$pb.TagNumber(3)
  set path($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasPath() => $_has(2);
  @$pb.TagNumber(3)
  void clearPath() => clearField(3);
}

/// *
///  Represents a location data.
class Location extends $pb.GeneratedMessage {
  factory Location({
    $core.String? locationId,
    LatLng? latlng,
    $core.String? placeName,
  }) {
    final $result = create();
    if (locationId != null) {
      $result.locationId = locationId;
    }
    if (latlng != null) {
      $result.latlng = latlng;
    }
    if (placeName != null) {
      $result.placeName = placeName;
    }
    return $result;
  }
  Location._() : super();
  factory Location.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Location.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Location', package: const $pb.PackageName(_omitMessageNames ? '' : 'weave.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'locationId')
    ..aOM<LatLng>(2, _omitFieldNames ? '' : 'latlng', subBuilder: LatLng.create)
    ..aOS(3, _omitFieldNames ? '' : 'placeName')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Location clone() => Location()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Location copyWith(void Function(Location) updates) => super.copyWith((message) => updates(message as Location)) as Location;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Location create() => Location._();
  Location createEmptyInstance() => create();
  static $pb.PbList<Location> createRepeated() => $pb.PbList<Location>();
  @$core.pragma('dart2js:noInline')
  static Location getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Location>(create);
  static Location? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get locationId => $_getSZ(0);
  @$pb.TagNumber(1)
  set locationId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasLocationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearLocationId() => clearField(1);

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

  @$pb.TagNumber(3)
  $core.String get placeName => $_getSZ(2);
  @$pb.TagNumber(3)
  set placeName($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasPlaceName() => $_has(2);
  @$pb.TagNumber(3)
  void clearPlaceName() => clearField(3);
}

class Thot_Lite extends $pb.GeneratedMessage {
  factory Thot_Lite({
    $core.String? id,
    $3.Timestamp? startTs,
    $core.String? title,
    $core.String? content,
    $core.bool? isDeleted,
    $core.Iterable<$core.double>? embedding,
    $core.Iterable<$core.String>? ngrams,
    $core.int? postProcessing,
    $core.Iterable<$7.Concept>? concepts,
    $core.Iterable<$8.Tag>? tags,
    $core.Iterable<ProcessedImage>? images,
    Location? location,
    $core.String? tz,
    $core.bool? sensitive,
    $core.String? link,
    Thot_Link? thotLink,
  @$core.Deprecated('This field is deprecated.')
    $core.bool? aiGenerated,
    Metadata? metadata,
    Thot_Type? type,
  }) {
    final $result = create();
    if (id != null) {
      $result.id = id;
    }
    if (startTs != null) {
      $result.startTs = startTs;
    }
    if (title != null) {
      $result.title = title;
    }
    if (content != null) {
      $result.content = content;
    }
    if (isDeleted != null) {
      $result.isDeleted = isDeleted;
    }
    if (embedding != null) {
      $result.embedding.addAll(embedding);
    }
    if (ngrams != null) {
      $result.ngrams.addAll(ngrams);
    }
    if (postProcessing != null) {
      $result.postProcessing = postProcessing;
    }
    if (concepts != null) {
      $result.concepts.addAll(concepts);
    }
    if (tags != null) {
      $result.tags.addAll(tags);
    }
    if (images != null) {
      $result.images.addAll(images);
    }
    if (location != null) {
      $result.location = location;
    }
    if (tz != null) {
      $result.tz = tz;
    }
    if (sensitive != null) {
      $result.sensitive = sensitive;
    }
    if (link != null) {
      $result.link = link;
    }
    if (thotLink != null) {
      $result.thotLink = thotLink;
    }
    if (aiGenerated != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.aiGenerated = aiGenerated;
    }
    if (metadata != null) {
      $result.metadata = metadata;
    }
    if (type != null) {
      $result.type = type;
    }
    return $result;
  }
  Thot_Lite._() : super();
  factory Thot_Lite.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Thot_Lite.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Thot.Lite', package: const $pb.PackageName(_omitMessageNames ? '' : 'weave.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOM<$3.Timestamp>(2, _omitFieldNames ? '' : 'startTs', subBuilder: $3.Timestamp.create)
    ..aOS(3, _omitFieldNames ? '' : 'title')
    ..aOS(4, _omitFieldNames ? '' : 'content')
    ..aOB(5, _omitFieldNames ? '' : 'isDeleted')
    ..p<$core.double>(6, _omitFieldNames ? '' : 'embedding', $pb.PbFieldType.KD)
    ..pPS(7, _omitFieldNames ? '' : 'ngrams')
    ..a<$core.int>(8, _omitFieldNames ? '' : 'postProcessing', $pb.PbFieldType.OU3)
    ..pc<$7.Concept>(9, _omitFieldNames ? '' : 'concepts', $pb.PbFieldType.PM, subBuilder: $7.Concept.create)
    ..pc<$8.Tag>(10, _omitFieldNames ? '' : 'tags', $pb.PbFieldType.PM, subBuilder: $8.Tag.create)
    ..pc<ProcessedImage>(11, _omitFieldNames ? '' : 'images', $pb.PbFieldType.PM, subBuilder: ProcessedImage.create)
    ..aOM<Location>(12, _omitFieldNames ? '' : 'location', subBuilder: Location.create)
    ..aOS(13, _omitFieldNames ? '' : 'tz')
    ..aOB(14, _omitFieldNames ? '' : 'sensitive')
    ..aOS(16, _omitFieldNames ? '' : 'link')
    ..aOM<Thot_Link>(17, _omitFieldNames ? '' : 'thotLink', subBuilder: Thot_Link.create)
    ..aOB(18, _omitFieldNames ? '' : 'aiGenerated')
    ..aOM<Metadata>(19, _omitFieldNames ? '' : 'metadata', subBuilder: Metadata.create)
    ..e<Thot_Type>(20, _omitFieldNames ? '' : 'type', $pb.PbFieldType.OE, defaultOrMaker: Thot_Type.TYPE_UNSPECIFIED, valueOf: Thot_Type.valueOf, enumValues: Thot_Type.values)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Thot_Lite clone() => Thot_Lite()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Thot_Lite copyWith(void Function(Thot_Lite) updates) => super.copyWith((message) => updates(message as Thot_Lite)) as Thot_Lite;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Thot_Lite create() => Thot_Lite._();
  Thot_Lite createEmptyInstance() => create();
  static $pb.PbList<Thot_Lite> createRepeated() => $pb.PbList<Thot_Lite>();
  @$core.pragma('dart2js:noInline')
  static Thot_Lite getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Thot_Lite>(create);
  static Thot_Lite? _defaultInstance;

  /// The id of the thot.
  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => clearField(1);

  /// The start time of the thot.
  @$pb.TagNumber(2)
  $3.Timestamp get startTs => $_getN(1);
  @$pb.TagNumber(2)
  set startTs($3.Timestamp v) { setField(2, v); }
  @$pb.TagNumber(2)
  $core.bool hasStartTs() => $_has(1);
  @$pb.TagNumber(2)
  void clearStartTs() => clearField(2);
  @$pb.TagNumber(2)
  $3.Timestamp ensureStartTs() => $_ensure(1);

  /// The title of the thot.
  @$pb.TagNumber(3)
  $core.String get title => $_getSZ(2);
  @$pb.TagNumber(3)
  set title($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasTitle() => $_has(2);
  @$pb.TagNumber(3)
  void clearTitle() => clearField(3);

  /// The content of the thot.
  @$pb.TagNumber(4)
  $core.String get content => $_getSZ(3);
  @$pb.TagNumber(4)
  set content($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasContent() => $_has(3);
  @$pb.TagNumber(4)
  void clearContent() => clearField(4);

  /// Deletation status of thot.
  @$pb.TagNumber(5)
  $core.bool get isDeleted => $_getBF(4);
  @$pb.TagNumber(5)
  set isDeleted($core.bool v) { $_setBool(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasIsDeleted() => $_has(4);
  @$pb.TagNumber(5)
  void clearIsDeleted() => clearField(5);

  /// Thot embeddings.
  @$pb.TagNumber(6)
  $core.List<$core.double> get embedding => $_getList(5);

  /// Ngrams from thot.
  @$pb.TagNumber(7)
  $core.List<$core.String> get ngrams => $_getList(6);

  @$pb.TagNumber(8)
  $core.int get postProcessing => $_getIZ(7);
  @$pb.TagNumber(8)
  set postProcessing($core.int v) { $_setUnsignedInt32(7, v); }
  @$pb.TagNumber(8)
  $core.bool hasPostProcessing() => $_has(7);
  @$pb.TagNumber(8)
  void clearPostProcessing() => clearField(8);

  /// The concepts of the thot.
  @$pb.TagNumber(9)
  $core.List<$7.Concept> get concepts => $_getList(8);

  @$pb.TagNumber(10)
  $core.List<$8.Tag> get tags => $_getList(9);

  @$pb.TagNumber(11)
  $core.List<ProcessedImage> get images => $_getList(10);

  @$pb.TagNumber(12)
  Location get location => $_getN(11);
  @$pb.TagNumber(12)
  set location(Location v) { setField(12, v); }
  @$pb.TagNumber(12)
  $core.bool hasLocation() => $_has(11);
  @$pb.TagNumber(12)
  void clearLocation() => clearField(12);
  @$pb.TagNumber(12)
  Location ensureLocation() => $_ensure(11);

  /// The IANA timezone of the thot.
  @$pb.TagNumber(13)
  $core.String get tz => $_getSZ(12);
  @$pb.TagNumber(13)
  set tz($core.String v) { $_setString(12, v); }
  @$pb.TagNumber(13)
  $core.bool hasTz() => $_has(12);
  @$pb.TagNumber(13)
  void clearTz() => clearField(13);

  /// Sensitivity / Brainstorming status of the thot.
  @$pb.TagNumber(14)
  $core.bool get sensitive => $_getBF(13);
  @$pb.TagNumber(14)
  set sensitive($core.bool v) { $_setBool(13, v); }
  @$pb.TagNumber(14)
  $core.bool hasSensitive() => $_has(13);
  @$pb.TagNumber(14)
  void clearSensitive() => clearField(14);

  @$pb.TagNumber(16)
  $core.String get link => $_getSZ(14);
  @$pb.TagNumber(16)
  set link($core.String v) { $_setString(14, v); }
  @$pb.TagNumber(16)
  $core.bool hasLink() => $_has(14);
  @$pb.TagNumber(16)
  void clearLink() => clearField(16);

  @$pb.TagNumber(17)
  Thot_Link get thotLink => $_getN(15);
  @$pb.TagNumber(17)
  set thotLink(Thot_Link v) { setField(17, v); }
  @$pb.TagNumber(17)
  $core.bool hasThotLink() => $_has(15);
  @$pb.TagNumber(17)
  void clearThotLink() => clearField(17);
  @$pb.TagNumber(17)
  Thot_Link ensureThotLink() => $_ensure(15);

  /// Basic flag for AI generation (kept for backward compatibility of chats)
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(18)
  $core.bool get aiGenerated => $_getBF(16);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(18)
  set aiGenerated($core.bool v) { $_setBool(16, v); }
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(18)
  $core.bool hasAiGenerated() => $_has(16);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(18)
  void clearAiGenerated() => clearField(18);

  /// Metadata key-value pairs for detailed AI information
  @$pb.TagNumber(19)
  Metadata get metadata => $_getN(17);
  @$pb.TagNumber(19)
  set metadata(Metadata v) { setField(19, v); }
  @$pb.TagNumber(19)
  $core.bool hasMetadata() => $_has(17);
  @$pb.TagNumber(19)
  void clearMetadata() => clearField(19);
  @$pb.TagNumber(19)
  Metadata ensureMetadata() => $_ensure(17);

  /// Type of the thot
  @$pb.TagNumber(20)
  Thot_Type get type => $_getN(18);
  @$pb.TagNumber(20)
  set type(Thot_Type v) { setField(20, v); }
  @$pb.TagNumber(20)
  $core.bool hasType() => $_has(18);
  @$pb.TagNumber(20)
  void clearType() => clearField(20);
}

/// A word in the transcription
class Thot_Chunk_Word extends $pb.GeneratedMessage {
  factory Thot_Chunk_Word({
    $core.String? norm,
    $core.String? repr,
    $core.double? start,
    $core.double? end,
    $core.double? conf,
  }) {
    final $result = create();
    if (norm != null) {
      $result.norm = norm;
    }
    if (repr != null) {
      $result.repr = repr;
    }
    if (start != null) {
      $result.start = start;
    }
    if (end != null) {
      $result.end = end;
    }
    if (conf != null) {
      $result.conf = conf;
    }
    return $result;
  }
  Thot_Chunk_Word._() : super();
  factory Thot_Chunk_Word.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Thot_Chunk_Word.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Thot.Chunk.Word', package: const $pb.PackageName(_omitMessageNames ? '' : 'weave.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'norm')
    ..aOS(2, _omitFieldNames ? '' : 'repr')
    ..a<$core.double>(3, _omitFieldNames ? '' : 'start', $pb.PbFieldType.OD)
    ..a<$core.double>(4, _omitFieldNames ? '' : 'end', $pb.PbFieldType.OD)
    ..a<$core.double>(5, _omitFieldNames ? '' : 'conf', $pb.PbFieldType.OD)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Thot_Chunk_Word clone() => Thot_Chunk_Word()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Thot_Chunk_Word copyWith(void Function(Thot_Chunk_Word) updates) => super.copyWith((message) => updates(message as Thot_Chunk_Word)) as Thot_Chunk_Word;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Thot_Chunk_Word create() => Thot_Chunk_Word._();
  Thot_Chunk_Word createEmptyInstance() => create();
  static $pb.PbList<Thot_Chunk_Word> createRepeated() => $pb.PbList<Thot_Chunk_Word>();
  @$core.pragma('dart2js:noInline')
  static Thot_Chunk_Word getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Thot_Chunk_Word>(create);
  static Thot_Chunk_Word? _defaultInstance;

  /// The normalized word
  @$pb.TagNumber(1)
  $core.String get norm => $_getSZ(0);
  @$pb.TagNumber(1)
  set norm($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasNorm() => $_has(0);
  @$pb.TagNumber(1)
  void clearNorm() => clearField(1);

  /// The display representation of the word
  @$pb.TagNumber(2)
  $core.String get repr => $_getSZ(1);
  @$pb.TagNumber(2)
  set repr($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasRepr() => $_has(1);
  @$pb.TagNumber(2)
  void clearRepr() => clearField(2);

  /// The start time of the word in seconds
  @$pb.TagNumber(3)
  $core.double get start => $_getN(2);
  @$pb.TagNumber(3)
  set start($core.double v) { $_setDouble(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasStart() => $_has(2);
  @$pb.TagNumber(3)
  void clearStart() => clearField(3);

  /// The end time of the word in seconds
  @$pb.TagNumber(4)
  $core.double get end => $_getN(3);
  @$pb.TagNumber(4)
  set end($core.double v) { $_setDouble(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasEnd() => $_has(3);
  @$pb.TagNumber(4)
  void clearEnd() => clearField(4);

  /// The confidence score of the word
  @$pb.TagNumber(5)
  $core.double get conf => $_getN(4);
  @$pb.TagNumber(5)
  set conf($core.double v) { $_setDouble(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasConf() => $_has(4);
  @$pb.TagNumber(5)
  void clearConf() => clearField(5);
}

/// *
///  Represents a chunk of a thot.
class Thot_Chunk extends $pb.GeneratedMessage {
  factory Thot_Chunk({
    Txt? txt,
    Wav? wav,
    $core.Iterable<Txt>? alts,
    $core.bool? isTranscribed,
    $core.Iterable<Thot_Chunk_Word>? words,
    $core.double? wavDurationMs,
  }) {
    final $result = create();
    if (txt != null) {
      $result.txt = txt;
    }
    if (wav != null) {
      $result.wav = wav;
    }
    if (alts != null) {
      $result.alts.addAll(alts);
    }
    if (isTranscribed != null) {
      $result.isTranscribed = isTranscribed;
    }
    if (words != null) {
      $result.words.addAll(words);
    }
    if (wavDurationMs != null) {
      $result.wavDurationMs = wavDurationMs;
    }
    return $result;
  }
  Thot_Chunk._() : super();
  factory Thot_Chunk.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Thot_Chunk.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Thot.Chunk', package: const $pb.PackageName(_omitMessageNames ? '' : 'weave.v1'), createEmptyInstance: create)
    ..aOM<Txt>(1, _omitFieldNames ? '' : 'txt', subBuilder: Txt.create)
    ..aOM<Wav>(2, _omitFieldNames ? '' : 'wav', subBuilder: Wav.create)
    ..pc<Txt>(3, _omitFieldNames ? '' : 'alts', $pb.PbFieldType.PM, subBuilder: Txt.create)
    ..aOB(4, _omitFieldNames ? '' : 'isTranscribed')
    ..pc<Thot_Chunk_Word>(5, _omitFieldNames ? '' : 'words', $pb.PbFieldType.PM, subBuilder: Thot_Chunk_Word.create)
    ..a<$core.double>(6, _omitFieldNames ? '' : 'wavDurationMs', $pb.PbFieldType.OD)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Thot_Chunk clone() => Thot_Chunk()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Thot_Chunk copyWith(void Function(Thot_Chunk) updates) => super.copyWith((message) => updates(message as Thot_Chunk)) as Thot_Chunk;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Thot_Chunk create() => Thot_Chunk._();
  Thot_Chunk createEmptyInstance() => create();
  static $pb.PbList<Thot_Chunk> createRepeated() => $pb.PbList<Thot_Chunk>();
  @$core.pragma('dart2js:noInline')
  static Thot_Chunk getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Thot_Chunk>(create);
  static Thot_Chunk? _defaultInstance;

  /// The textual transcription of the chunk.
  @$pb.TagNumber(1)
  Txt get txt => $_getN(0);
  @$pb.TagNumber(1)
  set txt(Txt v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasTxt() => $_has(0);
  @$pb.TagNumber(1)
  void clearTxt() => clearField(1);
  @$pb.TagNumber(1)
  Txt ensureTxt() => $_ensure(0);

  /// The wav data of the chunk.
  @$pb.TagNumber(2)
  Wav get wav => $_getN(1);
  @$pb.TagNumber(2)
  set wav(Wav v) { setField(2, v); }
  @$pb.TagNumber(2)
  $core.bool hasWav() => $_has(1);
  @$pb.TagNumber(2)
  void clearWav() => clearField(2);
  @$pb.TagNumber(2)
  Wav ensureWav() => $_ensure(1);

  /// The textual alternatives of the chunk.
  @$pb.TagNumber(3)
  $core.List<Txt> get alts => $_getList(2);

  /// Flag to check status of postprocessing of chunk.
  @$pb.TagNumber(4)
  $core.bool get isTranscribed => $_getBF(3);
  @$pb.TagNumber(4)
  set isTranscribed($core.bool v) { $_setBool(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasIsTranscribed() => $_has(3);
  @$pb.TagNumber(4)
  void clearIsTranscribed() => clearField(4);

  /// The words in the chunk
  @$pb.TagNumber(5)
  $core.List<Thot_Chunk_Word> get words => $_getList(4);

  /// Duration of the wav chunk in milliseconds
  @$pb.TagNumber(6)
  $core.double get wavDurationMs => $_getN(5);
  @$pb.TagNumber(6)
  set wavDurationMs($core.double v) { $_setDouble(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasWavDurationMs() => $_has(5);
  @$pb.TagNumber(6)
  void clearWavDurationMs() => clearField(6);
}

class Thot_Link extends $pb.GeneratedMessage {
  factory Thot_Link({
    $core.bool? isRoot,
    $core.String? linkedId,
  }) {
    final $result = create();
    if (isRoot != null) {
      $result.isRoot = isRoot;
    }
    if (linkedId != null) {
      $result.linkedId = linkedId;
    }
    return $result;
  }
  Thot_Link._() : super();
  factory Thot_Link.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Thot_Link.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Thot.Link', package: const $pb.PackageName(_omitMessageNames ? '' : 'weave.v1'), createEmptyInstance: create)
    ..aOB(1, _omitFieldNames ? '' : 'isRoot')
    ..aOS(2, _omitFieldNames ? '' : 'linkedId')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Thot_Link clone() => Thot_Link()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Thot_Link copyWith(void Function(Thot_Link) updates) => super.copyWith((message) => updates(message as Thot_Link)) as Thot_Link;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Thot_Link create() => Thot_Link._();
  Thot_Link createEmptyInstance() => create();
  static $pb.PbList<Thot_Link> createRepeated() => $pb.PbList<Thot_Link>();
  @$core.pragma('dart2js:noInline')
  static Thot_Link getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Thot_Link>(create);
  static Thot_Link? _defaultInstance;

  /// Flag to see if given thot is root of the link formed.
  @$pb.TagNumber(1)
  $core.bool get isRoot => $_getBF(0);
  @$pb.TagNumber(1)
  set isRoot($core.bool v) { $_setBool(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasIsRoot() => $_has(0);
  @$pb.TagNumber(1)
  void clearIsRoot() => clearField(1);

  /// ID to redirect the link to
  @$pb.TagNumber(2)
  $core.String get linkedId => $_getSZ(1);
  @$pb.TagNumber(2)
  set linkedId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasLinkedId() => $_has(1);
  @$pb.TagNumber(2)
  void clearLinkedId() => clearField(2);
}

/// *
///  Represents a thot.
class Thot extends $pb.GeneratedMessage {
  factory Thot({
    Thot_Lite? lite,
    $3.Timestamp? lastUpdateTs,
    Thot_State? state,
    $core.Iterable<Thot_Chunk>? chunks,
  }) {
    final $result = create();
    if (lite != null) {
      $result.lite = lite;
    }
    if (lastUpdateTs != null) {
      $result.lastUpdateTs = lastUpdateTs;
    }
    if (state != null) {
      $result.state = state;
    }
    if (chunks != null) {
      $result.chunks.addAll(chunks);
    }
    return $result;
  }
  Thot._() : super();
  factory Thot.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Thot.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Thot', package: const $pb.PackageName(_omitMessageNames ? '' : 'weave.v1'), createEmptyInstance: create)
    ..aOM<Thot_Lite>(1, _omitFieldNames ? '' : 'lite', subBuilder: Thot_Lite.create)
    ..aOM<$3.Timestamp>(3, _omitFieldNames ? '' : 'lastUpdateTs', subBuilder: $3.Timestamp.create)
    ..e<Thot_State>(4, _omitFieldNames ? '' : 'state', $pb.PbFieldType.OE, defaultOrMaker: Thot_State.STATE_UNSPECIFIED, valueOf: Thot_State.valueOf, enumValues: Thot_State.values)
    ..pc<Thot_Chunk>(5, _omitFieldNames ? '' : 'chunks', $pb.PbFieldType.PM, subBuilder: Thot_Chunk.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Thot clone() => Thot()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Thot copyWith(void Function(Thot) updates) => super.copyWith((message) => updates(message as Thot)) as Thot;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Thot create() => Thot._();
  Thot createEmptyInstance() => create();
  static $pb.PbList<Thot> createRepeated() => $pb.PbList<Thot>();
  @$core.pragma('dart2js:noInline')
  static Thot getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Thot>(create);
  static Thot? _defaultInstance;

  @$pb.TagNumber(1)
  Thot_Lite get lite => $_getN(0);
  @$pb.TagNumber(1)
  set lite(Thot_Lite v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasLite() => $_has(0);
  @$pb.TagNumber(1)
  void clearLite() => clearField(1);
  @$pb.TagNumber(1)
  Thot_Lite ensureLite() => $_ensure(0);

  /// The last update time of the thot.
  @$pb.TagNumber(3)
  $3.Timestamp get lastUpdateTs => $_getN(1);
  @$pb.TagNumber(3)
  set lastUpdateTs($3.Timestamp v) { setField(3, v); }
  @$pb.TagNumber(3)
  $core.bool hasLastUpdateTs() => $_has(1);
  @$pb.TagNumber(3)
  void clearLastUpdateTs() => clearField(3);
  @$pb.TagNumber(3)
  $3.Timestamp ensureLastUpdateTs() => $_ensure(1);

  @$pb.TagNumber(4)
  Thot_State get state => $_getN(2);
  @$pb.TagNumber(4)
  set state(Thot_State v) { setField(4, v); }
  @$pb.TagNumber(4)
  $core.bool hasState() => $_has(2);
  @$pb.TagNumber(4)
  void clearState() => clearField(4);

  /// The chunks of the thot.
  @$pb.TagNumber(5)
  $core.List<Thot_Chunk> get chunks => $_getList(3);
}


const _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
