//
//  Generated code. Do not modify.
//  source: tether/v1/schema.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use senseDescriptor instead')
const Sense$json = {
  '1': 'Sense',
  '2': [
    {'1': 'path', '3': 1, '4': 1, '5': 9, '10': 'path'},
    {'1': 'hash', '3': 2, '4': 1, '5': 9, '10': 'hash'},
    {'1': 'origin', '3': 3, '4': 1, '5': 14, '6': '.tether.v1.Sense.Origin', '10': 'origin'},
    {'1': 'data', '3': 4, '4': 1, '5': 11, '6': '.tether.v1.Sense.Data', '9': 0, '10': 'data', '17': true},
    {'1': 'type', '3': 5, '4': 1, '5': 14, '6': '.tether.v1.Sense.Type', '10': 'type'},
    {'1': 'metadata', '3': 6, '4': 1, '5': 11, '6': '.google.protobuf.Struct', '10': 'metadata'},
    {'1': 'updated_at', '3': 7, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'updatedAt'},
    {'1': 'echo_status', '3': 8, '4': 1, '5': 14, '6': '.tether.v1.Sense.EchoStatus', '10': 'echoStatus'},
  ],
  '3': [Sense_Data$json],
  '4': [Sense_Origin$json, Sense_Type$json, Sense_EchoStatus$json],
  '8': [
    {'1': '_data'},
  ],
};

@$core.Deprecated('Use senseDescriptor instead')
const Sense_Data$json = {
  '1': 'Data',
  '2': [
    {'1': 'text', '3': 1, '4': 1, '5': 9, '10': 'text'},
    {'1': 'audio', '3': 2, '4': 1, '5': 12, '10': 'audio'},
    {'1': 'image', '3': 3, '4': 1, '5': 12, '10': 'image'},
    {'1': 'positions', '3': 4, '4': 1, '5': 11, '6': '.tether.v1.Positions', '10': 'positions'},
    {'1': 'health', '3': 5, '4': 1, '5': 11, '6': '.tether.v1.HealthData', '10': 'health'},
  ],
};

@$core.Deprecated('Use senseDescriptor instead')
const Sense_Origin$json = {
  '1': 'Origin',
  '2': [
    {'1': 'ORIGIN_UNSPECIFIED', '2': 0},
    {'1': 'ORIGIN_USER', '2': 1},
    {'1': 'ORIGIN_CLONE', '2': 2},
    {'1': 'ORIGIN_SYSTEM', '2': 3},
  ],
};

@$core.Deprecated('Use senseDescriptor instead')
const Sense_Type$json = {
  '1': 'Type',
  '2': [
    {'1': 'TYPE_UNSPECIFIED', '2': 0},
    {'1': 'TYPE_TEXT', '2': 1},
    {'1': 'TYPE_AUDIO', '2': 2},
    {'1': 'TYPE_IMAGE', '2': 3},
    {'1': 'TYPE_POSITIONS', '2': 4},
    {'1': 'TYPE_HEALTH', '2': 5},
  ],
};

@$core.Deprecated('Use senseDescriptor instead')
const Sense_EchoStatus$json = {
  '1': 'EchoStatus',
  '2': [
    {'1': 'ECHO_STATUS_UNSPECIFIED', '2': 0},
    {'1': 'ECHO_STATUS_SUCCESS', '2': 1},
    {'1': 'ECHO_STATUS_FAILURE', '2': 2},
  ],
};

/// Descriptor for `Sense`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List senseDescriptor = $convert.base64Decode(
    'CgVTZW5zZRISCgRwYXRoGAEgASgJUgRwYXRoEhIKBGhhc2gYAiABKAlSBGhhc2gSLwoGb3JpZ2'
    'luGAMgASgOMhcudGV0aGVyLnYxLlNlbnNlLk9yaWdpblIGb3JpZ2luEi4KBGRhdGEYBCABKAsy'
    'FS50ZXRoZXIudjEuU2Vuc2UuRGF0YUgAUgRkYXRhiAEBEikKBHR5cGUYBSABKA4yFS50ZXRoZX'
    'IudjEuU2Vuc2UuVHlwZVIEdHlwZRIzCghtZXRhZGF0YRgGIAEoCzIXLmdvb2dsZS5wcm90b2J1'
    'Zi5TdHJ1Y3RSCG1ldGFkYXRhEjkKCnVwZGF0ZWRfYXQYByABKAsyGi5nb29nbGUucHJvdG9idW'
    'YuVGltZXN0YW1wUgl1cGRhdGVkQXQSPAoLZWNob19zdGF0dXMYCCABKA4yGy50ZXRoZXIudjEu'
    'U2Vuc2UuRWNob1N0YXR1c1IKZWNob1N0YXR1cxqpAQoERGF0YRISCgR0ZXh0GAEgASgJUgR0ZX'
    'h0EhQKBWF1ZGlvGAIgASgMUgVhdWRpbxIUCgVpbWFnZRgDIAEoDFIFaW1hZ2USMgoJcG9zaXRp'
    'b25zGAQgASgLMhQudGV0aGVyLnYxLlBvc2l0aW9uc1IJcG9zaXRpb25zEi0KBmhlYWx0aBgFIA'
    'EoCzIVLnRldGhlci52MS5IZWFsdGhEYXRhUgZoZWFsdGgiVgoGT3JpZ2luEhYKEk9SSUdJTl9V'
    'TlNQRUNJRklFRBAAEg8KC09SSUdJTl9VU0VSEAESEAoMT1JJR0lOX0NMT05FEAISEQoNT1JJR0'
    'lOX1NZU1RFTRADInAKBFR5cGUSFAoQVFlQRV9VTlNQRUNJRklFRBAAEg0KCVRZUEVfVEVYVBAB'
    'Eg4KClRZUEVfQVVESU8QAhIOCgpUWVBFX0lNQUdFEAMSEgoOVFlQRV9QT1NJVElPTlMQBBIPCg'
    'tUWVBFX0hFQUxUSBAFIlsKCkVjaG9TdGF0dXMSGwoXRUNIT19TVEFUVVNfVU5TUEVDSUZJRUQQ'
    'ABIXChNFQ0hPX1NUQVRVU19TVUNDRVNTEAESFwoTRUNIT19TVEFUVVNfRkFJTFVSRRACQgcKBV'
    '9kYXRh');

