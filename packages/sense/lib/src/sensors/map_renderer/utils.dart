import 'dart:math' as math;

import 'package:image/image.dart' as img;
import 'package:sense/src/sensors/map_renderer/tile_range.dart';
import 'package:weave_proto/tether/v1/geo.pb.dart' as tether;

class Utils {
  static const int tileSize = 512;

  /// Calculate Mercator projection Y coordinate from latitude
  /// Returns a value in the 0-1 range (before scaling by zoom)
  static double calculateMercatorY(double lat) {
    // Clamp latitude to the valid range of Web Mercator projection to avoid
    // infinities when lat approaches the poles (≈ ±90°).
    const maxLat = 85.05112878; // Web-Mercator limit
    final clampedLat = math.max(-maxLat, math.min(maxLat, lat));

    final latRad = clampedLat * math.pi / 180.0; // Convert latitude to radians
    final tanLat = math.tan(latRad);
    final secLat = 1.0 / math.cos(latRad); // Secant of latitude
    final mercatorY = math.log(tanLat + secLat); // Mercator projection formula

    // Normalize to 0-1 range
    return (1.0 - mercatorY / math.pi) / 2.0;
  }

  /// Project positions to pixel coordinates
  static img.Point latLonToPixel(tether.LatLng latLng, int zoom,
      TileRange tileRange, int imageWidth, int imageHeight,
      {bool allowOutOfBounds = false}) {
    // Convert lat/lon to tile coordinates
    final x = (latLng.longitude + 180.0) / 360.0 * (1 << zoom);
    final y = calculateMercatorY(latLng.latitude) * (1 << zoom);

    // Convert tile coordinates to pixel coordinates within the stitched image
    final pixelX = ((x - tileRange.xrange.$1) * tileSize).round();
    final pixelY = ((y - tileRange.yrange.$1) * tileSize).round();

    if (allowOutOfBounds) {
      // Return actual pixel coordinates even if outside image bounds
      return img.Point(pixelX, pixelY);
    } else {
      // Ensure pixel coordinates are within the image bounds
      final safeX = math.max(0, math.min(imageWidth - 1, pixelX));
      final safeY = math.max(0, math.min(imageHeight - 1, pixelY));
      return img.Point(safeX, safeY);
    }
  }
}
