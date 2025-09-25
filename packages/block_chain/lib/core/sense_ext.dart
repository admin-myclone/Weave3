import 'dart:math';

import 'package:common/hexagram.dart';
import 'package:common/peher.dart';
import 'package:common/stable.dart';
import 'package:flutter/material.dart';
import 'package:weave_proto/tether/v1/schema.pb.dart';

/// Extends Sense with color, hash calculation, and validation.
/// Uses assert statements to validate sense properties.
class SenseExt {
  final Sense _sense;
  late final Color _color;

  /// Creates a validated sense with default hexagram and strength if not set.
  /// Does not populate hash. Uses assert statements to validate properties.
  factory SenseExt({required Sense sense}) => SenseExt._(sense);

  /// Sets defaults and validates the sense.
  SenseExt._(Sense sense) : _sense = (sense) {
    // Clear data to avoid writing it to the filesystem.
    sense.clearData();
    _validate();
    _color = _calculateColor();
  }

  /// Creates a validated sense and populates its hash.
  /// Uses assert statements to validate properties.
  factory SenseExt.wrap({required Sense sense}) {
    return SenseExt._(sense).._populateHash();
  }

  /// Just wraps the sense without validating it.
  SenseExt.naked(Sense sense) : _sense = sense {
    _color = _calculateColor();
  }

  /// Verifies required fields are set using assert statements.
  void _validate() {
    assert(_sense.path.isNotEmpty, 'Sense path cannot be empty');
    assert(_sense.type != Sense_Type.TYPE_UNSPECIFIED,
        'Sense type must be specified');
    assert(_sense.hasUpdatedAt(), 'Sense must have updatedAt timestamp');
    assert(
        _sense.hasOrigin() && _sense.origin != Sense_Origin.ORIGIN_UNSPECIFIED,
        'Sense origin must be set and not unspecified');
  }

  /// Calculates and sets the hash (data should already be cleared)
  void _populateHash() {
    _sense.clearHash();
    _sense.hash = Stable.pbHash(_sense);
  }

  /// Returns the underlying protobuf Sense.
  Sense get naked => _sense;

  /// Returns the hash of the sense.
  String get hash => _sense.hash;

  /// Returns the path of the sense.
  String get path => _sense.path;

  /// Returns the peher of the sense.
  DateTime get peher => _sense.updatedAt.toDateTime(toLocal: true).peher;

  /// Returns the updated at of the sense.
  DateTime get updatedAt => _sense.updatedAt.toDateTime(toLocal: true);

  /// Returns the hexagram of the sense (default to Hexagram 1).
  String get hexagram => Hexagram.fromIndex(1);

  /// Returns the strength of the sense.
  double get strength => 1.0;

  /// Returns the embedding vector of the sense (default to empty list).
  List<double> get embedding => [];

  /// Returns the echo status of the sense.
  Sense_EchoStatus get echoStatus => _sense.echoStatus;

  /// Returns the color of the sense.
  Color get color => _color;

  /// Returns the type of the sense.
  Sense_Type get type => _sense.type;

  /// Returns the origin of the sense.
  Sense_Origin get origin => _sense.origin;

  /// Returns the tether ID of the sense from metadata, or empty string if not present.
  String get tetherId {
    if (_sense.hasMetadata() &&
        _sense.metadata.fields.containsKey('tether-id')) {
      return _sense.metadata.fields['tether-id']!.stringValue;
    }
    return '';
  }

  /// Calculates the color from the embedding vector.
  Color _calculateColor() {
    final vector = embedding;
    double redSqSum = 0;
    var redCount = 0;
    double greenSqSum = 0;
    var greenCount = 0;
    double blueSqSum = 0;
    var blueCount = 0;

    // Accumulate the sum of squares for each color channel.
    for (var i = 0; i < vector.length; i++) {
      final value = vector[i];
      if (i % 3 == 0) {
        redSqSum += value * value;
        redCount++;
      } else if (i % 3 == 1) {
        greenSqSum += value * value;
        greenCount++;
      } else {
        blueSqSum += value * value;
        blueCount++;
      }
    }

    // Calculate the RMS value for each color channel.
    final redRMS = redCount > 0 ? sqrt(redSqSum / redCount) : 0;
    final greenRMS = greenCount > 0 ? sqrt(greenSqSum / greenCount) : 0;
    final blueRMS = blueCount > 0 ? sqrt(blueSqSum / blueCount) : 0;

    // Scale the RMS values into the 0–255 range.
    final redInt = (redRMS * 255).toInt();
    final greenInt = (greenRMS * 255).toInt();
    final blueInt = (blueRMS * 255).toInt();

    // Compute the alpha value from the sense's strength (assumed between 0 and 1).
    final alphaInt = (strength * 255).toInt();

    return Color.fromARGB(alphaInt, redInt, greenInt, blueInt);
  }

  /// Returns the color of the sense based on its type.
  Color get typeColor {
    switch (_sense.type) {
      case Sense_Type.TYPE_UNSPECIFIED:
        return Colors.pinkAccent;
      case Sense_Type.TYPE_TEXT:
        return Colors.indigo;
      case Sense_Type.TYPE_AUDIO:
        return Colors.purple;
      case Sense_Type.TYPE_IMAGE:
        return Colors.deepOrange;
      case Sense_Type.TYPE_POSITIONS:
        return Colors.teal;
      case Sense_Type.TYPE_HEALTH:
        return Colors.blue;
    }
    // Default fallback color in case new types are added in the future
    return Colors.grey;
  }

  @override
  String toString() =>
      'Sense(path: $path, type: ${_sense.type}, peher: $peher, strength: ${strength.toStringAsFixed(2)})';

  IconData get typeIcon {
    switch (_sense.type) {
      case Sense_Type.TYPE_IMAGE:
        return Icons.image; // Image icon
      case Sense_Type.TYPE_HEALTH:
        return Icons.health_and_safety; // Health icon
      case Sense_Type.TYPE_TEXT:
        return Icons.text_snippet; // Text icon
      case Sense_Type.TYPE_UNSPECIFIED:
        return Icons.question_mark; // Unspecified icon
      default:
        return Icons.question_mark;
    }
  }

  WidgetSpan stamp() {
    final typeColor = this.typeColor;
    return WidgetSpan(
      child: Tooltip(
        decoration: BoxDecoration(
          color: typeColor,
          borderRadius: BorderRadius.circular(4),
        ),
        richMessage: WidgetSpan(
            child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(typeIcon, size: 16),
            const SizedBox(width: 4), // spacing between the icon and text
            Text(hexagram, style: const TextStyle(fontSize: 16)),
          ],
        )),
        child: RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: '{',
                style: TextStyle(color: typeColor),
              ),
              TextSpan(
                text: hexagram,
                style: TextStyle(color: color, fontWeight: FontWeight.bold),
              ),
              TextSpan(
                text: '}',
                style: TextStyle(color: typeColor),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
