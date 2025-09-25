import 'dart:collection';

import 'package:common/mercator_tile.dart';
import 'package:weave_proto/tether/v1/positions.pb.dart';

/// Extension methods for Positions objects
extension PositionsExt on Positions {
  /// Get unique Mercator tile IDs for all positions
  Set<int> getUniqueTileIds() {
    final tileIds = HashSet<int>();

    if (positions.isEmpty) {
      return tileIds;
    }

    for (final position in positions) {
      // Use the default level (17) for S2 cells
      final tileId = MercatorTile.fromLatLng(position.latlng);
      tileIds.add(tileId);
    }

    return tileIds;
  }

  /// Check if this Positions object has valid locations
  bool get hasValidLocations => positions.isNotEmpty;
}
