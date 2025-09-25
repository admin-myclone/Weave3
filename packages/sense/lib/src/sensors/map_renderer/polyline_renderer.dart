import 'dart:math' as math;

import 'package:image/image.dart' as img;
import 'package:pretty_logger/pretty_logger.dart';
import 'package:sense/src/sensors/map_renderer/color_utils.dart';
import 'package:sense/src/sensors/map_renderer/tile_range.dart';
import 'package:sense/src/sensors/map_renderer/utils.dart';
import 'package:weave_proto/tether/v1/positions.pb.dart';

/// Utility class for rendering polylines on map images
class PolylineRenderer {
  /// Draw a polyline on an image using position data and altitude changes
  /// Projects positions to pixel coordinates and draws colored line segments
  /// Uses actual altitude data to color segments based on elevation changes
  /// Adds direction arrows at regular intervals
  static void drawPolyline(
    img.Image image,
    Positions group,
    int zoom,
    TileRange tileRange,
  ) {
    if (group.positions.length < 2) {
      log.fine('Not enough points to draw polyline');
      return;
    }

    log.fine('Drawing polyline with ${group.positions.length} points');

    // Draw line segments between consecutive points to create an open polyline
    for (var i = 0; i < group.positions.length - 1; i++) {
      _drawLine(
        image,
        group.positions[i],
        group.positions[i + 1],
        zoom,
        tileRange,
      );
    }
  }

  /// Draw a single line segment between two positions with styling
  /// Handles projection to pixel coordinates, altitude-based coloring, and styling
  static void _drawLine(
    img.Image image,
    Position start,
    Position end,
    int zoom,
    TileRange tileRange,
  ) {
    // Project positions to pixel coordinates
    final p1Coords = Utils.latLonToPixel(
      start.latlng,
      zoom,
      tileRange,
      image.width,
      image.height,
    );

    final p2Coords = Utils.latLonToPixel(
      end.latlng,
      zoom,
      tileRange,
      image.width,
      image.height,
    );

    final p1 = p1Coords;
    final p2 = p2Coords;

    // Calculate line properties
    final dx = p2.x - p1.x;
    final dy = p2.y - p1.y;
    final distance = math.sqrt(dx * dx + dy * dy);

    // Draw thicker, vibrant colored lines to prominently show speed
    // No black outline so colors stand out clearly

    // For shorter distances, just draw a single line with the average color
    if (distance < 20) {
      // Get speed color directly using the average speed for short segments
      // This ensures consistency with the longer segment color calculation
      final avgSpeed = (start.speed + end.speed) / 2.0;
      final avgColor = ColorUtils.getSpeedColor(avgSpeed);

      // Draw a thicker line with vibrant color
      img.drawLine(
        image,
        x1: p1.x.toInt(),
        y1: p1.y.toInt(),
        x2: p2.x.toInt(),
        y2: p2.y.toInt(),
        color: avgColor,
        thickness: 5, // Thicker line to make color more prominent
      );
      return;
    }

    // For longer distances, use color interpolation for smooth transitions
    // Use enough steps to show speed changes clearly
    const numSteps = 7; // More steps for smoother color transitions

    for (var i = 0; i < numSteps; i++) {
      final t0 = i / numSteps; // Start interpolation factor
      final t1 = (i + 1) / numSteps; // End interpolation factor

      // Calculate sub-segment points
      final segX1 = p1.x + dx * t0;
      final segY1 = p1.y + dy * t0;
      final segX2 = p1.x + dx * t1;
      final segY2 = p1.y + dy * t1;

      // Get speed color directly based on interpolated position
      // This ensures colors are as vibrant and accurate as possible
      // Calculate the position ratio along the segment
      final ratio = t0;

      // Interpolate speed between start and end points
      final segmentSpeed = start.speed * (1.0 - ratio) + end.speed * ratio;

      // Get the color directly from ColorUtils for maximum color accuracy
      final lerpedColor = ColorUtils.getSpeedColor(segmentSpeed);

      // Draw the sub-segment with a thicker line to make colors more visible
      img.drawLine(
        image,
        x1: segX1.toInt(),
        y1: segY1.toInt(),
        x2: segX2.toInt(),
        y2: segY2.toInt(),
        color: lerpedColor,
        thickness: 5, // Thicker line for more prominent colors
      );
    }

    // Add direction indicators (arrows) along the line at regular intervals
    // Calculate arrow direction (normalized vector)
    final dirX = dx / distance;
    final dirY = dy / distance;

    // Place arrows at fixed pixel distances along the line
    // Always draw at least one arrow on each segment regardless of length
    // Fixed distance between arrows in pixels - adaptive based on line length
    final arrowDist = math
        .min(80, math.max(40, distance / 3))
        .toInt(); // Dynamic spacing with more arrows

    // Calculate how many arrows to place - at least 1 for each segment
    final arrowCount = math.max(1, (distance / arrowDist).ceil());

    // Draw arrows at fixed pixel intervals
    for (var i = 1; i <= arrowCount; i++) {
      // For single arrow segments, place it at the middle
      final pixelDistance =
          (arrowCount == 1) ? distance / 2 : i * (distance / (arrowCount + 1));

      // Skip if we've somehow gone beyond the line length
      if (pixelDistance >= distance) continue;

      // Convert to position along line (0.0 to 1.0)
      final t = pixelDistance / distance;

      // Interpolate position
      final arrowX = p1.x + (dx * t);
      final arrowY = p1.y + (dy * t);

      // Draw simple fishbone arrow directly - just two clean lines
      // Calculate perpendicular vector
      final perpX = -dirY;
      final perpY = dirX;

      // Use longer lines for the fishbone
      final finLength = 15.0; // Longer fin lines
      final finAngle = 0.3; // Smaller angle for sleeker appearance

      // Calculate fin end points - pointing BACKWARD from arrow position
      // This creates a forward-pointing arrow where the fins point back from the direction of travel
      final fin1X = arrowX -
          finLength * (math.cos(finAngle) * dirX - math.sin(finAngle) * perpX);
      final fin1Y = arrowY -
          finLength * (math.cos(finAngle) * dirY - math.sin(finAngle) * perpY);
      final fin2X = arrowX -
          finLength * (math.cos(finAngle) * dirX + math.sin(finAngle) * perpX);
      final fin2Y = arrowY -
          finLength * (math.cos(finAngle) * dirY + math.sin(finAngle) * perpY);

      // Draw two white lines for better visibility
      img.drawLine(
        image,
        x1: arrowX.toInt(),
        y1: arrowY.toInt(),
        x2: fin1X.toInt(),
        y2: fin1Y.toInt(),
        color: img.ColorRgb8(255, 255, 255),
        thickness: 2,
      );

      img.drawLine(
        image,
        x1: arrowX.toInt(),
        y1: arrowY.toInt(),
        x2: fin2X.toInt(),
        y2: fin2Y.toInt(),
        color: img.ColorRgb8(255, 255, 255),
        thickness: 2,
      );
    }
  }
}
