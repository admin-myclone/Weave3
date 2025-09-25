//
//  Generated code. Do not modify.
//  source: tether/v1/geo.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use latLngDescriptor instead')
const LatLng$json = {
  '1': 'LatLng',
  '2': [
    {'1': 'latitude', '3': 1, '4': 1, '5': 1, '10': 'latitude'},
    {'1': 'longitude', '3': 2, '4': 1, '5': 1, '10': 'longitude'},
  ],
};

/// Descriptor for `LatLng`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List latLngDescriptor = $convert.base64Decode(
    'CgZMYXRMbmcSGgoIbGF0aXR1ZGUYASABKAFSCGxhdGl0dWRlEhwKCWxvbmdpdHVkZRgCIAEoAV'
    'IJbG9uZ2l0dWRl');

@$core.Deprecated('Use boundingBoxDescriptor instead')
const BoundingBox$json = {
  '1': 'BoundingBox',
  '2': [
    {'1': 'northeast', '3': 1, '4': 1, '5': 11, '6': '.tether.v1.LatLng', '10': 'northeast'},
    {'1': 'southwest', '3': 2, '4': 1, '5': 11, '6': '.tether.v1.LatLng', '10': 'southwest'},
  ],
};

/// Descriptor for `BoundingBox`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List boundingBoxDescriptor = $convert.base64Decode(
    'CgtCb3VuZGluZ0JveBIvCglub3J0aGVhc3QYASABKAsyES50ZXRoZXIudjEuTGF0TG5nUglub3'
    'J0aGVhc3QSLwoJc291dGh3ZXN0GAIgASgLMhEudGV0aGVyLnYxLkxhdExuZ1IJc291dGh3ZXN0');

@$core.Deprecated('Use addressDescriptor instead')
const Address$json = {
  '1': 'Address',
  '2': [
    {'1': 'address', '3': 1, '4': 1, '5': 9, '9': 0, '10': 'address', '17': true},
    {'1': 'number', '3': 2, '4': 1, '5': 9, '9': 1, '10': 'number', '17': true},
    {'1': 'street', '3': 3, '4': 1, '5': 9, '9': 2, '10': 'street', '17': true},
    {'1': 'hood', '3': 4, '4': 1, '5': 9, '9': 3, '10': 'hood', '17': true},
    {'1': 'city', '3': 5, '4': 1, '5': 9, '9': 4, '10': 'city', '17': true},
    {'1': 'state', '3': 6, '4': 1, '5': 9, '9': 5, '10': 'state', '17': true},
    {'1': 'country', '3': 7, '4': 1, '5': 9, '9': 6, '10': 'country', '17': true},
    {'1': 'zip', '3': 8, '4': 1, '5': 9, '9': 7, '10': 'zip', '17': true},
    {'1': 'elevation', '3': 9, '4': 1, '5': 1, '9': 8, '10': 'elevation', '17': true},
  ],
  '8': [
    {'1': '_address'},
    {'1': '_number'},
    {'1': '_street'},
    {'1': '_hood'},
    {'1': '_city'},
    {'1': '_state'},
    {'1': '_country'},
    {'1': '_zip'},
    {'1': '_elevation'},
  ],
};

/// Descriptor for `Address`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List addressDescriptor = $convert.base64Decode(
    'CgdBZGRyZXNzEh0KB2FkZHJlc3MYASABKAlIAFIHYWRkcmVzc4gBARIbCgZudW1iZXIYAiABKA'
    'lIAVIGbnVtYmVyiAEBEhsKBnN0cmVldBgDIAEoCUgCUgZzdHJlZXSIAQESFwoEaG9vZBgEIAEo'
    'CUgDUgRob29kiAEBEhcKBGNpdHkYBSABKAlIBFIEY2l0eYgBARIZCgVzdGF0ZRgGIAEoCUgFUg'
    'VzdGF0ZYgBARIdCgdjb3VudHJ5GAcgASgJSAZSB2NvdW50cnmIAQESFQoDemlwGAggASgJSAdS'
    'A3ppcIgBARIhCgllbGV2YXRpb24YCSABKAFICFIJZWxldmF0aW9uiAEBQgoKCF9hZGRyZXNzQg'
    'kKB19udW1iZXJCCQoHX3N0cmVldEIHCgVfaG9vZEIHCgVfY2l0eUIICgZfc3RhdGVCCgoIX2Nv'
    'dW50cnlCBgoEX3ppcEIMCgpfZWxldmF0aW9u');

@$core.Deprecated('Use geoFeatureDescriptor instead')
const GeoFeature$json = {
  '1': 'GeoFeature',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'latlng', '3': 2, '4': 1, '5': 11, '6': '.tether.v1.LatLng', '10': 'latlng'},
    {'1': 'bounds', '3': 3, '4': 1, '5': 11, '6': '.tether.v1.BoundingBox', '10': 'bounds'},
    {'1': 'types', '3': 4, '4': 3, '5': 9, '10': 'types'},
    {'1': 'id', '3': 5, '4': 1, '5': 9, '9': 0, '10': 'id', '17': true},
  ],
  '8': [
    {'1': '_id'},
  ],
};

/// Descriptor for `GeoFeature`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List geoFeatureDescriptor = $convert.base64Decode(
    'CgpHZW9GZWF0dXJlEhIKBG5hbWUYASABKAlSBG5hbWUSKQoGbGF0bG5nGAIgASgLMhEudGV0aG'
    'VyLnYxLkxhdExuZ1IGbGF0bG5nEi4KBmJvdW5kcxgDIAEoCzIWLnRldGhlci52MS5Cb3VuZGlu'
    'Z0JveFIGYm91bmRzEhQKBXR5cGVzGAQgAygJUgV0eXBlcxITCgJpZBgFIAEoCUgAUgJpZIgBAU'
    'IFCgNfaWQ=');

@$core.Deprecated('Use geoFeaturesDescriptor instead')
const GeoFeatures$json = {
  '1': 'GeoFeatures',
  '2': [
    {'1': 'features', '3': 1, '4': 3, '5': 11, '6': '.tether.v1.GeoFeature', '10': 'features'},
  ],
};

/// Descriptor for `GeoFeatures`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List geoFeaturesDescriptor = $convert.base64Decode(
    'CgtHZW9GZWF0dXJlcxIxCghmZWF0dXJlcxgBIAMoCzIVLnRldGhlci52MS5HZW9GZWF0dXJlUg'
    'hmZWF0dXJlcw==');

