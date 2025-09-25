import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:io';

import 'package:common/file_utils.dart';
import 'package:common/stable.dart';
import 'package:health/health.dart';
import 'package:leveled_logger/leveled_logger.dart';
import 'package:path/path.dart' as $path;
import 'package:sense/sensor.dart';
import 'package:weave_proto/google/protobuf/struct.pb.dart';
import 'package:weave_proto/google/protobuf/timestamp.pb.dart';
import 'package:weave_proto/tether/v1/health.pb.dart';
import 'package:weave_proto/tether/v1/schema.pb.dart';

/// HealthSensor is responsible for accessing health data from HealthKit/Google Fit.
///
/// This sensor provides access to health data such as steps, heart rate, etc.
class HealthSensor implements Sensor {
  static final log = Logger('HealthSensor');

  // Types of data to request
  static final List<HealthDataType> _dataTypes =
      Platform.isIOS ? dataTypeKeysIOS : dataTypeKeysAndroid;
  static final List<HealthDataType> _dataTypesPeriodic = UnmodifiableListView(
    _dataTypes
        .where(
          (type) => !{
            HealthDataType.BIRTH_DATE,
            HealthDataType.BLOOD_TYPE,
            HealthDataType.GENDER
          }.contains(type),
        )
        .toList(),
  );

  // Singleton pattern
  static final _health = Health();
  static final HealthSensor _instance = HealthSensor._();
  static HealthSensor get instance => _instance;

  // Scan window management
  static String? _configPath;
  static DateTime? _lastHourlyScan;
  static DateTime? _lastDailyScan;
  static DateTime? _lastWeeklyScan;
  static bool _initialized = false;

  HealthSensor._();

  /// Initialize the health sensor with storage path for scan tracking
  /// This enables the tiered scanning approach to balance battery and data collection
  static Future<void> init({required String path}) async {
    if (_initialized) return;

    try {
      // Set up config path
      _configPath = $path.join(path, 'health_sensor.json');

      // Create directory if it doesn't exist
      final dir = Directory($path.dirname(_configPath!));
      if (!await dir.exists()) {
        await dir.create(recursive: true);
      }

      // Load previous scan timings
      await _loadScanTimings();

      _initialized = true;
      log.info('Health sensor initialized with config path: $_configPath');
    } catch (e) {
      log.error('Error initializing health sensor: $e');
    }
  }

  /// Load scan timings from storage
  static Future<void> _loadScanTimings() async {
    try {
      final file = File(_configPath!);
      if (await file.exists()) {
        final jsonStr = await file.readAsString();
        final Map<String, dynamic> data = jsonDecode(jsonStr);

        _lastHourlyScan = data['hourly'] != null
            ? DateTime.parse(data['hourly'] as String)
            : null;
        _lastDailyScan = data['daily'] != null
            ? DateTime.parse(data['daily'] as String)
            : null;
        _lastWeeklyScan = data['weekly'] != null
            ? DateTime.parse(data['weekly'] as String)
            : null;

        log.info('Loaded scan timings - Hourly: $_lastHourlyScan, '
            'Daily: $_lastDailyScan, Weekly: $_lastWeeklyScan');
      }
    } catch (e) {
      log.error('Error loading scan timings: $e');
    }
  }

  /// Save scan timings to storage using atomic file write
  static Future<void> _saveScanTimings() async {
    try {
      // Convert DateTime values to ISO strings for JSON compatibility
      final data = <String, String>{};

      if (_lastHourlyScan != null) {
        data['hourly'] = _lastHourlyScan!.toIso8601String();
      }
      if (_lastDailyScan != null) {
        data['daily'] = _lastDailyScan!.toIso8601String();
      }
      if (_lastWeeklyScan != null) {
        data['weekly'] = _lastWeeklyScan!.toIso8601String();
      }

      // Use atomic write for safer file operations (prevents data corruption if app crashes during write)
      final jsonData = jsonEncode(data);
      await FileUtils.writeFileAtomic(_configPath!, jsonData.codeUnits);
      log.info('Scan timings saved atomically');
    } catch (e) {
      log.error('Error saving scan timings: $e');
    }
  }

  /// Get the appropriate scan window based on timing
  /// Returns a tuple of (start date, scan type)
  static Future<(DateTime, String)> _getScanWindow(DateTime baseTime) async {
    if (!_initialized) {
      log.warn('Health sensor not initialized, using default scan window');
      return (baseTime.subtract(const Duration(hours: 2)), 'DEFAULT');
    }

    final now = DateTime.now();
    var scanType = 'HOURLY';
    var scanStart = baseTime.subtract(const Duration(hours: 2));

    // Check if we need to do a daily scan (once per day)
    final needsDailyScan =
        _lastDailyScan == null || now.difference(_lastDailyScan!).inHours > 24;

    // Check if we need to do a weekly scan (once per week)
    final needsWeeklyScan = _lastWeeklyScan == null ||
        now.difference(_lastWeeklyScan!).inHours > 24 * 7;

    // Apply the most comprehensive scan needed
    if (needsWeeklyScan) {
      scanType = 'WEEKLY';
      scanStart = baseTime.subtract(const Duration(days: 7));
      _lastWeeklyScan = now;
      _lastDailyScan = now;
      _lastHourlyScan = now;
    } else if (needsDailyScan) {
      scanType = 'DAILY';
      scanStart = baseTime.subtract(const Duration(days: 3));
      _lastDailyScan = now;
      _lastHourlyScan = now;
    } else {
      _lastHourlyScan = now;
    }

    // Save updated scan timings
    await _saveScanTimings();

    log.info('Using $scanType scan window');
    return (scanStart, scanType);
  }

