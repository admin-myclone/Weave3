//
//  Generated code. Do not modify.
//  source: weave/v1/context.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use contextDescriptor instead')
const Context$json = {
  '1': 'Context',
  '2': [
    {'1': 'mind', '3': 1, '4': 3, '5': 11, '6': '.weave.v1.Context.Mind', '10': 'mind'},
    {'1': 'body', '3': 2, '4': 3, '5': 11, '6': '.weave.v1.Context.Body', '10': 'body'},
  ],
  '3': [Context_Mind$json, Context_Body$json],
};

@$core.Deprecated('Use contextDescriptor instead')
const Context_Mind$json = {
  '1': 'Mind',
  '2': [
    {'1': 'type', '3': 1, '4': 1, '5': 14, '6': '.weave.v1.Context.Mind.Type', '10': 'type'},
    {'1': 'value', '3': 2, '4': 1, '5': 2, '10': 'value'},
  ],
  '4': [Context_Mind_Type$json],
};

@$core.Deprecated('Use contextDescriptor instead')
const Context_Mind_Type$json = {
  '1': 'Type',
  '2': [
    {'1': 'TYPE_UNSPECIFIED', '2': 0},
    {'1': 'TYPE_VALENCE', '2': 1},
    {'1': 'TYPE_AROUSAL', '2': 2},
    {'1': 'TYPE_DOMINANCE', '2': 3},
    {'1': 'TYPE_STRESS', '2': 4},
    {'1': 'TYPE_SOCIAL', '2': 5},
  ],
};

@$core.Deprecated('Use contextDescriptor instead')
const Context_Body$json = {
  '1': 'Body',
  '2': [
    {'1': 'type', '3': 1, '4': 1, '5': 14, '6': '.weave.v1.Context.Body.Type', '10': 'type'},
    {'1': 'value', '3': 2, '4': 1, '5': 2, '10': 'value'},
  ],
  '4': [Context_Body_Type$json],
};

@$core.Deprecated('Use contextDescriptor instead')
const Context_Body_Type$json = {
  '1': 'Type',
  '2': [
    {'1': 'TYPE_UNSPECIFIED', '2': 0},
    {'1': 'TYPE_CONDITION', '2': 1},
    {'1': 'TYPE_SLEEP', '2': 2},
    {'1': 'TYPE_ACTIVITY', '2': 3},
    {'1': 'TYPE_NUTRITION', '2': 4},
  ],
};

/// Descriptor for `Context`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List contextDescriptor = $convert.base64Decode(
    'CgdDb250ZXh0EioKBG1pbmQYASADKAsyFi53ZWF2ZS52MS5Db250ZXh0Lk1pbmRSBG1pbmQSKg'
    'oEYm9keRgCIAMoCzIWLndlYXZlLnYxLkNvbnRleHQuQm9keVIEYm9keRrFAQoETWluZBIvCgR0'
    'eXBlGAEgASgOMhsud2VhdmUudjEuQ29udGV4dC5NaW5kLlR5cGVSBHR5cGUSFAoFdmFsdWUYAi'
    'ABKAJSBXZhbHVlInYKBFR5cGUSFAoQVFlQRV9VTlNQRUNJRklFRBAAEhAKDFRZUEVfVkFMRU5D'
    'RRABEhAKDFRZUEVfQVJPVVNBTBACEhIKDlRZUEVfRE9NSU5BTkNFEAMSDwoLVFlQRV9TVFJFU1'
    'MQBBIPCgtUWVBFX1NPQ0lBTBAFGrYBCgRCb2R5Ei8KBHR5cGUYASABKA4yGy53ZWF2ZS52MS5D'
    'b250ZXh0LkJvZHkuVHlwZVIEdHlwZRIUCgV2YWx1ZRgCIAEoAlIFdmFsdWUiZwoEVHlwZRIUCh'
    'BUWVBFX1VOU1BFQ0lGSUVEEAASEgoOVFlQRV9DT05ESVRJT04QARIOCgpUWVBFX1NMRUVQEAIS'
    'EQoNVFlQRV9BQ1RJVklUWRADEhIKDlRZUEVfTlVUUklUSU9OEAQ=');

