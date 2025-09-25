import 'package:common/mercator_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weave3/admin/portal/screens/geo_features_page/features_list.dart';
import 'package:weave3/admin/portal/screens/geo_features_page/geo_map_view.dart';
import 'package:weave3/admin/portal/screens/geo_features_page/providers.dart';

/// A page to debug GeoFeatures by clicking on a map to select a Mercator tile
/// and view/interact with its features.
class GeoFeaturesDebugPage extends ConsumerWidget {
  const GeoFeaturesDebugPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // With our fully reactive approach, everything is handled through providers
    // No lifecycle methods or state management needed
    final selectedTiles = ref.watch(selectedTilesProvider);
    final activeTile = ref.watch(activeTileTabProvider);

    // Find active tile index
    final activeIndex =
        activeTile != null ? selectedTiles.indexOf(activeTile) : 0;

    return Scaffold(
      // Removed AppBar to maximize screen space
      body: Column(
        children: [
          // Map takes top portion
          Expanded(
            flex: 3,
            child: GeoMapView(
              mapController: ref.read(mapControllerProvider),
            ),
          ),

          // Tab bar for selected tiles
          if (selectedTiles.isNotEmpty)
            DefaultTabController(
              length: selectedTiles.length,
              initialIndex: activeIndex >= 0 ? activeIndex : 0,
              child: Container(
                color: Colors.grey[200],
                child: TabBar(
                  indicatorColor: Colors.indigo,
                  labelColor: Colors.indigo,
                  unselectedLabelColor: Colors.black87,
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  onTap: (index) {
                    // Set active tile
                    if (index >= 0 && index < selectedTiles.length) {
                      ref.read(activeTileTabProvider.notifier).state =
                          selectedTiles[index];
                    }
                  },
                  tabs: selectedTiles.map((tileId) {
                    final tile = Tile(tileId);
                    return Tab(
                      height: 40,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Tile ${tile.toString()}'),
                          const SizedBox(width: 8),
                          InkWell(
                            borderRadius: BorderRadius.circular(12),
                            child: const Padding(
                              padding: EdgeInsets.all(4.0),
                              child: Icon(Icons.close, size: 16),
                            ),
                            onTap: () {
                              // First, check if this is the active tile
                              final isActiveTile = activeTile == tileId;

                              // If this was the active tile, we need to explicitly deselect it
                              if (isActiveTile) {
                                ref.read(activeTileTabProvider.notifier).state =
                                    null;
                                ref
                                    .read(selectedFeatureProvider.notifier)
                                    .state = const {};
                                ref.invalidate(tileFeaturesProvider);
                              }

                              // Remove the tile from selection
                              final tiles = List<TileId>.from(selectedTiles);
                              tiles.remove(tileId);
                              ref.read(selectedTilesProvider.notifier).state =
                                  tiles;

                              // If active tile was closed, select another one
                              if (isActiveTile) {
                                final nextTile =
                                    tiles.isEmpty ? null : tiles.first;
                                ref.read(activeTileTabProvider.notifier).state =
                                    nextTile;

                                // With our reactive approach, the map updates automatically
                                // No need to manually call any update methods
                              }
                            },
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),

          // Features list for active tile
          if (activeTile != null)
            Expanded(
              flex: 2,
              child: FeaturesList(tileId: activeTile),
            ),
        ],
      ),
    );
  }
}
