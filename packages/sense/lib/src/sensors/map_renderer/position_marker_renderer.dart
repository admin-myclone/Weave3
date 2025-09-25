import 'dart:math' as math;

import 'package:image/image.dart' as img;
import 'package:pretty_logger/pretty_logger.dart';
import 'package:sense/src/sensors/map_renderer/color_utils.dart';
import 'package:sense/src/sensors/map_renderer/tile_range.dart';
import 'package:sense/src/sensors/map_renderer/utils.dart';
import 'package:weave_proto/tether/v1/positions.pb.dart';

/// Utility class for rendering position markers on map images
class PositionMarkerRenderer {
  /// Draw position markers for each position in the group
  /// Uses velocity-based coloring and adds direction arrows for heading
  static void drawPositionMarkers(
    img.Image image,
    Positions group,
    int zoom,
    TileRange tileRange,
  ) {
    log.fine('Drawing ${group.positions.length} position markers');

    // Draw markers for each position
    for (final position in group.positions) {
      // Project position to pixel coordinates
      final coords = Utils.latLonToPixel(
        position.latlng,
        zoom,
        tileRange,
        image.width,
        image.height,
      );

      // Draw the marker at this position
      _drawPositionMarker(image, position, coords.x.toInt(), coords.y.toInt());
    }
  }

  /// Draw a single position marker with velocity-based coloring and heading arrow
  static void _drawPositionMarker(
    img.Image image,
    Position position,
    int x,
    int y,
  ) {
    // Refined marker styling for dark backgrounds - smaller but clear
    final markerSize = 6; // Smaller radius for less visual clutter
    final outlineWidth = 1; // Thin black outline for clarity

    // Calculate climb (altitude - elevation). Analyzer confirms elevation is non-null.
    final elevation = position.elevation;
    final climb = position.altitude - elevation;

    // Get color based on climb with slight transparency
    final baseColor = ColorUtils.getClimbColor(
      climb,
      altitudeAccuracy: position.altitudeAccuracy,
    );
    // Fully opaque colors for better visibility on dark backgrounds
    final color = img.ColorRgba8(
        baseColor.r.toInt(), baseColor.g.toInt(), baseColor.b.toInt(), 255);

    // Use solid black for strong outline contrast on dark background
    final outlineColor = img.ColorRgb8(0, 0, 0);

    // Draw black outline circle for strong contrast
    img.fillCircle(image,
        x: x, y: y, radius: markerSize + outlineWidth, color: outlineColor);

    // Draw the colored circle representing speed
    img.fillCircle(image, x: x, y: y, radius: markerSize, color: color);

    // Draw heading indicator if heading is available (greater than 0)
    if (position.heading > 0) {
      // Just draw a simple line in the heading direction
      final headingRad = (position.heading - 90) * (math.pi / 180);
      final dirX = math.cos(headingRad);
      final dirY = math.sin(headingRad);

      // Calculate line endpoint - extend slightly beyond marker edge
      final lineLength = markerSize * 2;
      final headingEndX = x + (dirX * lineLength).toInt();
      final headingEndY = y + (dirY * lineLength).toInt();

      // Draw thin white line for heading indicator with black outline
      img.drawLine(
        image,
        x1: x,
        y1: y,
        x2: headingEndX,
        y2: headingEndY,
        color: img.ColorRgb8(0, 0, 0), // Black outline
        thickness: 3,
      );

      img.drawLine(
        image,
        x1: x,
        y1: y,
        x2: headingEndX,
        y2: headingEndY,
        color: img.ColorRgb8(255, 255, 255), // White line
        thickness: 1,
      );
    }
  }
}
