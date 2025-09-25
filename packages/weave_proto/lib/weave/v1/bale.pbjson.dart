//
//  Generated code. Do not modify.
//  source: weave/v1/bale.proto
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

@$core.Deprecated('Use txtDescriptor instead')
const Txt$json = {
  '1': 'Txt',
  '2': [
    {'1': 'data', '3': 1, '4': 1, '5': 9, '10': 'data'},
    {'1': 'conf', '3': 2, '4': 1, '5': 1, '10': 'conf'},
    {'1': 'transcriber', '3': 3, '4': 1, '5': 14, '6': '.weave.v1.Txt.Transcriber', '10': 'transcriber'},
    {'1': 'start_ts', '3': 4, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'startTs'},
  ],
  '4': [Txt_Transcriber$json],
};

@$core.Deprecated('Use txtDescriptor instead')
const Txt_Transcriber$json = {
  '1': 'Transcriber',
  '2': [
    {'1': 'TRANSCRIBER_UNSPECIFIED', '2': 0},
    {'1': 'TRANSCRIBER_LOCAL', '2': 1},
    {'1': 'TRANSCRIBER_WHISPER', '2': 2},
  ],
};

/// Descriptor for `Txt`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List txtDescriptor = $convert.base64Decode(
    'CgNUeHQSEgoEZGF0YRgBIAEoCVIEZGF0YRISCgRjb25mGAIgASgBUgRjb25mEjsKC3RyYW5zY3'
    'JpYmVyGAMgASgOMhkud2VhdmUudjEuVHh0LlRyYW5zY3JpYmVyUgt0cmFuc2NyaWJlchI1Cghz'
    'dGFydF90cxgEIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSB3N0YXJ0VHMiWgoLVH'
    'JhbnNjcmliZXISGwoXVFJBTlNDUklCRVJfVU5TUEVDSUZJRUQQABIVChFUUkFOU0NSSUJFUl9M'
    'T0NBTBABEhcKE1RSQU5TQ1JJQkVSX1dISVNQRVIQAg==');

@$core.Deprecated('Use metadataDescriptor instead')
const Metadata$json = {
  '1': 'Metadata',
  '2': [
    {'1': 'kv', '3': 1, '4': 3, '5': 11, '6': '.weave.v1.Metadata.KvEntry', '10': 'kv'},
  ],
  '3': [Metadata_KvEntry$json],
};

@$core.Deprecated('Use metadataDescriptor instead')
const Metadata_KvEntry$json = {
  '1': 'KvEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 11, '6': '.google.protobuf.Value', '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `Metadata`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List metadataDescriptor = $convert.base64Decode(
    'CghNZXRhZGF0YRIqCgJrdhgBIAMoCzIaLndlYXZlLnYxLk1ldGFkYXRhLkt2RW50cnlSAmt2Gk'
    '0KB0t2RW50cnkSEAoDa2V5GAEgASgJUgNrZXkSLAoFdmFsdWUYAiABKAsyFi5nb29nbGUucHJv'
    'dG9idWYuVmFsdWVSBXZhbHVlOgI4AQ==');

@$core.Deprecated('Use wavDescriptor instead')
const Wav$json = {
  '1': 'Wav',
  '2': [
    {'1': 'bytes', '3': 1, '4': 1, '5': 12, '10': 'bytes'},
    {'1': 'start_ts', '3': 2, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'startTs'},
  ],
};

/// Descriptor for `Wav`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List wavDescriptor = $convert.base64Decode(
    'CgNXYXYSFAoFYnl0ZXMYASABKAxSBWJ5dGVzEjUKCHN0YXJ0X3RzGAIgASgLMhouZ29vZ2xlLn'
    'Byb3RvYnVmLlRpbWVzdGFtcFIHc3RhcnRUcw==');

@$core.Deprecated('Use processedImageDescriptor instead')
const ProcessedImage$json = {
  '1': 'ProcessedImage',
  '2': [
    {'1': 'raw_data', '3': 1, '4': 1, '5': 12, '10': 'rawData'},
    {'1': 'processed_data_json', '3': 2, '4': 1, '5': 9, '10': 'processedDataJson'},
    {'1': 'path', '3': 3, '4': 1, '5': 9, '10': 'path'},
  ],
};

