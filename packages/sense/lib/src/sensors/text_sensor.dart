import 'package:common/stable.dart';
import 'package:flutter/material.dart';
import 'package:pretty_logger/pretty_logger.dart';
import 'package:sense/sensor.dart';
import 'package:weave_proto/google/protobuf/timestamp.pb.dart';
import 'package:weave_proto/tether/v1/schema.pb.dart';

/// A sensor that handles text input
class TextSensor implements Sensor {
  /// The singleton instance of the text sensor
  static final TextSensor instance = TextSensor._();

  /// The text editing controller for the text input
  final TextEditingController controller = TextEditingController();

  /// Private constructor for the singleton
  TextSensor._();

  @override
  Future<List<Sense>> readings({required DateTime start, DateTime? end}) {
    throw UnimplementedError('TextSensor.readings() is not implemented');
  }

  /// Captures the current text in the controller
  @override
  Future<List<Sense>> capture() async {
    final text = controller.text.trim();

    if (text.isEmpty) {
      log.warning('Attempted to capture empty text');
      return [];
    }

    try {
      return [_processText(text)];
    } catch (e) {
      log.severe('Error capturing text: $e');
      return [];
    }
  }

  /// Selects text (not implemented for TextSensor)
  ///
  /// [context] is ignored for TextSensor as it doesn't use UI for selection
  @override
  Future<List<Sense>> select(dynamic context) {
    throw UnimplementedError('TextSensor.select() is not implemented');
  }

  /// Clears the text controller
  void clear() {
    controller.clear();
  }

  /// Creates a text sense from the given text
  Sense _processText(String text) {
    final hash = Stable.textHash(text);
    return Sense()
      ..path = 't/$hash'
      ..type = Sense_Type.TYPE_TEXT
      ..data = Sense_Data(text: text)
      ..updatedAt = Timestamp.fromDateTime(DateTime.now());
  }
}
