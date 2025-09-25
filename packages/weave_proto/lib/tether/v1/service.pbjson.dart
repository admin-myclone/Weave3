//
//  Generated code. Do not modify.
//  source: tether/v1/service.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use echoRequestDescriptor instead')
const EchoRequest$json = {
  '1': 'EchoRequest',
  '2': [
    {'1': 'senses', '3': 1, '4': 3, '5': 11, '6': '.tether.v1.Sense', '10': 'senses'},
  ],
};

/// Descriptor for `EchoRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List echoRequestDescriptor = $convert.base64Decode(
    'CgtFY2hvUmVxdWVzdBIoCgZzZW5zZXMYASADKAsyEC50ZXRoZXIudjEuU2Vuc2VSBnNlbnNlcw'
    '==');

@$core.Deprecated('Use echoResponseDescriptor instead')
const EchoResponse$json = {
  '1': 'EchoResponse',
  '2': [
    {'1': 'senses', '3': 1, '4': 3, '5': 11, '6': '.tether.v1.Sense', '10': 'senses'},
  ],
};

/// Descriptor for `EchoResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List echoResponseDescriptor = $convert.base64Decode(
    'CgxFY2hvUmVzcG9uc2USKAoGc2Vuc2VzGAEgAygLMhAudGV0aGVyLnYxLlNlbnNlUgZzZW5zZX'
    'M=');

@$core.Deprecated('Use reverseGeocodeRequestDescriptor instead')
const ReverseGeocodeRequest$json = {
  '1': 'ReverseGeocodeRequest',
  '2': [
    {'1': 'latlng', '3': 1, '4': 1, '5': 11, '6': '.tether.v1.LatLng', '10': 'latlng'},
    {'1': 'map_image', '3': 2, '4': 1, '5': 12, '9': 0, '10': 'mapImage', '17': true},
  ],
  '8': [
    {'1': '_map_image'},
  ],
};

/// Descriptor for `ReverseGeocodeRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List reverseGeocodeRequestDescriptor = $convert.base64Decode(
    'ChVSZXZlcnNlR2VvY29kZVJlcXVlc3QSKQoGbGF0bG5nGAEgASgLMhEudGV0aGVyLnYxLkxhdE'
    'xuZ1IGbGF0bG5nEiAKCW1hcF9pbWFnZRgCIAEoDEgAUghtYXBJbWFnZYgBAUIMCgpfbWFwX2lt'
    'YWdl');

@$core.Deprecated('Use reverseGeocodeResponseDescriptor instead')
const ReverseGeocodeResponse$json = {
  '1': 'ReverseGeocodeResponse',
  '2': [
    {'1': 'address', '3': 1, '4': 1, '5': 11, '6': '.tether.v1.Address', '10': 'address'},
    {'1': 'geo_features', '3': 2, '4': 1, '5': 11, '6': '.tether.v1.GeoFeatures', '10': 'geoFeatures'},
    {'1': 'mercator_tile_id', '3': 3, '4': 1, '5': 4, '10': 'mercatorTileId'},
  ],
};

/// Descriptor for `ReverseGeocodeResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List reverseGeocodeResponseDescriptor = $convert.base64Decode(
    'ChZSZXZlcnNlR2VvY29kZVJlc3BvbnNlEiwKB2FkZHJlc3MYASABKAsyEi50ZXRoZXIudjEuQW'
    'RkcmVzc1IHYWRkcmVzcxI5CgxnZW9fZmVhdHVyZXMYAiABKAsyFi50ZXRoZXIudjEuR2VvRmVh'
    'dHVyZXNSC2dlb0ZlYXR1cmVzEigKEG1lcmNhdG9yX3RpbGVfaWQYAyABKARSDm1lcmNhdG9yVG'
    'lsZUlk');