/// Descriptor for `ProcessedImage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List processedImageDescriptor = $convert.base64Decode(
    'Cg5Qcm9jZXNzZWRJbWFnZRIZCghyYXdfZGF0YRgBIAEoDFIHcmF3RGF0YRIuChNwcm9jZXNzZW'
    'RfZGF0YV9qc29uGAIgASgJUhFwcm9jZXNzZWREYXRhSnNvbhISCgRwYXRoGAMgASgJUgRwYXRo');

@$core.Deprecated('Use locationDescriptor instead')
const Location$json = {
  '1': 'Location',
  '2': [
    {'1': 'location_id', '3': 1, '4': 1, '5': 9, '10': 'locationId'},
    {'1': 'latlng', '3': 2, '4': 1, '5': 11, '6': '.weave.v1.LatLng', '10': 'latlng'},
    {'1': 'place_name', '3': 3, '4': 1, '5': 9, '10': 'placeName'},
  ],
};

/// Descriptor for `Location`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List locationDescriptor = $convert.base64Decode(
    'CghMb2NhdGlvbhIfCgtsb2NhdGlvbl9pZBgBIAEoCVIKbG9jYXRpb25JZBIoCgZsYXRsbmcYAi'
    'ABKAsyEC53ZWF2ZS52MS5MYXRMbmdSBmxhdGxuZxIdCgpwbGFjZV9uYW1lGAMgASgJUglwbGFj'
    'ZU5hbWU=');

@$core.Deprecated('Use thotDescriptor instead')
const Thot$json = {
  '1': 'Thot',
  '2': [
    {'1': 'lite', '3': 1, '4': 1, '5': 11, '6': '.weave.v1.Thot.Lite', '10': 'lite'},
    {'1': 'last_update_ts', '3': 3, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'lastUpdateTs'},
    {'1': 'state', '3': 4, '4': 1, '5': 14, '6': '.weave.v1.Thot.State', '10': 'state'},
    {'1': 'chunks', '3': 5, '4': 3, '5': 11, '6': '.weave.v1.Thot.Chunk', '10': 'chunks'},
  ],
  '3': [Thot_Lite$json, Thot_Chunk$json, Thot_Link$json],
  '4': [Thot_State$json, Thot_Type$json],
};

@$core.Deprecated('Use thotDescriptor instead')
const Thot_Lite$json = {
  '1': 'Lite',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'start_ts', '3': 2, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'startTs'},
    {'1': 'title', '3': 3, '4': 1, '5': 9, '10': 'title'},
    {'1': 'content', '3': 4, '4': 1, '5': 9, '10': 'content'},
    {'1': 'is_deleted', '3': 5, '4': 1, '5': 8, '10': 'isDeleted'},
    {'1': 'embedding', '3': 6, '4': 3, '5': 1, '10': 'embedding'},
    {'1': 'ngrams', '3': 7, '4': 3, '5': 9, '10': 'ngrams'},
    {'1': 'post_processing', '3': 8, '4': 1, '5': 13, '10': 'postProcessing'},
    {'1': 'concepts', '3': 9, '4': 3, '5': 11, '6': '.weave.v1.Concept', '10': 'concepts'},
    {'1': 'tags', '3': 10, '4': 3, '5': 11, '6': '.weave.v1.Tag', '10': 'tags'},
    {'1': 'images', '3': 11, '4': 3, '5': 11, '6': '.weave.v1.ProcessedImage', '10': 'images'},
    {'1': 'location', '3': 12, '4': 1, '5': 11, '6': '.weave.v1.Location', '10': 'location'},
    {'1': 'tz', '3': 13, '4': 1, '5': 9, '10': 'tz'},
    {'1': 'sensitive', '3': 14, '4': 1, '5': 8, '10': 'sensitive'},
    {'1': 'link', '3': 16, '4': 1, '5': 9, '10': 'link'},
    {'1': 'thot_link', '3': 17, '4': 1, '5': 11, '6': '.weave.v1.Thot.Link', '10': 'thotLink'},
    {
      '1': 'ai_generated',
      '3': 18,
      '4': 1,
      '5': 8,
      '8': {'3': true},
      '10': 'aiGenerated',
    },
    {'1': 'metadata', '3': 19, '4': 1, '5': 11, '6': '.weave.v1.Metadata', '10': 'metadata'},
    {'1': 'type', '3': 20, '4': 1, '5': 14, '6': '.weave.v1.Thot.Type', '10': 'type'},
  ],
  '4': [Thot_Lite_PostProcessing$json],
  '9': [
    {'1': 15, '2': 16},
  ],
};

