/// Class for storing and retrieving function execution time telemetry data
class TelemetryData {
  final String tag;
  final Duration elapsed;
  final DateTime startTimestamp;

  TelemetryData({
    required this.tag,
    required this.elapsed,
    required this.startTimestamp,
  });

  @override
  String toString() {
    return 'TelemetryData(tag: $tag, elapsed: ${elapsed.inMilliseconds}ms, start: $startTimestamp)';
  }

  /// Storage for telemetry measurements, keyed by tag
  static final Map<String, List<TelemetryData>> _measurements = {};

  /// Store a new telemetry measurement
  static void setMeasurement(String tag, Duration elapsed, DateTime startTime) {
    _measurements.putIfAbsent(tag, () => []).add(
          TelemetryData(
            tag: tag,
            elapsed: elapsed,
            startTimestamp: startTime,
          ),
        );
  }

  /// Get all telemetry measurements for a specific tag
  static List<TelemetryData> getMeasurements(String tag) {
    return List.unmodifiable(_measurements[tag] ?? []);
  }

  /// Get all unique tags
  static List<String> getAllTags() {
    return _measurements.keys.toList();
  }

  /// Get average duration for a tag
  static Duration getAverageDuration(String tag) {
    final measurements = getMeasurements(tag);
    if (measurements.isEmpty) return Duration.zero;

    final total = measurements.fold<int>(
      0,
      (sum, data) => sum + data.elapsed.inMicroseconds,
    );
    return Duration(microseconds: total ~/ measurements.length);
  }

  /// Clear telemetry measurements for a specific tag or all if tag is null
  static void clear([String? tag]) {
    if (tag != null) {
      _measurements.remove(tag);
    } else {
      _measurements.clear();
    }
  }
}
