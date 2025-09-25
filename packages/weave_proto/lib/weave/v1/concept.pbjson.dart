//
//  Generated code. Do not modify.
//  source: weave/v1/concept.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use conceptDescriptor instead')
const Concept$json = {
  '1': 'Concept',
  '2': [
    {'1': 'type', '3': 1, '4': 1, '5': 14, '6': '.weave.v1.Concept.Type', '10': 'type'},
    {'1': 'concept', '3': 2, '4': 1, '5': 9, '10': 'concept'},
    {'1': 'attributes', '3': 3, '4': 3, '5': 9, '10': 'attributes'},
    {'1': 'synonyms', '3': 4, '4': 3, '5': 9, '10': 'synonyms'},
  ],
  '4': [Concept_Type$json],
};

@$core.Deprecated('Use conceptDescriptor instead')
const Concept_Type$json = {
  '1': 'Type',
  '2': [
    {'1': 'TYPE_UNSPECIFIED', '2': 0},
    {'1': 'TYPE_WHO', '2': 1},
    {'1': 'TYPE_WHAT', '2': 2},
    {'1': 'TYPE_WHEN', '2': 3},
    {'1': 'TYPE_WHERE', '2': 4},
    {'1': 'TYPE_WHY', '2': 5},
    {'1': 'TYPE_HOW', '2': 6},
  ],
};

/// Descriptor for `Concept`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List conceptDescriptor = $convert.base64Decode(
    'CgdDb25jZXB0EioKBHR5cGUYASABKA4yFi53ZWF2ZS52MS5Db25jZXB0LlR5cGVSBHR5cGUSGA'
    'oHY29uY2VwdBgCIAEoCVIHY29uY2VwdBIeCgphdHRyaWJ1dGVzGAMgAygJUgphdHRyaWJ1dGVz'
    'EhoKCHN5bm9ueW1zGAQgAygJUghzeW5vbnltcyJ0CgRUeXBlEhQKEFRZUEVfVU5TUEVDSUZJRU'
    'QQABIMCghUWVBFX1dITxABEg0KCVRZUEVfV0hBVBACEg0KCVRZUEVfV0hFThADEg4KClRZUEVf'
    'V0hFUkUQBBIMCghUWVBFX1dIWRAFEgwKCFRZUEVfSE9XEAY=');

