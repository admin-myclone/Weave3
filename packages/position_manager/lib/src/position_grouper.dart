import 'dart:async';

import 'package:leveled_logger/leveled_logger.dart';
import 'package:position_manager/src/position_group.dart';
import 'package:weave_proto/tether/v1/positions.pb.dart';

/// PositionGrouper processes positions and groups them based on movement patterns
class PositionGrouper {
  static final log = Logger('PositionGrouper');

  /// Current group of positions
  PositionsExt _group;

  /// Score threshold to start a new group
  static const double _scoreThresh = 0.4;

  /// Stream controller for completed groups
  final StreamController<PositionsExt> _groupStreamController =
      StreamController<PositionsExt>.broadcast();

  /// Stream of completed position groups
  Stream<PositionsExt> get groupStream => _groupStreamController.stream;

  /// Creates a new position grouper with empty group
  PositionGrouper() : _group = PositionsExt.empty();

  /// Add multiple positions to the grouper
  void addAll(PositionsExt group) {
    for (final position in group.positions) {
      add(position);
    }
  }

  /// Process a new position and determine if it belongs to the current group
  ///
  /// This method automatically handles group creation and completion based on
  /// the sophisticated scoring algorithm. When a group is completed, it is
  /// emitted through the [groupStream].
  void add(Position position) {
    // If the current group is empty, just add the position
    if (_group.positions.isEmpty) {
      _group.add(position);
      log.debug('Started new group with first position');
      return;
    }

    // Calculate grouping score
    final score = _group.calculateGroupingScore(position);

    // Break group if score exceeds threshold
    if (score > _scoreThresh) {
      // Add to stream for subscribers
      _groupStreamController.add(_group);
      log.debug('Emitted group with ${_group.length} positions');

      // Create new group
      _group = PositionsExt.empty();
    }

    // Add current position to group
    _group.add(position);
    log.debug('$position to $_group (${score.toStringAsFixed(2)})');
  }

  /// Get the current group (may be incomplete)
  PositionsExt get currentGroup => _group;

  /// Dispose the grouper and its streams
  void dispose() {
    // Close the stream controller
    _groupStreamController.close();
    log.trace('Disposed');
  }
}
