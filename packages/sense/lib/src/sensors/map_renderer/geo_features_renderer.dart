import 'dart:math' as math;

import 'package:image/image.dart' as img;
import 'package:pretty_logger/pretty_logger.dart';
import 'package:sense/sensors.dart';
import 'package:sense/src/sensors/map_renderer/tile_range.dart';
import 'package:sense/src/sensors/map_renderer/utils.dart';
import 'package:weave_proto/tether/v1/geo.pb.dart';
import 'package:weave_proto/tether/v1/positions.pb.dart';

class GeoFeaturesRenderer {
  /// Draw geo features on the map
  /// Fetches geo features for the given cell IDs and draws them on the map.
  /// If a feature's bounding box is large enough, it draws the box with an index.
  /// Otherwise, it draws a small circular marker at the feature's location.
  /// Only features within 20 meters of any position in the provided group will be drawn.
  static Future<GeoFeatures> drawGeoFeatures(
    img.Image image,
    Set<int> tileIds,
    int zoom,
    TileRange tileRange,
    math.Rectangle<int> relevantArea,
    Positions group,
  ) async {
    // Define a minimum pixel area to draw the full bounding box instead of a marker
    const minPixelAreaThreshold = 400; // e.g., 20x20 pixels
    var drawnFeatureIndex = 0; // Counter for indexed features

    if (tileIds.isEmpty) {
      log.warning('No Mercator tiles to fetch geo features for');
      return GeoFeatures();
    }

    log.fine('Fetching geo features for ${tileIds.length} Mercator tiles');
    try {
      // Fetch geo features for all tile IDs
      final fetchedFeatures =
          await GeoFeaturesUtils.fetchForTileIds(tileIds.toList());

      if (fetchedFeatures.features.isEmpty) {
        log.info('No geo features found for the given tiles');
        return GeoFeatures();
      }

      // Filter features by distance if position group is provided
      var filteredFeatures = fetchedFeatures.features;
      if (group.positions.isNotEmpty) {
        filteredFeatures =
            _filterFeaturesByDistance(fetchedFeatures.features, group);

        log.fine(
            'Filtered to ${filteredFeatures.length} features within distance threshold');
      }

      // Create GeoFeatures object to return
      final resultFeatures = GeoFeatures();

      log.fine('Drawing ${filteredFeatures.length} geo features on map');
      // Draw each feature
      for (final feature in filteredFeatures) {
        // --- Check if bounds exist and are large enough to draw ---
        if (!feature.hasBounds()) {
          // No bounds, do nothing here. Marker logic will handle it later.
          log.finest(
              'Feature ${feature.name} has no bounds, will draw marker.');
          continue;
        }

        // Convert bounding box corners to pixel coordinates
        final swPixel = Utils.latLonToPixel(
          feature.bounds.southwest,
          zoom,
          tileRange,
          image.width,
          image.height,
          allowOutOfBounds: true,
        );
        final nePixel = Utils.latLonToPixel(
          feature.bounds.northeast,
          zoom,
          tileRange,
          image.width,
          image.height,
          allowOutOfBounds: true,
        );

        // Calculate pixel dimensions (ensure non-negative width/height)
        final pixelWidth = (nePixel.x - swPixel.x).abs();
        final pixelHeight =
            (swPixel.y - nePixel.y).abs(); // Y increases downwards
        final pixelArea = pixelWidth * pixelHeight;

        if (pixelArea < minPixelAreaThreshold) {
          continue;
        }

        resultFeatures.features.add(feature);

        // --- Check if area is significant ---
        // Use math.min/max to handle potential coordinate inversion
        final minX =
            math.min(swPixel.x, nePixel.x).clamp(0, image.width - 1).toInt();
        final maxX =
            math.max(swPixel.x, nePixel.x).clamp(0, image.width - 1).toInt();
        final minY =
            math.min(swPixel.y, nePixel.y).clamp(0, image.height - 1).toInt();
        final maxY =
            math.max(swPixel.y, nePixel.y).clamp(0, image.height - 1).toInt();

        // Check if bounds are completely outside the image
        if (!(maxX < 0 ||
            minX >= image.width ||
            maxY < 0 ||
            minY >= image.height)) {
          // --- Draw Bounding Box and Index ---
          drawnFeatureIndex++;

          _drawFeatureBoundingBox(image, feature, minX, minY, maxX, maxY,
              relevantArea, drawnFeatureIndex);

          log.finer(
              'Drew feature ${feature.name} (Idx $drawnFeatureIndex) as bounding box');
        } else {
          log.finer(
              'Skipping feature ${feature.name} bbox draw: Bounds outside image');
        }
      }

      // Draw all the features on the map and return the resultFeatures
      return resultFeatures;
    } catch (e) {
      log.severe('Error fetching or drawing geo features: $e');
      return GeoFeatures(); // Return empty features on error
    }
  }

