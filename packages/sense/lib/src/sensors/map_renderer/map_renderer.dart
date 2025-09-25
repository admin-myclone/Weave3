import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:common/file_utils.dart';
import 'package:common/mercator_tile.dart';
import 'package:http/http.dart' as http;
import 'package:image/image.dart' as img;
import 'package:path/path.dart' as p;
import 'package:pretty_logger/pretty_logger.dart';
import 'package:sense/src/sensors/geo_features_utils.dart';
import 'package:sense/src/sensors/map_renderer/geo_features_renderer.dart';
import 'package:sense/src/sensors/map_renderer/polyline_renderer.dart';
import 'package:sense/src/sensors/map_renderer/position_marker_renderer.dart';
import 'package:sense/src/sensors/map_renderer/tile_range.dart';
import 'package:sense/src/sensors/map_renderer/utils.dart';
import 'package:sense/src/sensors/positions_ext.dart';
import 'package:weave_proto/tether/v1/geo.pb.dart';
import 'package:weave_proto/tether/v1/positions.pb.dart';

/// This renderer is designed to be used in headless environments (e.g., server-side rendering)
/// where Flutter is not available. It provides a simple way to generate map images
/// with a polyline overlay for a given Positions group.
class MapRenderer {
  // Mapbox token for using Mapbox tiles
  static String _token = '';

  // Mapbox API tile URL template with {t} placeholder for token
  static const String _tileUrl =
      'https://api.mapbox.com/styles/v1/mapbox/outdoors-v12/tiles/512/{z}/{x}/{y}?access_token={t}';

  static String? _cacheDir;

  // Flag to skip reading from map tile cache (forces fresh downloads)
  static bool skipCache = false;

  /// Initialize the renderer with required cache directory and Mapbox token
  ///
  /// [path] Path to store map tile cache
  /// [token] Mapbox token for using Mapbox tiles
  static Future<void> init(
      {required String path, required String token}) async {
    assert(_cacheDir == null, 'MapRenderer already initialized');

    // Set the Mapbox token
    assert(path.isNotEmpty, 'Cache path cannot be empty');
    assert(token.isNotEmpty, 'Mapbox token cannot be empty');
    _token = token;
    log.info('MapRenderer: Using Mapbox tiles');

    // Use the provided cache path
    final cacheDir = Directory(path);

    // Create cache directory if it doesn't exist
    if (!await cacheDir.exists()) {
      await cacheDir.create(recursive: true);
    }
    _cacheDir = cacheDir.path;
    log.info('MapRenderer: Cache initialized at $_cacheDir');
  }

  /// Render a map image with a polyline overlay for a given Positions group
  /// Returns a tuple of PNG image bytes and the zoom level used
  static Future<(Uint8List, int)> renderPolylineMap(Positions group,
      {bool showS2Cells = false, int maxZoom = 18}) async {
    log.fine('Rendering polyline map for ${group.positions.length} positions');

    // Ensure cache directory exists
    assert(_cacheDir != null, 'MapRenderer not initialized');

    // 1. Calculate bounds
    if (group.positions.isEmpty) {
      throw Exception('Cannot render map: empty position group');
    }

    // Get expanded set of tile IDs for all positions
    final tileIds = _getExpandedTileIds(group);
    log.fine('Got ${tileIds.length} expanded Mercator tile IDs');

    // Always calculate bounds based on tile corners for consistent map coverage
    final bounds = _calculateBoundsFromTileIds(tileIds);

    log.fine('Map bounds: ${bounds.southwest} to ${bounds.northeast}');

    // Calculate appropriate zoom level
    final zoom = _calculateZoomLevel(bounds, maxZoom);

    // 2. Compute tile range
    final tileRange = _getTileRange(bounds, zoom);

    // 3. Download and stitch tiles
    log.fine('Fetching tiles for zoom level $zoom, range: $tileRange');
    final stitched = await _stitchTiles(tileRange, zoom);

    // Verify the stitched image
    log.fine('Stitched image: ${stitched.width}x${stitched.height}');

    // 4. Draw Mercator tile boundaries if requested
    if (showS2Cells) {
      _drawMercatorTileBoundaries(stitched, tileIds, zoom, tileRange);
    }

    // 5. Draw polyline on the map
    PolylineRenderer.drawPolyline(stitched, group, zoom, tileRange);

    // Compute the relevant area for cropping
    final relevantArea =
        _computeRelevantArea(stitched, bounds, zoom, tileRange);

    // Draw geo features with the relevant area information and get the features
    final geoFeatures = await GeoFeaturesRenderer.drawGeoFeatures(
        stitched, tileIds, zoom, tileRange, relevantArea, group);

    // 6. Draw position markers
    PositionMarkerRenderer.drawPositionMarkers(
        stitched, group, zoom, tileRange);

    // 7. Crop the image to focus on the relevant area with 5% padding
    final croppedImage =
        _cropImage(stitched, bounds, zoom, tileRange, relevantArea);

    // 8. Add geo features metadata to the PNG
    final imageBytes =
        GeoFeaturesUtils.addMetadataToPng(croppedImage, geoFeatures);

    // Return both the image bytes and the zoom level
    return (imageBytes, zoom);
  }

