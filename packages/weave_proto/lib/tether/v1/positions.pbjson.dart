//
//  Generated code. Do not modify.
//  source: tether/v1/positions.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use positionDescriptor instead')
const Position$json = {
  '1': 'Position',
  '2': [
    {'1': 'latlng', '3': 1, '4': 1, '5': 11, '6': '.tether.v1.LatLng', '10': 'latlng'},
    {'1': 'accuracy', '3': 2, '4': 1, '5': 1, '9': 0, '10': 'accuracy', '17': true},
    {'1': 'altitude', '3': 3, '4': 1, '5': 1, '9': 1, '10': 'altitude', '17': true},
    {'1': 'altitude_accuracy', '3': 4, '4': 1, '5': 1, '9': 2, '10': 'altitudeAccuracy', '17': true},
    {'1': 'heading', '3': 5, '4': 1, '5': 1, '9': 3, '10': 'heading', '17': true},
    {'1': 'heading_accuracy', '3': 6, '4': 1, '5': 1, '9': 4, '10': 'headingAccuracy', '17': true},
    {'1': 'speed', '3': 7, '4': 1, '5': 1, '9': 5, '10': 'speed', '17': true},
    {'1': 'speed_accuracy', '3': 8, '4': 1, '5': 1, '9': 6, '10': 'speedAccuracy', '17': true},
    {'1': 'floor', '3': 9, '4': 1, '5': 5, '9': 7, '10': 'floor', '17': true},
    {'1': 'elevation', '3': 11, '4': 1, '5': 1, '9': 8, '10': 'elevation', '17': true},
    {'1': 'timestamp', '3': 10, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'timestamp'},
  ],
  '8': [
    {'1': '_accuracy'},
    {'1': '_altitude'},
    {'1': '_altitude_accuracy'},
    {'1': '_heading'},
    {'1': '_heading_accuracy'},
    {'1': '_speed'},
    {'1': '_speed_accuracy'},
    {'1': '_floor'},
    {'1': '_elevation'},
  ],
};

/// Descriptor for `Position`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List positionDescriptor = $convert.base64Decode(
    'CghQb3NpdGlvbhIpCgZsYXRsbmcYASABKAsyES50ZXRoZXIudjEuTGF0TG5nUgZsYXRsbmcSHw'
    'oIYWNjdXJhY3kYAiABKAFIAFIIYWNjdXJhY3mIAQESHwoIYWx0aXR1ZGUYAyABKAFIAVIIYWx0'
    'aXR1ZGWIAQESMAoRYWx0aXR1ZGVfYWNjdXJhY3kYBCABKAFIAlIQYWx0aXR1ZGVBY2N1cmFjeY'
    'gBARIdCgdoZWFkaW5nGAUgASgBSANSB2hlYWRpbmeIAQESLgoQaGVhZGluZ19hY2N1cmFjeRgG'
    'IAEoAUgEUg9oZWFkaW5nQWNjdXJhY3mIAQESGQoFc3BlZWQYByABKAFIBVIFc3BlZWSIAQESKg'
    'oOc3BlZWRfYWNjdXJhY3kYCCABKAFIBlINc3BlZWRBY2N1cmFjeYgBARIZCgVmbG9vchgJIAEo'
    'BUgHUgVmbG9vcogBARIhCgllbGV2YXRpb24YCyABKAFICFIJZWxldmF0aW9uiAEBEjgKCXRpbW'
    'VzdGFtcBgKIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSCXRpbWVzdGFtcEILCglf'
    'YWNjdXJhY3lCCwoJX2FsdGl0dWRlQhQKEl9hbHRpdHVkZV9hY2N1cmFjeUIKCghfaGVhZGluZ0'
    'ITChFfaGVhZGluZ19hY2N1cmFjeUIICgZfc3BlZWRCEQoPX3NwZWVkX2FjY3VyYWN5QggKBl9m'
    'bG9vckIMCgpfZWxldmF0aW9u');

@$core.Deprecated('Use positionsDescriptor instead')
const Positions$json = {
  '1': 'Positions',
  '2': [
    {'1': 'positions', '3': 1, '4': 3, '5': 11, '6': '.tether.v1.Position', '10': 'positions'},
  ],
};

/// Descriptor for `Positions`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List positionsDescriptor = $convert.base64Decode(
    'CglQb3NpdGlvbnMSMQoJcG9zaXRpb25zGAEgAygLMhMudGV0aGVyLnYxLlBvc2l0aW9uUglwb3'
    'NpdGlvbnM=');

