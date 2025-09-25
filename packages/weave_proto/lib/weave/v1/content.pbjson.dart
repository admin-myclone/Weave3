//
//  Generated code. Do not modify.
//  source: weave/v1/content.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use contentDescriptor instead')
const Content$json = {
  '1': 'Content',
  '2': [
    {'1': 'type', '3': 1, '4': 1, '5': 14, '6': '.weave.v1.Content.Type', '10': 'type'},
  ],
  '4': [Content_Type$json],
};

@$core.Deprecated('Use contentDescriptor instead')
const Content_Type$json = {
  '1': 'Type',
  '2': [
    {'1': 'TYPE_UNSPECIFIED', '2': 0},
    {'1': 'TYPE_PERSONAL_RELATIONSHIPS', '2': 1},
    {'1': 'TYPE_PLACES_CULTURAL_EVENTS', '2': 2},
    {'1': 'TYPE_GOALS_PERSONAL_GROWTH', '2': 3},
    {'1': 'TYPE_HEALTH_LIFESTYLE', '2': 4},
    {'1': 'TYPE_WORK_PROFESSIONAL_DEVELOPMENT', '2': 5},
    {'1': 'TYPE_CREATIVE_EXPRESSIVE_ACTIVITIES', '2': 6},
    {'1': 'TYPE_MEDIA_TECHNOLOGY', '2': 7},
    {'1': 'TYPE_FINANCIAL_ECONOMIC', '2': 8},
    {'1': 'TYPE_SPIRITUAL_ENVIRONMENTAL', '2': 9},
    {'1': 'TYPE_SOCIAL_COMMUNITY_ENGAGEMENT', '2': 10},
    {'1': 'TYPE_POLITICAL_VIEWS', '2': 11},
  ],
};

/// Descriptor for `Content`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List contentDescriptor = $convert.base64Decode(
    'CgdDb250ZW50EioKBHR5cGUYASABKA4yFi53ZWF2ZS52MS5Db250ZW50LlR5cGVSBHR5cGUihA'
    'MKBFR5cGUSFAoQVFlQRV9VTlNQRUNJRklFRBAAEh8KG1RZUEVfUEVSU09OQUxfUkVMQVRJT05T'
    'SElQUxABEh8KG1RZUEVfUExBQ0VTX0NVTFRVUkFMX0VWRU5UUxACEh4KGlRZUEVfR09BTFNfUE'
    'VSU09OQUxfR1JPV1RIEAMSGQoVVFlQRV9IRUFMVEhfTElGRVNUWUxFEAQSJgoiVFlQRV9XT1JL'
    'X1BST0ZFU1NJT05BTF9ERVZFTE9QTUVOVBAFEicKI1RZUEVfQ1JFQVRJVkVfRVhQUkVTU0lWRV'
    '9BQ1RJVklUSUVTEAYSGQoVVFlQRV9NRURJQV9URUNITk9MT0dZEAcSGwoXVFlQRV9GSU5BTkNJ'
    'QUxfRUNPTk9NSUMQCBIgChxUWVBFX1NQSVJJVFVBTF9FTlZJUk9OTUVOVEFMEAkSJAogVFlQRV'
    '9TT0NJQUxfQ09NTVVOSVRZX0VOR0FHRU1FTlQQChIYChRUWVBFX1BPTElUSUNBTF9WSUVXUxAL');

