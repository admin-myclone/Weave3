import 'dart:convert';

import 'package:common/mercator_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';
import 'package:pretty_logger/pretty_logger.dart';
import 'package:weave3/admin/portal/screens/geo_features_page/providers.dart';
import 'package:weave_proto/tether/v1/geo.pb.dart' as proto;
import 'package:weave_proto/tether/v1/positions.pb.dart' as proto;

// Combined provider for feature map elements (markers and polylines)
final _featureMapElementsProvider =
    Provider<({List<Marker> markers, List<Polyline> polylines})>((ref) {
  final selectedFeatures = ref.watch(selectedFeatureProvider);
  final markers = <Marker>[];
  final polylines = <Polyline>[];

  // Process each selected feature once to get both markers and polylines
  for (final feature in selectedFeatures) {
    final featureMarkers = <Marker>[];
    final featurePolylines = <Polyline>[];
    if (feature.hasLatlng()) {
      featureMarkers.add(
        Marker(
          point: LatLng(
            feature.latlng.latitude,
            feature.latlng.longitude,
          ),
          width: 20,
          height: 20,
          builder: (context) => const Icon(
            Icons.star,
            color: Colors.green,
            size: 20,
          ),
        ),
      );
    }
    if (feature.hasBounds()) {
      final ne = feature.bounds.northeast;
      final sw = feature.bounds.southwest;
      featurePolylines.add(
        Polyline(
          points: [
            LatLng(ne.latitude, ne.longitude),
            LatLng(ne.latitude, sw.longitude),
            LatLng(sw.latitude, sw.longitude),
            LatLng(sw.latitude, ne.longitude),
            LatLng(ne.latitude, ne.longitude),
          ],
          strokeWidth: 2.0,
          color: Colors.green.withValues(alpha: 0.7),
        ),
      );
    }
    markers.addAll(featureMarkers);
    polylines.addAll(featurePolylines);
  }

  return (markers: markers, polylines: polylines);
});