@$core.Deprecated('Use thotDescriptor instead')
const Thot_Lite_PostProcessing$json = {
  '1': 'PostProcessing',
  '2': [
    {'1': 'POST_PROCESSING_UNSPECIFIED', '2': 0},
    {'1': 'POST_PROCESSING_WHISPER', '2': 1},
    {'1': 'POST_PROCESSING_EMBEDDING', '2': 2},
    {'1': 'POST_PROCESSING_ANNOTATION', '2': 4},
    {'1': 'POST_PROCESSING_HUMAN_TOUCH', '2': 8},
  ],
};

@$core.Deprecated('Use thotDescriptor instead')
const Thot_Chunk$json = {
  '1': 'Chunk',
  '2': [
    {'1': 'txt', '3': 1, '4': 1, '5': 11, '6': '.weave.v1.Txt', '10': 'txt'},
    {'1': 'wav', '3': 2, '4': 1, '5': 11, '6': '.weave.v1.Wav', '10': 'wav'},
    {'1': 'alts', '3': 3, '4': 3, '5': 11, '6': '.weave.v1.Txt', '10': 'alts'},
    {'1': 'is_transcribed', '3': 4, '4': 1, '5': 8, '10': 'isTranscribed'},
    {'1': 'words', '3': 5, '4': 3, '5': 11, '6': '.weave.v1.Thot.Chunk.Word', '10': 'words'},
    {'1': 'wav_duration_ms', '3': 6, '4': 1, '5': 1, '10': 'wavDurationMs'},
  ],
  '3': [Thot_Chunk_Word$json],
};

@$core.Deprecated('Use thotDescriptor instead')
const Thot_Chunk_Word$json = {
  '1': 'Word',
  '2': [
    {'1': 'norm', '3': 1, '4': 1, '5': 9, '10': 'norm'},
    {'1': 'repr', '3': 2, '4': 1, '5': 9, '10': 'repr'},
    {'1': 'start', '3': 3, '4': 1, '5': 1, '10': 'start'},
    {'1': 'end', '3': 4, '4': 1, '5': 1, '10': 'end'},
    {'1': 'conf', '3': 5, '4': 1, '5': 1, '10': 'conf'},
  ],
};

@$core.Deprecated('Use thotDescriptor instead')
const Thot_Link$json = {
  '1': 'Link',
  '2': [
    {'1': 'is_root', '3': 1, '4': 1, '5': 8, '10': 'isRoot'},
    {'1': 'linked_id', '3': 2, '4': 1, '5': 9, '10': 'linkedId'},
  ],
};

@$core.Deprecated('Use thotDescriptor instead')
const Thot_State$json = {
  '1': 'State',
  '2': [
    {'1': 'STATE_UNSPECIFIED', '2': 0},
    {'1': 'STATE_IDLE', '2': 1},
    {'1': 'STATE_SPINNING', '2': 2},
    {'1': 'STATE_PAUSED', '2': 3},
    {'1': 'STATE_STOPPED', '2': 4},
  ],
};

@$core.Deprecated('Use thotDescriptor instead')
const Thot_Type$json = {
  '1': 'Type',
  '2': [
    {'1': 'TYPE_UNSPECIFIED', '2': 0},
    {'1': 'TYPE_WEEKLY_SUMMARY', '2': 1},
    {'1': 'TYPE_CHAT', '2': 2},
  ],
};