  /// Determine the best position to place the index text based on the feature's position
  /// Uses different corners based on the index to avoid overlapping text
  static math.Point<int> _getIndexTextPosition(
    int x1,
    int y1,
    int x2,
    int y2,
    num textWidth,
    num textHeight,
    int imageWidth,
    int imageHeight,
    int index,
  ) {
    // Use different corners based on the index modulo 4
    // 0: top-left, 1: top-right, 2: bottom-left, 3: bottom-right
    switch (index % 4) {
      case 0: // top-left
        return math.Point(
          (x1 + 2).clamp(0, imageWidth - textWidth).toInt(),
          (y1 + 2).clamp(0, imageHeight - textHeight).toInt(),
        );
      case 1: // top-right
        return math.Point(
          (x2 - textWidth - 2).clamp(0, imageWidth - textWidth).toInt(),
          (y1 + 2).clamp(0, imageHeight - textHeight).toInt(),
        );
      case 2: // bottom-left
        return math.Point(
          (x1 + 2).clamp(0, imageWidth - textWidth).toInt(),
          (y2 - textHeight - 2).clamp(0, imageHeight - textHeight).toInt(),
        );
      case 3: // bottom-right
        return math.Point(
          (x2 - textWidth - 2).clamp(0, imageWidth - textWidth).toInt(),
          (y2 - textHeight - 2).clamp(0, imageHeight - textHeight).toInt(),
        );
      default:
        return math.Point(
          ((x1 + x2) / 2 - textWidth / 2)
              .clamp(0, imageWidth - textWidth)
              .toInt(),
          ((y1 + y2) / 2 - textHeight / 2)
              .clamp(0, imageHeight - textHeight)
              .toInt(),
        );
    }
  }

  /// Filter geo features to only include those within the specified distance of any position in the group
  /// Returns a filtered list of GeoFeature objects
  static List<GeoFeature> _filterFeaturesByDistance(
    List<GeoFeature> features,
    Positions group,
  ) {
    const distanceThresholdMeters = 20.0;
    // Approximate degrees per meter at equator
    // 1 degree of latitude ≈ 111,000 meters
    // 1 degree of longitude ≈ 111,000 * cos(latitude) meters
    const metersPerDegreeLatitude = 111000.0;

    assert(features.isNotEmpty, 'No features to filter');
    assert(group.positions.isNotEmpty, 'No positions to filter by');

    return features.where((feature) {
      // For each feature, check if it's within the threshold distance of any position
      for (final position in group.positions) {
        final positionLatRadians = position.latlng.latitude * math.pi / 180.0;

        // Calculate approximate degrees per meter for longitude at this latitude
        final metersPerDegreeLongitude =
            metersPerDegreeLatitude * math.cos(positionLatRadians);

        // Convert distance threshold to approximate degree deltas
        const latDelta = distanceThresholdMeters / metersPerDegreeLatitude;
        final lngDelta = distanceThresholdMeters / metersPerDegreeLongitude;

        if (feature.hasBounds()) {
          // For features with bounds, check if any part of the bounds is within range
          final sw = feature.bounds.southwest;
          final ne = feature.bounds.northeast;

          // Check if the position's bounding box overlaps with feature's bounding box
          // Position bounding box: (lat±latDelta, lng±lngDelta)
          final posMinLat = position.latlng.latitude - latDelta;
          final posMaxLat = position.latlng.latitude + latDelta;
          final posMinLng = position.latlng.longitude - lngDelta;
          final posMaxLng = position.latlng.longitude + lngDelta;

          // Check for overlap between the two bounding boxes
          return !(posMaxLat < sw.latitude ||
              posMinLat > ne.latitude ||
              posMaxLng < sw.longitude ||
              posMinLng > ne.longitude);
        }
      }

      // Feature wasn't within threshold of any position
      return false;
    }).toList();
  }

