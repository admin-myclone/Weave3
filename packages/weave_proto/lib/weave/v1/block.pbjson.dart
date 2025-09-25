//
//  Generated code. Do not modify.
//  source: weave/v1/block.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use blobDescriptor instead')
const Blob$json = {
  '1': 'Blob',
  '2': [
    {'1': 'peher', '3': 1, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'peher'},
    {'1': 'senses', '3': 2, '4': 3, '5': 11, '6': '.tether.v1.Sense', '10': 'senses'},
  ],
};

/// Descriptor for `Blob`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List blobDescriptor = $convert.base64Decode(
    'CgRCbG9iEjAKBXBlaGVyGAEgASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcFIFcGVoZX'
    'ISKAoGc2Vuc2VzGAIgAygLMhAudGV0aGVyLnYxLlNlbnNlUgZzZW5zZXM=');

@$core.Deprecated('Use blockDescriptor instead')
const Block$json = {
  '1': 'Block',
  '2': [
    {'1': 'index', '3': 1, '4': 1, '5': 3, '10': 'index'},
    {'1': 'peher', '3': 2, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'peher'},
    {'1': 'hash', '3': 3, '4': 1, '5': 9, '10': 'hash'},
    {'1': 'prev_hash', '3': 4, '4': 1, '5': 9, '10': 'prevHash'},
    {'1': 'sense_hashes', '3': 5, '4': 3, '5': 11, '6': '.weave.v1.Block.Hash', '10': 'senseHashes'},
  ],
  '3': [Block_Hash$json],
};

@$core.Deprecated('Use blockDescriptor instead')
const Block_Hash$json = {
  '1': 'Hash',
  '2': [
    {'1': 'sense_path', '3': 1, '4': 1, '5': 9, '10': 'sensePath'},
    {'1': 'hash', '3': 2, '4': 1, '5': 9, '10': 'hash'},
    {'1': 'type', '3': 3, '4': 1, '5': 14, '6': '.tether.v1.Sense.Type', '10': 'type'},
    {'1': 'echo_status', '3': 4, '4': 1, '5': 14, '6': '.tether.v1.Sense.EchoStatus', '10': 'echoStatus'},
    {'1': 'origin', '3': 5, '4': 1, '5': 14, '6': '.tether.v1.Sense.Origin', '10': 'origin'},
  ],
};

/// Descriptor for `Block`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List blockDescriptor = $convert.base64Decode(
    'CgVCbG9jaxIUCgVpbmRleBgBIAEoA1IFaW5kZXgSMAoFcGVoZXIYAiABKAsyGi5nb29nbGUucH'
    'JvdG9idWYuVGltZXN0YW1wUgVwZWhlchISCgRoYXNoGAMgASgJUgRoYXNoEhsKCXByZXZfaGFz'
    'aBgEIAEoCVIIcHJldkhhc2gSNwoMc2Vuc2VfaGFzaGVzGAUgAygLMhQud2VhdmUudjEuQmxvY2'
    'suSGFzaFILc2Vuc2VIYXNoZXMa0wEKBEhhc2gSHQoKc2Vuc2VfcGF0aBgBIAEoCVIJc2Vuc2VQ'
    'YXRoEhIKBGhhc2gYAiABKAlSBGhhc2gSKQoEdHlwZRgDIAEoDjIVLnRldGhlci52MS5TZW5zZS'
    '5UeXBlUgR0eXBlEjwKC2VjaG9fc3RhdHVzGAQgASgOMhsudGV0aGVyLnYxLlNlbnNlLkVjaG9T'
    'dGF0dXNSCmVjaG9TdGF0dXMSLwoGb3JpZ2luGAUgASgOMhcudGV0aGVyLnYxLlNlbnNlLk9yaW'
    'dpblIGb3JpZ2lu');

