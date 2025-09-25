//
//  Generated code. Do not modify.
//  source: weave/v1/tag.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use tagDescriptor instead')
const Tag$json = {
  '1': 'Tag',
  '2': [
    {'1': 'type', '3': 1, '4': 1, '5': 14, '6': '.weave.v1.Tag.Type', '10': 'type'},
    {'1': 'centrality', '3': 5, '4': 1, '5': 2, '10': 'centrality'},
    {'1': 'start_word', '3': 3, '4': 1, '5': 13, '10': 'startWord'},
    {'1': 'end_word', '3': 4, '4': 1, '5': 13, '10': 'endWord'},
  ],
  '4': [Tag_Type$json],
  '9': [
    {'1': 2, '2': 3},
  ],
};

@$core.Deprecated('Use tagDescriptor instead')
const Tag_Type$json = {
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

/// Descriptor for `Tag`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tagDescriptor = $convert.base64Decode(
    'CgNUYWcSJgoEdHlwZRgBIAEoDjISLndlYXZlLnYxLlRhZy5UeXBlUgR0eXBlEh4KCmNlbnRyYW'
    'xpdHkYBSABKAJSCmNlbnRyYWxpdHkSHQoKc3RhcnRfd29yZBgDIAEoDVIJc3RhcnRXb3JkEhkK'
    'CGVuZF93b3JkGAQgASgNUgdlbmRXb3JkIoQDCgRUeXBlEhQKEFRZUEVfVU5TUEVDSUZJRUQQAB'
    'IfChtUWVBFX1BFUlNPTkFMX1JFTEFUSU9OU0hJUFMQARIfChtUWVBFX1BMQUNFU19DVUxUVVJB'
    'TF9FVkVOVFMQAhIeChpUWVBFX0dPQUxTX1BFUlNPTkFMX0dST1dUSBADEhkKFVRZUEVfSEVBTF'
    'RIX0xJRkVTVFlMRRAEEiYKIlRZUEVfV09SS19QUk9GRVNTSU9OQUxfREVWRUxPUE1FTlQQBRIn'
    'CiNUWVBFX0NSRUFUSVZFX0VYUFJFU1NJVkVfQUNUSVZJVElFUxAGEhkKFVRZUEVfTUVESUFfVE'
    'VDSE5PTE9HWRAHEhsKF1RZUEVfRklOQU5DSUFMX0VDT05PTUlDEAgSIAocVFlQRV9TUElSSVRV'
    'QUxfRU5WSVJPTk1FTlRBTBAJEiQKIFRZUEVfU09DSUFMX0NPTU1VTklUWV9FTkdBR0VNRU5UEA'
    'oSGAoUVFlQRV9QT0xJVElDQUxfVklFV1MQC0oECAIQAw==');

