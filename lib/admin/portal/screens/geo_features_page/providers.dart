import 'package:common/mercator_tile.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:position_manager/position_manager.dart';
import 'package:pretty_logger/pretty_logger.dart';
import 'package:sense/sensors.dart';
import 'package:weave3/services/config_service.dart';
import 'package:weave_proto/tether/v1/geo.pb.dart';
import 'package:weave_proto/tether/v1/positions.pb.dart';

/// Provider for the selected Mercator tiles
final selectedTilesProvider = StateProvider<List<TileId>>((ref) => []);

/// Provider for the active tile tab
final activeTileTabProvider = StateProvider<TileId?>((ref) => null);

/// Provider for the map token (from config)
final mapTokenProvider = FutureProvider<String>((ref) async {
  return await ConfigService.instance.getApiKey(ConfigService.kMapboxToken);
});

/// Provider for the map controller - a single instance that can be accessed from anywhere
final mapControllerProvider = Provider<MapController>((ref) => MapController());

/// Provider for features retrieved for a specific tile
final tileFeaturesProvider = FutureProvider.family<GeoFeatures, TileId>(
  (ref, tileId) async {
    if (tileId == 0) return GeoFeatures();

    try {
      // Get center coordinates of the tile
      final tileCenter = MercatorTile.toLatLng(tileId);

      // Fetch geo features
      final features = await Reverse.instance.getGeoFeatures(tileCenter);
      log.info('Fetched ${features.features.length} features for tile $tileId');
      return features;
    } catch (e) {
      log.warning('Error fetching features for tile $tileId: $e');
      return GeoFeatures();
    }
  },
);

/// Provider for the currently selected feature
final selectedFeatureProvider = StateProvider<Set<GeoFeature>>(
  (ref) => {},
);

/// Provider for the currently highlighted positions
/// Automatically initializes with current positions from PositionManager when first accessed
final positionsProvider = StateProvider<Positions>(
  (ref) => PositionManager.instance.positions,
);