/// Descriptor for `Thot`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List thotDescriptor = $convert.base64Decode(
    'CgRUaG90EicKBGxpdGUYASABKAsyEy53ZWF2ZS52MS5UaG90LkxpdGVSBGxpdGUSQAoObGFzdF'
    '91cGRhdGVfdHMYAyABKAsyGi5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wUgxsYXN0VXBkYXRl'
    'VHMSKgoFc3RhdGUYBCABKA4yFC53ZWF2ZS52MS5UaG90LlN0YXRlUgVzdGF0ZRIsCgZjaHVua3'
    'MYBSADKAsyFC53ZWF2ZS52MS5UaG90LkNodW5rUgZjaHVua3Ma2gYKBExpdGUSDgoCaWQYASAB'
    'KAlSAmlkEjUKCHN0YXJ0X3RzGAIgASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcFIHc3'
    'RhcnRUcxIUCgV0aXRsZRgDIAEoCVIFdGl0bGUSGAoHY29udGVudBgEIAEoCVIHY29udGVudBId'
    'Cgppc19kZWxldGVkGAUgASgIUglpc0RlbGV0ZWQSHAoJZW1iZWRkaW5nGAYgAygBUgllbWJlZG'
    'RpbmcSFgoGbmdyYW1zGAcgAygJUgZuZ3JhbXMSJwoPcG9zdF9wcm9jZXNzaW5nGAggASgNUg5w'
    'b3N0UHJvY2Vzc2luZxItCghjb25jZXB0cxgJIAMoCzIRLndlYXZlLnYxLkNvbmNlcHRSCGNvbm'
    'NlcHRzEiEKBHRhZ3MYCiADKAsyDS53ZWF2ZS52MS5UYWdSBHRhZ3MSMAoGaW1hZ2VzGAsgAygL'
    'Mhgud2VhdmUudjEuUHJvY2Vzc2VkSW1hZ2VSBmltYWdlcxIuCghsb2NhdGlvbhgMIAEoCzISLn'
    'dlYXZlLnYxLkxvY2F0aW9uUghsb2NhdGlvbhIOCgJ0ehgNIAEoCVICdHoSHAoJc2Vuc2l0aXZl'
    'GA4gASgIUglzZW5zaXRpdmUSEgoEbGluaxgQIAEoCVIEbGluaxIwCgl0aG90X2xpbmsYESABKA'
    'syEy53ZWF2ZS52MS5UaG90LkxpbmtSCHRob3RMaW5rEiUKDGFpX2dlbmVyYXRlZBgSIAEoCEIC'
    'GAFSC2FpR2VuZXJhdGVkEi4KCG1ldGFkYXRhGBMgASgLMhIud2VhdmUudjEuTWV0YWRhdGFSCG'
    '1ldGFkYXRhEicKBHR5cGUYFCABKA4yEy53ZWF2ZS52MS5UaG90LlR5cGVSBHR5cGUirgEKDlBv'
    'c3RQcm9jZXNzaW5nEh8KG1BPU1RfUFJPQ0VTU0lOR19VTlNQRUNJRklFRBAAEhsKF1BPU1RfUF'
    'JPQ0VTU0lOR19XSElTUEVSEAESHQoZUE9TVF9QUk9DRVNTSU5HX0VNQkVERElORxACEh4KGlBP'
    'U1RfUFJPQ0VTU0lOR19BTk5PVEFUSU9OEAQSHwobUE9TVF9QUk9DRVNTSU5HX0hVTUFOX1RPVU'
    'NIEAhKBAgPEBAa2AIKBUNodW5rEh8KA3R4dBgBIAEoCzINLndlYXZlLnYxLlR4dFIDdHh0Eh8K'
    'A3dhdhgCIAEoCzINLndlYXZlLnYxLldhdlIDd2F2EiEKBGFsdHMYAyADKAsyDS53ZWF2ZS52MS'
    '5UeHRSBGFsdHMSJQoOaXNfdHJhbnNjcmliZWQYBCABKAhSDWlzVHJhbnNjcmliZWQSLwoFd29y'
    'ZHMYBSADKAsyGS53ZWF2ZS52MS5UaG90LkNodW5rLldvcmRSBXdvcmRzEiYKD3dhdl9kdXJhdG'
    'lvbl9tcxgGIAEoAVINd2F2RHVyYXRpb25NcxpqCgRXb3JkEhIKBG5vcm0YASABKAlSBG5vcm0S'
    'EgoEcmVwchgCIAEoCVIEcmVwchIUCgVzdGFydBgDIAEoAVIFc3RhcnQSEAoDZW5kGAQgASgBUg'
    'NlbmQSEgoEY29uZhgFIAEoAVIEY29uZho8CgRMaW5rEhcKB2lzX3Jvb3QYASABKAhSBmlzUm9v'
    'dBIbCglsaW5rZWRfaWQYAiABKAlSCGxpbmtlZElkImcKBVN0YXRlEhUKEVNUQVRFX1VOU1BFQ0'
    'lGSUVEEAASDgoKU1RBVEVfSURMRRABEhIKDlNUQVRFX1NQSU5OSU5HEAISEAoMU1RBVEVfUEFV'
    'U0VEEAMSEQoNU1RBVEVfU1RPUFBFRBAEIkQKBFR5cGUSFAoQVFlQRV9VTlNQRUNJRklFRBAAEh'
    'cKE1RZUEVfV0VFS0xZX1NVTU1BUlkQARINCglUWVBFX0NIQVQQAg==');

