import 'dart:convert';

import 'package:common/math_utils.dart';
import 'package:common/stable.dart';
import 'package:latlong2/latlong.dart';
import 'package:leveled_logger/leveled_logger.dart';
import 'package:weave_proto/tether/v1/positions.pb.dart';

/// PositionGroup represents a cluster of positions with similar characteristics
class PositionsExt {
  final Logger log = Logger('PositionsExt');

  /// Creates an empty position group
  PositionsExt.empty() : _positions = Positions();

  /// Creates a position group from a JSON string
  factory PositionsExt.fromJson(String jsonString) {
    final Map<String, dynamic> map = jsonDecode(jsonString);
    final group = PositionsExt.empty();

    // Add points if available
    if (map.containsKey('points')) {
      final List<dynamic> pointsList = map['points'];
      for (final pointMap in pointsList) {
        group.add(Position()..mergeFromProto3Json(pointMap));
      }
    }
    return group;
  }

  /// The underlying protobuf Positions
  final Positions _positions;

  /// The underlying protobuf Positions
  List<Position> get positions => _positions.positions;

  /// Adds a position to this group
  void add(Position point) => _positions.positions.add(point);

  /// Number of points in this group
  int get length => _positions.positions.length;

  /// Start time of this group (first position timestamp)
  DateTime? get startTime => _positions.positions.isEmpty
      ? null
      : _positions.positions.first.timestamp.toDateTime();

  /// End time of this group (last position timestamp)
  DateTime? get endTime => _positions.positions.isEmpty
      ? null
      : _positions.positions.last.timestamp.toDateTime();

  /// Duration of this group in seconds
  double get durationSeconds {
    if (_positions.positions.length < 2 ||
        startTime == null ||
        endTime == null) {
      return 0;
    }
    return endTime!.difference(startTime!).inMilliseconds / 1000;
  }

  /// Calculate score between two positions to determine if they belong to the same group
  double calculateGroupingScore(Position next) {
    assert(_positions.positions.isNotEmpty,
        'Cannot calculate score for empty group');
    final ref = _positions.positions[_positions.positions.length ~/ 2];
    final refLatLng = ref.latlng;
    final nextLatLng = next.latlng;

    // Calculate metrics
    final distance = const Distance().as(
      LengthUnit.Meter,
      LatLng(refLatLng.latitude, refLatLng.longitude),
      LatLng(nextLatLng.latitude, nextLatLng.longitude),
    );
    final speedChange = (next.speed - ref.speed).abs(); // m/s
    final altitudeChange = (next.altitude - ref.altitude).abs(); // meters
    final groupDuration =
        next.timestamp.toDateTime().difference(startTime!).inMinutes.toDouble();

    // Normalize with squashHalf
    final normDistance =
        MathUtils.squashHalf(distance, p: 2.0, h: 100); // p=2.0, h=100m
    final normSpeedChange =
        MathUtils.squashHalf(speedChange, p: 2.5, h: 5); // p=2.5, h=5m/s
    final normAltitudeChange =
        MathUtils.squashHalf(altitudeChange, p: 1.5, h: 50); // p=1.5, h=50m
    final normGroupDuration =
        MathUtils.squashHalf(groupDuration, p: 2.0, h: 15); // p=2.0, h=15min

    final score = (normDistance * 0.25) + // 25% weight
        (normSpeedChange * 0.15) + // 15% weight
        (normAltitudeChange * 0.15) + // 15% weight
        (normGroupDuration * 0.45); // 45% weight

    log.trace('Adding to group: ', {
      'D': normDistance.toStringAsFixed(2),
      'S': normSpeedChange.toStringAsFixed(2),
      'A': normAltitudeChange.toStringAsFixed(2),
      'G': normGroupDuration.toStringAsFixed(2),
      'Score': score.toStringAsFixed(2)
    });
    return score;
  }

  /// Converts this group to a string representation
  @override
  String toString() {
    final positions = _positions.positions;
    return 'PG(${positions.length}: ${startTime?.toIso8601String()} (${durationSeconds.toStringAsFixed(1)}s))';
  }

  /// Converts this group to a JSON string
  String toJson() => jsonEncode({
        'startTime': startTime?.millisecondsSinceEpoch,
        'durationSeconds': durationSeconds,
        'pointCount': _positions.positions.length,
        'points': _positions.positions.map((p) => Stable.json(p)).toList(),
      });
}
