//
//  Generated code. Do not modify.
//  source: weave/v1/yarn.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use yarnDescriptor instead')
const Yarn$json = {
  '1': 'Yarn',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'title', '3': 2, '4': 1, '5': 9, '10': 'title'},
    {'1': 'prompt', '3': 3, '4': 1, '5': 9, '10': 'prompt'},
    {'1': 'cycle', '3': 4, '4': 1, '5': 14, '6': '.weave.v1.Yarn.Cycle', '10': 'cycle'},
    {'1': 'start_date', '3': 5, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'startDate'},
    {'1': 'end_date', '3': 6, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'endDate'},
  ],
  '4': [Yarn_Cycle$json],
};

@$core.Deprecated('Use yarnDescriptor instead')
const Yarn_Cycle$json = {
  '1': 'Cycle',
  '2': [
    {'1': 'CYCLE_UNSPECIFIED', '2': 0},
    {'1': 'CYCLE_DAILY', '2': 1},
    {'1': 'CYCLE_WEEKLY', '2': 2},
    {'1': 'CYCLE_MONTHLY', '2': 3},
  ],
};

/// Descriptor for `Yarn`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List yarnDescriptor = $convert.base64Decode(
    'CgRZYXJuEg4KAmlkGAEgASgJUgJpZBIUCgV0aXRsZRgCIAEoCVIFdGl0bGUSFgoGcHJvbXB0GA'
    'MgASgJUgZwcm9tcHQSKgoFY3ljbGUYBCABKA4yFC53ZWF2ZS52MS5ZYXJuLkN5Y2xlUgVjeWNs'
    'ZRI5CgpzdGFydF9kYXRlGAUgASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcFIJc3Rhcn'
    'REYXRlEjUKCGVuZF9kYXRlGAYgASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcFIHZW5k'
    'RGF0ZSJUCgVDeWNsZRIVChFDWUNMRV9VTlNQRUNJRklFRBAAEg8KC0NZQ0xFX0RBSUxZEAESEA'
    'oMQ1lDTEVfV0VFS0xZEAISEQoNQ1lDTEVfTU9OVEhMWRAD');

@$core.Deprecated('Use weeklySummaryResponseDescriptor instead')
const WeeklySummaryResponse$json = {
  '1': 'WeeklySummaryResponse',
  '2': [
    {'1': 'store_response', '3': 1, '4': 1, '5': 9, '10': 'storeResponse'},
  ],
};

/// Descriptor for `WeeklySummaryResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List weeklySummaryResponseDescriptor = $convert.base64Decode(
    'ChVXZWVrbHlTdW1tYXJ5UmVzcG9uc2USJQoOc3RvcmVfcmVzcG9uc2UYASABKAlSDXN0b3JlUm'
    'VzcG9uc2U=');

@$core.Deprecated('Use todoResponseDescriptor instead')
const TodoResponse$json = {
  '1': 'TodoResponse',
  '2': [
    {'1': 'pendinglist', '3': 1, '4': 3, '5': 9, '10': 'pendinglist'},
    {'1': 'donelist', '3': 2, '4': 3, '5': 9, '10': 'donelist'},
  ],
};

/// Descriptor for `TodoResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List todoResponseDescriptor = $convert.base64Decode(
    'CgxUb2RvUmVzcG9uc2USIAoLcGVuZGluZ2xpc3QYASADKAlSC3BlbmRpbmdsaXN0EhoKCGRvbm'
    'VsaXN0GAIgAygJUghkb25lbGlzdA==');