  /// Get tile range for the given bounds and zoom level with added buffer
  static TileRange _getTileRange(BoundingBox bounds, int zoom) {
    log.fine('Getting tile range for bounds: $bounds at zoom $zoom');

    // Convert bounds to tile coordinates
    final swTile = _latLonToTile(
        bounds.southwest.latitude, bounds.southwest.longitude, zoom);
    final neTile = _latLonToTile(
        bounds.northeast.latitude, bounds.northeast.longitude, zoom);

    // Determine min/max values
    final minX = math.min(swTile.$1, neTile.$1);
    final maxX = math.max(swTile.$1, neTile.$1);
    final minY = math.min(swTile.$2, neTile.$2);
    final maxY = math.max(swTile.$2, neTile.$2);

    // Add 1 tile buffer on each side
    final bufferedMinX = math.max(0, minX - 1);
    final bufferedMaxX = maxX + 1;
    final bufferedMinY = math.max(0, minY - 1);
    final bufferedMaxY = maxY + 1;

    // Create range with buffer
    return TileRange(
      (bufferedMinX, bufferedMaxX),
      (bufferedMinY, bufferedMaxY),
    );
  }

  /// Download and stitch tiles with limited parallel downloads for efficiency
  static Future<img.Image> _stitchTiles(TileRange range, int zoom) async {
    // Create a blank canvas sized to fit the full tile matrix.
    final stitched = img.Image(
      width: range.width * Utils.tileSize,
      height: range.height * Utils.tileSize,
    );
    log.fine('Creating map image: ${stitched.width} x ${stitched.height}');

    // Ensure background is white so gaps appear as blank instead of black.
    img.fill(stitched, color: img.ColorRgb8(255, 255, 255));

    // Collect all tile coordinates we need.
    final coords = <(int, int)>[];
    for (var x = range.xrange.$1; x <= range.xrange.$2; x++) {
      for (var y = range.yrange.$1; y <= range.yrange.$2; y++) {
        coords.add((x, y));
      }
    }

    // Store downloaded tiles keyed by "x:y" for later compositing.
    final tileMap = <String, img.Image>{};

    // Download all tiles concurrently (coordinate list is typically small).
    await Future.wait(coords.map((c) async {
      final x = c.$1;
      final y = c.$2;
      log.fine('Loading tile z:$zoom, x:$x, y:$y');
      final tile = await _getTile(zoom, x, y);
      if (tile != null) {
        tileMap['$x:$y'] = tile;
        log.fine('Tile loaded successfully: ${tile.width}x${tile.height}');
      } else {
        log.warning('Failed to load tile z:$zoom, x:$x, y:$y');
      }
    }));

    // Composite each downloaded tile onto the stitched canvas.
    tileMap.forEach((key, tile) {
      final parts = key.split(':');
      final x = int.parse(parts[0]);
      final y = int.parse(parts[1]);
      final dstBaseX = (x - range.xrange.$1) * Utils.tileSize;
      final dstBaseY = (y - range.yrange.$1) * Utils.tileSize;
      img.compositeImage(stitched, tile, dstX: dstBaseX, dstY: dstBaseY);
    });

    return stitched;
  }