  /// Draw a bounding box and index for a feature
  static void _drawFeatureBoundingBox(
    img.Image image,
    GeoFeature feature,
    int x1,
    int y1,
    int x2,
    int y2,
    math.Rectangle<int> relevantArea,
    int drawnFeatureIndex,
  ) {
    // Define colors and font
    final boxColor = img.ColorRgb8(255, 50, 150);
    final textColor = img.ColorRgb8(255, 255, 255);
    final font = img.arial14; // Font for index number

    // Draw the rectangle
    img.drawRect(
      image,
      x1: x1,
      y1: y1,
      x2: x2,
      y2: y2,
      color: boxColor,
    );

    // Decide which corner to draw the index in
    final text = '$drawnFeatureIndex';
    final textWidthEstimate = font.size * text.length;
    final textHeightEstimate = font.size;

    math.Point<int> pos;
    // If this feature will be cut by cropping, use pseudo corners at the edge of the image
    if (x1 < relevantArea.left ||
        x2 > relevantArea.right ||
        y1 < relevantArea.top ||
        y2 > relevantArea.bottom) {
      // Calculate intersection points with the relevant area boundaries
      // Clamp x and y coordinates to the relevant area boundaries
      final visibleX1 = math.max(x1, relevantArea.left).toInt();
      final visibleY1 = math.max(y1, relevantArea.top).toInt();
      final visibleX2 = math.min(x2, relevantArea.right).toInt();
      final visibleY2 = math.min(y2, relevantArea.bottom).toInt();

      // Choose the best corner based on which edges are intersected
      if (x1 < relevantArea.left && y1 < relevantArea.top) {
        // Feature extends beyond top-left, use the top-left corner of relevant area
        pos = math.Point(relevantArea.left + 2, relevantArea.top + 2);
      } else if (x2 > relevantArea.right && y1 < relevantArea.top) {
        // Feature extends beyond top-right, use the top-right corner of relevant area
        pos = math.Point(relevantArea.right - textWidthEstimate.toInt() - 2,
            relevantArea.top + 2);
      } else if (x1 < relevantArea.left && y2 > relevantArea.bottom) {
        // Feature extends beyond bottom-left, use the bottom-left corner of relevant area
        pos = math.Point(relevantArea.left + 2,
            relevantArea.bottom - textHeightEstimate.toInt() - 2);
      } else if (x2 > relevantArea.right && y2 > relevantArea.bottom) {
        // Feature extends beyond bottom-right, use the bottom-right corner of relevant area
        pos = math.Point(relevantArea.right - textWidthEstimate.toInt() - 2,
            relevantArea.bottom - textHeightEstimate.toInt() - 2);
      } else if (x1 < relevantArea.left) {
        // Feature extends beyond left edge
        pos = math.Point(relevantArea.left + 2,
            ((visibleY1 + visibleY2) / 2 - textHeightEstimate / 2).toInt());
      } else if (x2 > relevantArea.right) {
        // Feature extends beyond right edge
        pos = math.Point(relevantArea.right - textWidthEstimate.toInt() - 2,
            ((visibleY1 + visibleY2) / 2 - textHeightEstimate / 2).toInt());
      } else if (y1 < relevantArea.top) {
        // Feature extends beyond top edge
        pos = math.Point(
            ((visibleX1 + visibleX2) / 2 - textWidthEstimate / 2).toInt(),
            relevantArea.top + 2);
      } else if (y2 > relevantArea.bottom) {
        // Feature extends beyond bottom edge
        pos = math.Point(
            ((visibleX1 + visibleX2) / 2 - textWidthEstimate / 2).toInt(),
            relevantArea.bottom - textHeightEstimate.toInt() - 2);
      } else {
        // Use center of visible portion
        pos = math.Point(
          ((visibleX1 + visibleX2) / 2 - textWidthEstimate / 2).toInt(),
          ((visibleY1 + visibleY2) / 2 - textHeightEstimate / 2).toInt(),
        );
      }
    } else {
      // Normal case - use standard position
      pos = _getIndexTextPosition(
        x1,
        y1,
        x2,
        y2,
        textWidthEstimate.toDouble(),
        textHeightEstimate.toDouble(),
        image.width,
        image.height,
        drawnFeatureIndex,
      );
    }

    // Draw background rectangle for text
    img.fillRect(image,
        x1: pos.x - 1,
        y1: pos.y - 1,
        x2: pos.x + textWidthEstimate + 1,
        y2: pos.y + textHeightEstimate + 1,
        color: img.ColorRgba8(0, 0, 0, 150) // Semi-transparent black bg
        );

    img.drawString(
      image,
      text,
      font: font,
      x: pos.x,
      y: pos.y,
      color: textColor,
    );
  }
}
