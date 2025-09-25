import 'dart:collection';
import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:protobuf/protobuf.dart' as $pb;

class Stable {
  /// Returns a SHA1 hash from a text.
  static String textHash(String text) {
    final digest = sha1.convert(utf8.encode(text));
    return digest.toString();
  }

  /// Returns a SHA1 hash from a sorted JSON representation of [data].
  static String pbHash($pb.GeneratedMessage data) {
    // Compute the SHA1 hash.
    final digest = sha1.convert(utf8.encode(json(data)));
    return digest.toString();
  }

  /// Returns a stable JSON representation of [data].
  static String json($pb.GeneratedMessage data) {
    final jsonMap = data.toProto3Json() as Map<String, dynamic>;
    final sortedData = sortJson(jsonMap);
    return jsonEncode(sortedData);
  }

  /// Recursively sorts a JSON-like object (Map or List) and returns it.
  static dynamic sortJson(dynamic value) {
    if (value is Map) {
      // Use a SplayTreeMap to ensure keys are sorted
      final sortedMap = SplayTreeMap<String, dynamic>();
      value.forEach((key, val) {
        sortedMap[key.toString()] = sortJson(val);
      });
      return sortedMap;
    } else if (value is List) {
      return value.map((e) => sortJson(e)).toList();
    }
    return value;
  }
}