/// Provider that derives highlighted tile polygons and position markers from positions
final _highlightedTilesProvider =
    Provider<({List<Polygon> polygons, List<Marker> markers})>((ref) {
  final highlightedPositions = ref.watch(positionsProvider);
  final polygons = <Polygon>[];
  final markers = <Marker>[];

  if (highlightedPositions.positions.isEmpty) {
    return (polygons: polygons, markers: markers);
  }

  // Create markers for each position (small blue dots)
  log.info(
      'Creating markers for ${highlightedPositions.positions.length} positions');
  for (final pos in highlightedPositions.positions) {
    final position = LatLng(pos.latlng.latitude, pos.latlng.longitude);
    markers.add(
      Marker(
        point: position,
        width: 16,
        height: 16,
        builder: (context) => Stack(
          alignment: Alignment.center,
          children: [
            // Outer circle with shadow
            Container(
              width: 14,
              height: 14,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.8),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 2,
                    spreadRadius: 1,
                  ),
                ],
              ),
            ),
            // Inner circle (main marker)
            Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: Colors.blue,
                shape: BoxShape.circle,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Compute tile IDs for all positions
  final tilesToHighlight = <int>{};
  for (final pos in highlightedPositions.positions) {
    final position = LatLng(pos.latlng.latitude, pos.latlng.longitude);
    final tileId = MercatorTile.fromLatLng(proto.LatLng(
        latitude: position.latitude, longitude: position.longitude));
    tilesToHighlight.add(tileId);
  }

  // Create polygons for each tile
  for (final tileId in tilesToHighlight) {
    try {
      // getTileCorners returns a List<proto.LatLng> in the order [NW, NE, SE, SW]
      final protoCorners = MercatorTile.getTileCorners(tileId);

      // Convert proto.LatLng to latlong2.LatLng for the map
      final polygonPoints = protoCorners
          .map((corner) => LatLng(corner.latitude, corner.longitude))
          .toList();

      polygons.add(
        Polygon(
          points: polygonPoints,
          color: Colors.blue.withAlpha(80),
          borderColor: Colors.blue,
          borderStrokeWidth: 1.0,
          isFilled: true, // Explicitly set to filled
        ),
      );
    } catch (e) {
      log.warning('Error creating polygon for tile $tileId: $e');
    }
  }

  return (polygons: polygons, markers: markers);
});

// Provider that creates polygons for all selected tiles
// The active tile will be filled, others will just have a border
final _selectedTilesProvider = Provider<List<Polygon>>((ref) {
  final selectedTiles = ref.watch(selectedTilesProvider);
  final activeTile = ref.watch(activeTileTabProvider);
  final polygons = <Polygon>[];

  // Process each selected tile
  for (final tileId in selectedTiles) {
    try {
      // Get tile corners in proper order (NW, NE, SE, SW)
      final corners = MercatorTile.getTileCorners(tileId);
      final mapCorners = corners
          .map((corner) => LatLng(corner.latitude, corner.longitude))
          .toList();

      // Determine if this is the active tile
      final isActiveTile = tileId == activeTile;

      // Create polygon - filled for active tile, outline for others
      polygons.add(
        Polygon(
          points: [
            mapCorners[0], // NW
            mapCorners[1], // NE
            mapCorners[2], // SE
            mapCorners[3], // SW
          ],
          borderColor: Colors.red,
          borderStrokeWidth: isActiveTile ? 2.0 : 1.0,
          isDotted: !isActiveTile,
        ),
      );
    } catch (e) {
      log.severe('Error creating polygon for tile $tileId: $e');
    }
  }
  return polygons;
});

// Provider for initial map center based on highlighted positions or a fallback
final _initialMapCenterProvider = Provider<LatLng>((ref) {
  final highlightedPositions = ref.watch(positionsProvider);

  // If there are highlighted positions, center on the last one
  if (highlightedPositions.positions.isNotEmpty) {
    final pos = highlightedPositions.positions.last;
    return LatLng(pos.latlng.latitude, pos.latlng.longitude);
  }

  // Fallback: San Francisco as default center if no positions are available
  return const LatLng(37.7749, -122.4194);
});

/// A widget that displays a map with a selected tile and its features using flutter_map.
class GeoMapView extends ConsumerWidget {
  final MapController mapController;
  const GeoMapView({super.key, required this.mapController});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Use the map token provider
    final tokenAsync = ref.watch(mapTokenProvider);

    // Watch the providers for map elements
    final featureElements = ref.watch(_featureMapElementsProvider);
    final highlightedTilesData = ref.watch(_highlightedTilesProvider);
    final highlightedTiles = highlightedTilesData.polygons;
    final highlightedMarkers = highlightedTilesData.markers;
    final selectedTiles = ref.watch(_selectedTilesProvider);
    return tokenAsync.when(
      data: (token) {
        // We don't need the token for flutter_map, but we'll keep the structure
        return Stack(
          children: [
            // Main map
            FlutterMap(
              mapController: mapController,
              options: MapOptions(
                center: ref.watch(_initialMapCenterProvider),
                zoom: 18.0,
                onTap: (tapPosition, point) {
                  _onMapTap(ref, tapPosition, point);
                },
              ),
              children: [
                // Base tile layer (OpenStreetMap)
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.weave3.app',
                  maxNativeZoom: 19,
                  maxZoom: 21.0,
                ),

                // Highlighted (but not selected) tiles with filled polygons
                PolygonLayer(polygons: highlightedTiles),

                // Selected tiles with active tile filled and others as outlines
                PolygonLayer(polygons: selectedTiles),

                // Feature boundaries
                PolylineLayer(polylines: featureElements.polylines),

                // Feature markers and position markers
                MarkerLayer(markers: [
                  ...featureElements.markers,
                  ...highlightedMarkers,
                ]),
              ],
            ),

            // Zoom controls
            Positioned(
              top: 16,
              right: 16,
              child: Column(
                children: [
                  // Zoom in button
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.8),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    margin: const EdgeInsets.only(bottom: 4),
                    child: IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: () {
                        // Don't allow zooming beyond level 18
                        final newZoom =
                            (mapController.zoom + 1.0).clamp(1.0, 18.0);
                        mapController.move(mapController.center, newZoom);
                      },
                    ),
                  ),
                  // Zoom out button
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.8),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    margin: const EdgeInsets.only(bottom: 4),
                    child: IconButton(
                      icon: const Icon(Icons.remove),
                      onPressed: () {
                        // Limit zoom range between 1-18
                        final newZoom =
                            (mapController.zoom - 1.0).clamp(1.0, 18.0);
                        mapController.move(mapController.center, newZoom);
                      },
                    ),
                  ),
                  // Clear selection button
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.8),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () => _clearSelection(ref),
                      tooltip: 'Clear selection',
                    ),
                  ),
                ],
              ),
            ),

            // Position paste button in bottom left
            Positioned(
              left: 16,
              bottom: 16,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.8),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: IconButton(
                  icon: const Icon(Icons.paste),
                  onPressed: () => _pastePositionFromClipboard(ref),
                  tooltip: 'Paste position',
                ),
              ),
            ),
          ],
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stackTrace) => Center(
        child: Text('Error loading: $error'),
      ),
    );
  }

  void _onMapTap(WidgetRef ref, TapPosition tapPosition, LatLng point) {
    // Convert latlong2.LatLng to proto.LatLng
    final protoLatLng =
        proto.LatLng(latitude: point.latitude, longitude: point.longitude);
    // Find the tile corresponding to the tapped point
    final tileId = MercatorTile.fromLatLng(protoLatLng);

    // Update selected tiles in the provider
    final currentTiles = ref.read(selectedTilesProvider);
    if (!currentTiles.contains(tileId)) {
      ref.read(selectedTilesProvider.notifier).state = [
        ...currentTiles,
        tileId
      ];
    }
    // Set this tile as active
    ref.read(activeTileTabProvider.notifier).state = tileId;

    // Clear previously selected features when a new tile is tapped directly on map
    ref.read(selectedFeatureProvider.notifier).state = <proto.GeoFeature>{};

    // Pan to the selected tile when it's selected as the active tile
    _panToActiveTile(ref, tileId);
  }

  void _panToActiveTile(WidgetRef ref, int tileId) {
    try {
      // We no longer need to draw boundary lines since that's handled by _activeTileBoundaryLinesProvider
      // We only need to zoom to the active tile if needed
      final activeTile = ref.read(activeTileTabProvider);

      // Zoom to it if this is the active tile
      if (tileId == activeTile) {
        final center = MercatorTile.toLatLng(tileId);
        final centerPoint = LatLng(center.latitude, center.longitude);

        mapController.move(
          LatLng(centerPoint.latitude, centerPoint.longitude),
          mapController.zoom,
        );
      }
    } catch (e) {
      log.severe('Error showing tile boundaries: $e');
    }
  }

  // Clear selection
  void _clearSelection(WidgetRef ref) {
    // Invalidate all relevant providers - this is more consistent with reactive pattern
    ref.invalidate(selectedTilesProvider);
    ref.invalidate(activeTileTabProvider);
    ref.invalidate(selectedFeatureProvider);
    ref.invalidate(positionsProvider);
    ref.invalidate(tileFeaturesProvider);

    // Initialize any providers that need explicit empty state
    ref.read(selectedTilesProvider.notifier).state = [];
    ref.read(activeTileTabProvider.notifier).state = null;
    ref.read(positionsProvider.notifier).state = proto.Positions();
  }

  // Directly pastes position coordinates from clipboard
  Future<void> _pastePositionFromClipboard(WidgetRef ref) async {
    try {
      // Get clipboard data
      final clipboardData = await Clipboard.getData(Clipboard.kTextPlain);
      if (clipboardData == null ||
          clipboardData.text == null ||
          clipboardData.text!.isEmpty) {
        return;
      }

      // Process clipboard text
      final clipboardText = clipboardData.text!;
      log.info(
          'Clipboard text: ${clipboardText.substring(0, clipboardText.length.clamp(0, 100))}${clipboardText.length > 100 ? '...' : ''}');

      // Try to parse as JSON first (for full position objects)
      try {
        final jsonData = json.decode(clipboardText);
        _processJsonPositions(ref, jsonData);
        return;
      } catch (e) {
        // Not valid JSON, continue with regular text processing
        log.severe(
            'Clipboard content is not valid JSON, processing as text: $e');
      }

      // We only support JSON formatted positions
      log.info('Clipboard text is not in JSON format, ignoring');
    } catch (e) {
      log.severe('Error processing clipboard data: $e');
    }
  }

  // Process JSON position data (could be raw positions or a proto object)
  void _processJsonPositions(WidgetRef ref, dynamic jsonData) {
    try {
      // Create a proto.Positions object to parse the data
      final positions = proto.Positions();

      // Merge JSON data into proto object
      try {
        positions.mergeFromProto3Json(jsonData);
      } catch (e) {
        log.severe('Error parsing positions from proto3 JSON: $e');
        return;
      }

      if (positions.positions.isEmpty) {
        return;
      }

      log.info('Parsed ${positions.positions.length} positions from clipboard');

      // Using our reactive approach, we only need to update the provider
      // and the UI will update automatically via the highlightedTilePolygons provider
      ref.read(positionsProvider.notifier).state = positions;

      // Pan to the last pasted position
      if (positions.positions.isNotEmpty) {
        final lastPosition = positions.positions.last;
        final latLng = LatLng(
          lastPosition.latlng.latitude,
          lastPosition.latlng.longitude,
        );

        // Move the map to the position (maintain current zoom level)
        mapController.move(latLng, mapController.zoom);
      }
    } catch (e) {
      log.severe('Error processing JSON position data: $e');
    }
  }
}
