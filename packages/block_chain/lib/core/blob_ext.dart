import 'dart:math';
import 'dart:typed_data';

import 'package:block_chain/core/sense_ext.dart';
import 'package:collection/collection.dart';
import 'package:common/hexagram.dart';
import 'package:common/peher.dart';
import 'package:flutter/material.dart';
import 'package:weave_proto/weave/v1/block.pb.dart';

/// Extension methods for the [Blob] class.
class BlobExt {
  final Blob _blob;
  late Color _color;
  late String _hexagram;
  final List<SenseExt> _senses = [];
  final List<String> _tetherIds = [];

  /// The peher of the blob.
  DateTime get peher => _blob.peher.toDateTime(toLocal: true);

  /// The color of the blob.
  Color get color => _color;

  /// The hexagram of the blob.
  String get hexagram => _hexagram;

  /// The senses of the blob.
  List<SenseExt> get senses => UnmodifiableListView(_senses);

  /// The number of senses in the block.
  int get numSenses => _blob.senses.length;

  /// The tether IDs associated with this blob.
  List<String> get tetherIds => UnmodifiableListView(_tetherIds);

  BlobExt({required Blob blob}) : _blob = blob {
    _senses.addAll(blob.senses.map((s) => SenseExt(sense: s)));
    _refresh();
  }

  /// Inserts multiple senses into the blob in the correct order.
  /// Also checks for tetherId in metadata and updates the tetherIds list.
  void insertSenses(List<SenseExt> newSenses) {
    if (newSenses.isEmpty) return;

    for (final sense in newSenses) {
      final index = _indexOf(sense);
      _senses.insert(index, sense);
      _blob.senses.insert(index, sense.naked);

      // Check if the sense has a tether ID
      final tetherId = sense.tetherId;
      if (tetherId.isNotEmpty) _insertTetherId(tetherId);
    }

    _refresh();
  }

  /// Returns a long stamp of the blob.
  WidgetSpan stamp({String? title = ''}) {
    return WidgetSpan(
      child: Tooltip(
        decoration: BoxDecoration(
          color: peher.color,
          borderRadius: BorderRadius.circular(4),
        ),
        richMessage: TextSpan(
          text: Hexagram.name(hexagram),
          style: TextStyle(color: color),
        ),
        child: RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: '[',
                style: TextStyle(color: peher.color),
              ),
              TextSpan(
                text: '$title',
                style: TextStyle(color: peher.color),
              ),
              TextSpan(
                text: hexagram,
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextSpan(
                text: ']',
                style: TextStyle(color: peher.color),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Returns a snippet of the blob.
  WidgetSpan snippet({String title = ''}) {
    return WidgetSpan(
      child: RichText(
        text: TextSpan(
          children: [
            stamp(title: title),
            ...senses.map((sense) => sense.stamp()),
          ],
        ),
      ),
    );
  }

  /// Returns a buffer representation of the blob.
  Uint8List toBuffer() => _blob.writeToBuffer();

  /// Returns the index of the given sense in the blob.
  /// Uses binary search to find the correct position.
  /// Senses are sorted by path first, then by update time in ascending order (oldest first).
  int _indexOf(SenseExt sense) {
    // Use lowerBound to find where to insert the sense
    // This function will find the position where the element should be inserted
    // We use a custom comparator that sorts by timestamp first (ascending order), then by path
    final insertAt = lowerBound(senses, sense, compare: (a, b) {
      // First compare timestamps (ascending order)
      final timeComparison = a.updatedAt.compareTo(b.updatedAt);
      if (timeComparison != 0) return timeComparison;

      // For senses with the same timestamp, sort by path
      return a.path.compareTo(b.path);
    });

    return insertAt;
  }

  /// Inserts a tether ID into the _tetherIds list in sorted order.
  /// Avoids duplicates.
  void _insertTetherId(String tetherId) {
    // Insert in sorted order to avoid needing to sort later
    var insertIndex = 0;
    var isDuplicate = false;

    while (insertIndex < _tetherIds.length) {
      final comparison = _tetherIds[insertIndex].compareTo(tetherId);
      if (comparison == 0) {
        // Found a duplicate, no need to insert
        isDuplicate = true;
        break;
      } else if (comparison > 0) {
        // Found the insertion point
        break;
      }
      insertIndex++;
    }

    // Only insert if it's not a duplicate
    if (!isDuplicate) {
      _tetherIds.insert(insertIndex, tetherId);
    }
  }

  /// Recomputes the color and hexagram of the blob.
  void _refresh() {
    if (_blob.senses.isEmpty) {
      _color = Colors.transparent;
      _hexagram = Hexagram.fromIndex(1);
      return;
    }

    double sumIndex = 0;
    double sumRed = 0;
    double sumGreen = 0;
    double sumBlue = 0;
    double sumStrength = 0;
    for (final sense in senses) {
      final sqStrength = sense.strength * sense.strength;
      sumIndex += Hexagram.toIndex(sense.hexagram) * sqStrength;
      sumRed += sense.color.r * sqStrength;
      sumGreen += sense.color.g * sqStrength;
      sumBlue += sense.color.b * sqStrength;
      sumStrength += sqStrength;
    }

    // Cache the hexagram.
    final avgIndex = sumIndex ~/ sumStrength;
    _hexagram = Hexagram.fromIndex(avgIndex);

    final avgRed = (sumRed / sumStrength * 255).toInt();
    final avgGreen = (sumGreen / sumStrength * 255).toInt();
    final avgBlue = (sumBlue / sumStrength * 255).toInt();
    final alpha = (sqrt(sumStrength / _blob.senses.length) * 255).toInt();

    // Convert to ARGB color.
    _color = Color.fromARGB(alpha, avgRed, avgGreen, avgBlue);
  }

  @override
  String toString() {
    return 'Blob(peher: $peher, senses: ${_blob.senses.length}, tetherIds: ${_tetherIds.length})';
  }
}
