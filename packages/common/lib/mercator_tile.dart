import 'dart:math' as math;
import 'package:weave_proto/tether/v1/geo.pb.dart';

/// A typedef for Mercator tile identifiers to provide better type semantics.
typedef TileId = int;

/// Extension methods for [TileId].
extension TileIdExtension on TileId {
  /// Returns a string representation of the tile ID as a hexadecimal string.
  /// Note: Using a different name since we can't override toString in extensions.
  String format() => toRadixString(16);

  /// Get the zoom level for this tile ID.
  int get zoom => MercatorTile.getZoom(this);

  /// Convert this TileId to a Tile object
  Tile toTile() => Tile(this);
}

/// Class representing a Mercator tile.
class Tile {
  /// The tile ID
  final TileId id;

  /// Create a tile from a tile ID
  const Tile(this.id);

  /// Get the zoom level for this tile
  int get zoom => MercatorTile.getZoom(id);

  /// Get the position component from the tile ID
  int get position => MercatorTile._extractPos(id, zoom);

  /// Convert to a string representation in the format 'zoom/tileId'
  @override
  String toString() => '$zoom/$id';
}

/// Utility helpers for Web-Mercator (EPSG:3857) tiles.
///
/// The implementation mirrors the public surface of [S2Cell] to make it easy
/// to switch between the two.  A tile is identified by a single 64-bit integer
/// that encodes its zoom (`z`) and Morton-interleaved X/Y position (`pos`).
///
/// Layout of the bits (LSB = bit-0):
///   – Bit `shift = 60 − 2·z` is a *sentinel* 1-bit marking the level.
///   – The 2·z bits above the sentinel store the Morton position
///     ( … x₂ y₂ x₁ y₁ x₀ y₀ ) where x₀/y₀ are the least-significant bits.
///   – The remaining high bits are 0.
///
/// This is the same encoding strategy used by our S2 helper so `getZoom()` is
/// identical to `S2Cell.getLevel()`.
class MercatorTile {
  // -------------------------------------------------------------------
  // Public API
  // -------------------------------------------------------------------

  /// Converts a [LatLng] to a Mercator tile-ID at the requested [zoom] level.
  static TileId fromLatLng(LatLng latLng, {int zoom = 18}) {
    assert(zoom >= 0 && zoom <= 30, 'zoom must be between 0 and 30');

    final n = 1 << zoom; // Number of tiles per axis.

    // Longitude → X tile index.
    final xTile =
        ((latLng.longitude + 180.0) / 360.0 * n).clamp(0, n - 1).floor();

    // Latitude → Y tile index.
    final phi = latLng.latitude * math.pi / 180.0; // radians
    final y = (1 - (math.log(math.tan(phi) + 1 / math.cos(phi)) / math.pi)) /
        2; // Normalised [0,1]
    final yTile = (y * n).clamp(0, n - 1).floor();

    final pos = _mortonEncode(xTile, yTile, zoom);

    // Assemble ID: pos | sentinel
    final shift = 60 - 2 * zoom;
    final id = (pos << (shift + 1)) | (1 << shift);
    return id;
  }

  /// Returns the geographical centre (lat/lng) of the tile specified by [tileId].
  static LatLng toLatLng(int tileId) {
    final zoom = getZoom(tileId);
    final (x, y) = _mortonDecode(_extractPos(tileId, zoom), zoom);
    final n = 1 << zoom;

    final lon = (x + 0.5) / n * 360.0 - 180.0;
    final latRad = math.atan(_sinh(math.pi * (1 - 2 * (y + 0.5) / n)));
    final lat = latRad * 180.0 / math.pi;

    return LatLng()
      ..latitude = lat
      ..longitude = lon;
  }

  /// Corner coordinates in **NW, NE, SE, SW** order.
  static List<LatLng> getTileCorners(int tileId) {
    final zoom = getZoom(tileId);
    final (x, y) = _mortonDecode(_extractPos(tileId, zoom), zoom);
    final n = 1 << zoom;

    final corners = <LatLng>[];
    for (final (dx, dy) in [
      (0, 0), // NW
      (1, 0), // NE
      (1, 1), // SE
      (0, 1), // SW
    ]) {
      final lon = (x + dx) / n * 360.0 - 180.0;
      final latRad = math.atan(_sinh(math.pi * (1 - 2 * (y + dy) / n)));
      final lat = latRad * 180.0 / math.pi;
      corners.add(LatLng()
        ..latitude = lat
        ..longitude = lon);
    }
    return corners;
  }

  /// Returns the 8 neighbouring tile-IDs (N, NE, E, SE, S, SW, W, NW).
  static List<int> getNeighbors(int tileId) {
    final zoom = getZoom(tileId);
    final (x, y) = _mortonDecode(_extractPos(tileId, zoom), zoom);
    final n = 1 << zoom;

    final neighbors = <int>[];
    for (var dy = -1; dy <= 1; dy++) {
      for (var dx = -1; dx <= 1; dx++) {
        if (dx == 0 && dy == 0) continue; // skip centre
        final nx = (x + dx) & (n - 1); // Wrap longitudes
        final ny = (y + dy).clamp(0, n - 1);
        neighbors.add(_assembleId(nx, ny, zoom));
      }
    }
    return neighbors;
  }

  /// Extracts the zoom from a tile-ID (same logic as S2Cell.getLevel).
  static int getZoom(int tileId) {
    final lsb = tileId & -tileId; // The sentinel bit.
    return (60 - _ctz(lsb)) ~/ 2;
  }

  /// Returns a string representation of the tile in the format 'zoom/tileId'.
  static String formatTileId(int tileId) {
    final zoom = getZoom(tileId);
    return '$zoom/$tileId';
  }

  // -------------------------------------------------------------------
  // Internal helpers
  // -------------------------------------------------------------------

  static int _extractPos(int id, int zoom) {
    final shift = 60 - 2 * zoom;
    return (id >> (shift + 1)) & ((1 << (2 * zoom)) - 1);
  }

  static int _assembleId(int x, int y, int zoom) {
    final pos = _mortonEncode(x, y, zoom);
    final shift = 60 - 2 * zoom;
    return (pos << (shift + 1)) | (1 << shift);
  }

  // Morton / Z-curve helpers -------------------------------------------------

  /// Interleaves the lower [zoom] bits of [x] and [y] (Morton code).
  static int _mortonEncode(int x, int y, int zoom) {
    var bits = 0;
    for (var i = 0; i < zoom; i++) {
      bits |= ((x >> i) & 1) << (2 * i + 1);
      bits |= ((y >> i) & 1) << (2 * i);
    }
    return bits;
  }

  /// Decodes a Morton code back to (x,y).
  static (int, int) _mortonDecode(int code, int zoom) {
    var x = 0;
    var y = 0;
    for (var i = 0; i < zoom; i++) {
      x |= ((code >> (2 * i + 1)) & 1) << i;
      y |= ((code >> (2 * i)) & 1) << i;
    }
    return (x, y);
  }

  /// Count trailing zeros for 64-bit ints.
  static int _ctz(int x) {
    if (x == 0) return 64;
    var n = 0;
    while ((x & 1) == 0) {
      x >>= 1;
      n++;
    }
    return n;
  }

  // Fallback for environments where dart:math does not provide sinh.
  // sinh(x) = (e^x − e^(−x)) / 2
  static double _sinh(double x) => (math.exp(x) - math.exp(-x)) / 2;
}