  /// Download a single high-resolution tile directly
  static Future<img.Image?> _getTile(int z, int x, int y) async {
    // Since we're using high-resolution tiles with @2x suffix,
    // we can directly fetch a single tile instead of stitching multiple tiles
    log.fine('Fetching high-resolution tile at z:$z, x:$x, y:$y');

    // Directly fetch the tile
    final tileImage = await _fetchTile(z, x, y);

    // If the tile was successfully fetched, ensure it has the correct dimensions
    if (tileImage != null) {
      // Assert that the tile has the expected dimensions
      final actualWidth = tileImage.width;
      final actualHeight = tileImage.height;
      assert(actualWidth == Utils.tileSize && actualHeight == Utils.tileSize,
          'Tile has unexpected dimensions: ${actualWidth}x$actualHeight, expected: ${Utils.tileSize}x${Utils.tileSize}');
      return tileImage;
    }

    // Return null if the tile couldn't be fetched
    return null;
  }

  /// Fetch a single tile directly from the server or from cache
  static Future<img.Image?> _fetchTile(int z, int x, int y) async {
    // Determine cache file path
    final cacheFile = File(p.join(_cacheDir!, 'tile_$z-$x-$y.png'));

    // Check if the tile is already cached and we're not skipping cache reads
    if (!skipCache && await cacheFile.exists()) {
      try {
        final bytes = await cacheFile.readAsBytes();
        final image = img.decodePng(bytes);
        if (image != null) {
          log.fine('Using cached tile z:$z, x:$x, y:$y');
          return image;
        }
      } catch (e) {
        log.warning('Error reading cached tile: $e');
        // If there's an error reading the cached file, we'll fetch it again
      }
    }

    if (skipCache) {
      log.fine('Skipping cache for tile z:$z, x:$x, y:$y');
    }

    // If not in cache    // Fetch the tile from the tile server
    final url = _tileUrl
        .replaceAll('{z}', z.toString())
        .replaceAll('{x}', x.toString())
        .replaceAll('{y}', y.toString())
        .replaceAll('{t}', _token);

    log.fine('Fetching tile: for z:$z, x:$x, y:$y');
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final bytes = response.bodyBytes;
        final image = img.decodePng(bytes);

        if (image != null) {
          // Always cache the tile for future use (we skip reading but not writing)
          await FileUtils.writeFileAtomic(cacheFile.path, bytes);
          return image;
        } else {
          log.warning('Failed to decode tile image from URL: $url');
        }
      } else {
        log.warning(
            'Failed to fetch tile: HTTP ${response.statusCode} for URL: $url');
      }
    } catch (e) {
      log.warning('Error fetching tile: $e');
    }

    return null;
  }

  /// Calculate appropriate zoom level based on bounds and desired image size
  /// Returns a zoom level between 1 and maxZoom (default 18)
  static int _calculateZoomLevel(BoundingBox bounds, int maxZoom) {
    // Calculate the span of the bounds in degrees without any extra buffer
    final latSpan =
        (bounds.northeast.latitude - bounds.southwest.latitude).abs();
    final lngSpan =
        (bounds.northeast.longitude - bounds.southwest.longitude).abs();

    // Convert to a zoom level (higher zoom = more detail)
    // These formulas approximate the zoom needed to fit the bounds in the image
    final latZoom = math.log(360 / latSpan) / math.ln2;
    final lngZoom = math.log(360 / lngSpan) / math.ln2;

    // Calculate the average zoom level with rounding instead of flooring
    // This gives better results for small spans
    var zoom = math.min(latZoom, lngZoom).floor() + 1;

    // Clamp to valid zoom range
    zoom = math.min(maxZoom, math.max(1, zoom));
    log.fine('Calculated zoom level: $zoom');

    return zoom;
  }

  /// Get expanded set of Mercator tile IDs for a position group
  /// This includes the tile IDs for all positions plus their neighbors
  static Set<int> _getExpandedTileIds(Positions group) {
    // Get unique tile IDs for all positions
    final baseTileIds = group.getUniqueTileIds();
    log.fine('Base tile IDs: ${baseTileIds.length}');

    // Get all neighbors for each tile ID
    final expandedTileIds = <int>{};
    for (final tileId in baseTileIds) {
      expandedTileIds.add(tileId); // Add the original tile

      // Add all neighbors
      final neighbors = MercatorTile.getNeighbors(tileId);
      expandedTileIds.addAll(neighbors);
    }
    return expandedTileIds;
  }

  /// Calculate a bounding box that encompasses all corners of the given Mercator tile IDs
  /// Includes detailed logging for debugging.
  static BoundingBox _calculateBoundsFromTileIds(Set<int> tileIds) {
    log.fine('Calculating bounds from ${tileIds.length} Mercator tile IDs');

    // Initialize with extreme values
    var minLat = 90.0;
    var maxLat = -90.0;
    var minLng = 180.0;
    var maxLng = -180.0;

    // Expand bounds to include all tile corners
    for (final tileId in tileIds) {
      log.fine('Processing : $tileId (Hex: ${tileId.toRadixString(16)})');
      try {
        final corners = MercatorTile.getTileCorners(tileId);
        log.fine('Tile $tileId has ${corners.length} corners');
        for (final corner in corners) {
          log.fine('Corner: ${corner.latitude}, ${corner.longitude}');
          minLat = math.min(minLat, corner.latitude);
          maxLat = math.max(maxLat, corner.latitude);
          minLng = math.min(minLng, corner.longitude);
          maxLng = math.max(maxLng, corner.longitude);
        }
      } catch (e) {
        log.severe('Failed to get corners for tile ID: $tileId. Error: $e');
        // Optionally rethrow or handle the error
        rethrow; // Rethrow to see the original error location
      }
    }

    log.fine('Raw bounds: $minLat,$minLng to $maxLat,$maxLng');
    final result = BoundingBox()
      ..southwest = (LatLng()
        ..latitude = minLat
        ..longitude = minLng)
      ..northeast = (LatLng()
        ..latitude = maxLat
        ..longitude = maxLng);

    log.fine(
        'Final bounds: ${result.southwest.latitude},${result.southwest.longitude} to ${result.northeast.latitude},${result.northeast.longitude}');
    return result;
  }

  /// Draw Mercator tile boundaries on the map
  static void _drawMercatorTileBoundaries(
      img.Image image, Set<int> tileIds, int zoom, TileRange tileRange) {
    // Use a semi-transparent blue color for cell boundaries
    final cellColor = img.ColorRgba8(0, 120, 255, 180);

    log.fine(
        'Drawing Mercator tile boundaries for ${tileIds.length} tiles at zoom $zoom');
    if (tileIds.isEmpty) {
      log.warning('No Mercator tiles to draw');
      return;
    }

    // Log all tile IDs for debugging
    log.fine('Tile IDs to draw: ${tileIds.join(', ')}');

    var cellIndex = 0;
    for (final tileId in tileIds) {
      cellIndex++;
      // Get the four corners of the Mercator tile
      final corners = MercatorTile.getTileCorners(tileId);

      // Get and log the cell level
      final level = MercatorTile.getZoom(tileId);
      // Note: We expect level 16 cells even though we specify level 17 in fromLatLng
      // This is a known issue with how the level is encoded/decoded from the cell ID
      log.fine(
          'Tile $tileId (level $level, $cellIndex/${tileIds.length}) corners:');
      for (var i = 0; i < corners.length; i++) {
        log.fine(
            '  Corner $i: ${corners[i].latitude}, ${corners[i].longitude}');
      }

      // Convert all corners to pixel coordinates first
      final imageWidth = image.width;
      final imageHeight = image.height;
      final pixelCorners = <img.Point>[];

      for (var i = 0; i < corners.length; i++) {
        final corner = corners[i];
        final coords = Utils.latLonToPixel(
          corner,
          zoom,
          tileRange,
          imageWidth,
          imageHeight,
          allowOutOfBounds: true,
        );

        final pixelPoint = img.Point(coords.x.toInt(), coords.y.toInt());
        pixelCorners.add(pixelPoint);
        log.fine('Corner $i pixel: (${pixelPoint.x}, ${pixelPoint.y})');
      }

      // Check for duplicate or very close corners
      var hasCloseCorners = false;
      for (var i = 0; i < pixelCorners.length; i++) {
        for (var j = i + 1; j < pixelCorners.length; j++) {
          final p1 = pixelCorners[i];
          final p2 = pixelCorners[j];
          final dx = p1.x - p2.x;
          final dy = p1.y - p2.y;
          final distance = math.sqrt(dx * dx + dy * dy);
          if (distance < 2) {
            log.warning(
                'Very close corners detected in tile $tileId: corners $i and $j are only $distance pixels apart');
            hasCloseCorners = true;
          }
        }
      }

      log.fine(
          'Drawing tile $tileId with ${pixelCorners.length} corners${hasCloseCorners ? ' (has close corners)' : ''}');

      // Draw the tile boundary as a complete polygon
      img.drawPolygon(
        image,
        vertices: pixelCorners,
        color: cellColor,
        thickness: 2,
      );
    }
  }

  /// Crop the image to focus on the relevant area with appropriate padding
  /// This reduces unnecessary map areas and focuses on the positions using the bounding box
  static img.Image _cropImage(
      img.Image image, BoundingBox bounds, int zoom, TileRange tileRange,
      [math.Rectangle<int>? preComputedArea]) {
    // Use pre-computed area if provided, otherwise compute it
    final relevantArea =
        preComputedArea ?? _computeRelevantArea(image, bounds, zoom, tileRange);

    // Crop the image
    return img.copyCrop(
      image,
      x: relevantArea.left,
      y: relevantArea.top,
      width: relevantArea.width,
      height: relevantArea.height,
    );
  }

  /// Compute the relevant area for cropping without actually cropping
  /// Returns a rectangle representing the area to keep
  static math.Rectangle<int> _computeRelevantArea(
    img.Image image,
    BoundingBox bounds,
    int zoom,
    TileRange tileRange,
  ) {
    // Get the pixel coordinates of the bounding box
    final neCoords = Utils.latLonToPixel(
      bounds.northeast,
      zoom,
      tileRange,
      image.width,
      image.height,
    );

    final swCoords = Utils.latLonToPixel(
      bounds.southwest,
      zoom,
      tileRange,
      image.width,
      image.height,
    );

    // Extract pixel coordinates
    final minX = math.min(neCoords.x.toInt(), swCoords.x.toInt());
    final minY = math.min(neCoords.y.toInt(), swCoords.y.toInt());
    final maxX = math.max(neCoords.x.toInt(), swCoords.x.toInt());
    final maxY = math.max(neCoords.y.toInt(), swCoords.y.toInt());

    // Calculate the width and height of the bounding box
    final width = maxX - minX;
    final height = maxY - minY;
    final size = (math.max(width, height) * 1.1).toInt();

    // Calculate the center of the bounding box
    final centerX = (minX + maxX) / 2;
    final centerY = (minY + maxY) / 2;

    // Calculate the crop origin to center the bounding box
    final cropX = math.max(0, centerX - (size / 2)).round();
    final cropY = math.max(0, centerY - (size / 2)).round();

    // Adjust crop dimensions to ensure they don't exceed image bounds
    final cropWidth = math.min(size, image.width - cropX);
    final cropHeight = math.min(size, image.height - cropY);

    // Ensure we have valid crop dimensions
    if (cropWidth <= 0 || cropHeight <= 0) {
      return math.Rectangle<int>(0, 0, image.width, image.height);
    }

    // Return the rectangle representing the area to keep
    return math.Rectangle<int>(cropX, cropY, cropWidth, cropHeight);
  }

  /// Convert lat/lon to tile x/y
  static (int, int) _latLonToTile(double lat, double lon, int zoom) {
    final n = math.pow(2.0, zoom);

    // Convert longitude to tile X coordinate
    final x = ((lon + 180.0) / 360.0 * n).floor();

    // Convert latitude to tile Y coordinate using Mercator projection
    final y = (Utils.calculateMercatorY(lat) * n).floor();

    // Ensure non-negative values
    final safeX = math.max(0, x);
    final safeY = math.max(0, y);

    return (safeX, safeY);
  }
}