  /// Request permission to access health data
  static Future<bool> requestPermission() async {
    try {
      log.info(
          'Requesting HealthKit permissions for ${_dataTypes.length} data types');

      // In version 3.0.6, we need to directly request authorization
      // Forcefully request the permission dialog by setting toAccess
      final result = await _health.requestAuthorization(_dataTypes);
      log.info('Health authorization request result: $result');
      return result;
    } catch (e, stackTrace) {
      log.error('Error requesting health permissions: $e');
      log.error('Stack trace: $stackTrace');
      return false;
    }
  }

  /// Fetch health data for a specific time range
  Future<List<HealthDataPoint>> _fetchData(DateTime start, DateTime end) async {
    try {
      // Fetch data points
      final data = await _health.getHealthDataFromTypes(
        types: _dataTypesPeriodic,
        startTime: start,
        endTime: end,
      );
      return data;
    } catch (e) {
      log.error('Error fetching health data: $e');
      return [];
    }
  }

  /// Convert health data points to a HealthData proto message (Option B).
  ///
  /// We pre-sanitize each `HealthDataPoint.toJson()` map so it contains only
  /// primitives, encode it with `jsonEncode`, then rely on
  /// `Struct.fromJson()` to parse the resulting JSON string.
  HealthData _convertToProto(List<HealthDataPoint> dataPoints) {
    final healthData = HealthData();
    for (final p in (dataPoints
      ..sort((a, b) => a.dateFrom.compareTo(b.dateFrom)))) {
      final struct = Struct()
        ..mergeFromProto3Json(jsonDecode(jsonEncode(p.toJson())));
      healthData.points.add(struct);
    }
    return healthData;
  }

  /// Create a Sense object from health data
  Future<Sense> _healthDataToSense(
    int bucket,
    List<HealthDataPoint> points,
  ) async {
    // Create metadata with summary information
    final kv = Struct();
    DateTime endTime;

    // Convert to proto format
    HealthData healthData;
    try {
      healthData = _convertToProto(points);
      final startTime = points.first.dateFrom;
      endTime = points.first.dateTo;
      kv.fields['start-time'] = Value(stringValue: startTime.toIso8601String());
      kv.fields['end-time'] = Value(stringValue: endTime.toIso8601String());

      // Build summarized groups using primitive encodable structures
      final summary = <String, Map<String, List<dynamic>>>{};
      for (final p in points) {
        final key = '${p.typeString}/${p.unitString}';
        final i = p.dateFrom.difference(startTime).inMinutes;
        dynamic value;
        switch (p.value.runtimeType) {
          case const (NumericHealthValue):
            value = (p.value as NumericHealthValue).numericValue;
            break;
          default:
            value = jsonDecode(jsonEncode(p.value.toJson()))..remove('_type');
            break;
        }
        summary
            .putIfAbsent(p.sourceId, () => <String, List<dynamic>>{})
            .putIfAbsent(key, () => <dynamic>[])
            .add({"i": i, "value": value});
      }
      kv.fields['summary'] = Value()..mergeFromProto3Json(summary);
    } catch (e) {
      log.error('Failed to create health sense: $e');
      rethrow;
    }

    final hash = Stable.textHash(bucket.toString());
    return Sense()
      ..path = 'h/$hash'
      ..type = Sense_Type.TYPE_HEALTH
      ..data = Sense_Data()
      ..data.health = healthData
      ..metadata = kv
      ..updatedAt = Timestamp.fromDateTime(endTime);
  }

  @override
  Future<List<Sense>> readings({
    required DateTime start,
    required DateTime end,
  }) async {
    // Determine appropriate scan window based on previous scan timings
    final (scanStart, scanType) = await HealthSensor._getScanWindow(start);

    log.info('Health $scanType scan', {'start': scanStart, 'end': end});
    final dataPoints = await _fetchData(scanStart, end);

    if (dataPoints.isEmpty) {
      log.info('No health data found in $scanType scan');
      return [];
    }

    log.info('${dataPoints.length} health data points into 15-min buckets');
    final buckets = <int, List<HealthDataPoint>>{};
    for (final p in dataPoints) {
      final bucket = p.dateFrom.millisecondsSinceEpoch ~/ (15 * 60 * 1000);
      buckets.putIfAbsent(bucket, () => []).add(p);
    }

    log.info('Processing ${buckets.length} buckets');

    final senses = <Sense>[];
    for (final entry in buckets.entries) {
      final bucket = entry.key;
      final points = entry.value;
      senses.add(await _healthDataToSense(bucket, points));
    }

    log.info('Returning ${senses.length} health senses');
    return senses;
  }

  @override
  Future<List<Sense>> capture() async {
    // Capture last 24 hours of health data
    final end = DateTime.now();
    final start = end.subtract(const Duration(hours: 24));

    log.info(
        'Capturing health data from ${start.toIso8601String()} to ${end.toIso8601String()}');
    return readings(start: start, end: end);
  }

  @override
  Future<List<Sense>> select(dynamic context) async {
    // Simply delegate to capture for now, as we don't need UI for selection
    return capture();
  }
}
