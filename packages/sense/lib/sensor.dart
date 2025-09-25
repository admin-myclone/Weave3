import 'package:weave_proto/tether/v1/schema.pb.dart';

/// Sensor is an interface for accessing sensor readings.
/// Each reading (a [Sense]) already contains its type.
abstract class Sensor {
  /// Retrieves sensor readings from the specified start time.
  /// If end time is not specified, readings up to the current time are returned.
  /// The returned readings include type information.
  Future<List<Sense>> readings({
    required DateTime start,
    required DateTime end,
  }) {
    throw UnimplementedError(
        'Sensor.readings() is not implemented for this sensor');
  }

  /// Captures data from the sensor.
  /// Returns a list of [Sense] objects containing the captured data.
  /// This method is optional and may throw [UnimplementedError] if not supported.
  Future<List<Sense>> capture() {
    throw UnimplementedError(
        'Sensor.capture() is not implemented for this sensor');
  }

  /// Selects data from existing sensor records.
  /// Returns a list of [Sense] objects containing the selected data.
  /// This method is optional and may throw [UnimplementedError] if not supported.
  ///
  /// The [context] parameter is required for sensors that need to display UI,
  /// such as image pickers.
  Future<List<Sense>> select(dynamic context) {
    throw UnimplementedError(
        'Sensor.select() is not implemented for this sensor');
  }
}
