import 'dart:async';

import 'package:common/stable.dart';
import 'package:leveled_logger/leveled_logger.dart';
import 'package:position_manager/position_manager.dart';
import 'package:sense/sensor.dart';
import 'package:sense/sensors.dart';
import 'package:weave_proto/google/protobuf/struct.pb.dart';
import 'package:weave_proto/google/protobuf/timestamp.pb.dart';
import 'package:weave_proto/tether/v1/geo.pb.dart';
import 'package:weave_proto/tether/v1/positions.pb.dart';
import 'package:weave_proto/tether/v1/schema.pb.dart';

/// PositionSensor is responsible for tracking and storing location data.
///
/// This class now delegates to the PositionManager for most location tracking functionality
/// but maintains its own storage for position data.
class PositionSensor implements Sensor {
  /// Singleton instance of the PositionSensor
  static PositionSensor? _instance;

  /// Logger instance
  static final log = Logger('PositionSensor');

  /// Get the singleton instance of the PositionSensor
  static PositionSensor get instance {
    assert(_instance != null, 'PositionSensor not initialized');
    return _instance!;
  }

  /// Initialize the singleton instance of the PositionSensor
  /// Note: PositionManager should be initialized before calling this
  static void init() {
    assert(_instance == null, 'PositionSensor: Already initialized');
    _instance = PositionSensor._();
    log.info('Init success');
  }

  /// Disposes the singleton instance.
  static void disposeInstance() {
    if (_instance != null) {
      _instance = null;
      log.info('Singleton instance disposed');
    }
  }

  /// Private constructor
  PositionSensor._();

  /// Convert a position group to a Sense object with map image
  Future<Sense> positionsToSense(
    Positions positions, {
    bool showS2Cells = false,
  }) async {
    assert(positions.positions.isNotEmpty, 'Empty position group');

    // Add each position point to the positions data
    final asyncAddresses = <Future<Address>>[];
    for (final point in positions.positions) {
      asyncAddresses.add(Reverse.instance.getAddress(point.latlng));
    }

    // Wait for all addresses to be resolved
    final addresses = await Future.wait(asyncAddresses);
    for (var i = 0; i < addresses.length; i++) {
      final position = positions.positions[i];
      if (addresses[i].hasElevation()) {
        position.elevation = addresses[i].elevation;
      }
    }

    // Create a Sense object with the positions data
    final startTime = positions.positions.first.timestamp.toDateTime();
    final endTime = positions.positions.last.timestamp.toDateTime();
    final hash = Stable.textHash(startTime.millisecondsSinceEpoch.toString());
    final senseData = Sense_Data()..positions = positions;

    // Generate map image for the positions
    final kv = Struct();
    try {
      // Log position data details for debugging
      log.info('map for ${positions.positions.length} positions');

      // Render map image
      log.debug('Calling MapRenderer.renderPolylineMap');
      final (imageBytes, zoom) = await MapRenderer.renderPolylineMap(
        positions,
        showS2Cells: showS2Cells,
      );

      // Verify image data is valid
      if (imageBytes.isNotEmpty) {
        senseData.image = imageBytes;
        kv.fields['mime-type'] = Value(stringValue: 'image/png');
        log.debug(
            'Generated map image: ${senseData.image.length} bytes, zoom level: $zoom');
      } else {
        log.error('Map renderer returned empty image data');
        // Set a placeholder image or leave empty
      }

      // Add zoom level to metadata
      kv.fields['zoom'] = Value(numberValue: zoom.toDouble());
      kv.fields['start-time'] = Value(stringValue: startTime.toIso8601String());
      kv.fields['end-time'] = Value(stringValue: endTime.toIso8601String());
    } catch (e, stack) {
      log.error('Failed to generate map image: $e\n$stack');
      // Continue without image if rendering fails
    }

    return Sense()
      ..path = 'p/$hash'
      ..type = Sense_Type.TYPE_POSITIONS
      ..data = senseData
      ..metadata = kv
      ..updatedAt = Timestamp.fromDateTime(endTime);
  }

  @override
  Future<List<Sense>> readings({
    required DateTime start,
    required DateTime end,
  }) async {
    // Get position groups from the PositionManager for the specified time range
    final groups = PositionManager.instance.getGroupsInTimeRange(start, end);
    if (groups.isEmpty) {
      log.debug('No position groups found in time range');
      return [];
    }

    log.info('Found ${groups.length} position groups in time range');

    // Convert each group to a Sense object with map image
    final senses = <Sense>[];
    for (final positions in groups) {
      final sense = await positionsToSense(positions);
      senses.add(sense);
    }
    return senses;
  }

  @override
  Future<List<Sense>> capture() async {
    // Get the current position group from the PositionManager
    final group = PositionManager.instance.positions;
    if (group.positions.isEmpty) {
      log.info('No positions to capture');
      return [];
    }

    log.info('Capturing ${group.positions.length} points');
    return [await positionsToSense(group)];
  }

  @override
  Future<List<Sense>> select(dynamic context) async {
    throw UnimplementedError('select not implemented');
  }
}
