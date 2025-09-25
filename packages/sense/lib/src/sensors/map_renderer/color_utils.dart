import 'dart:math' as math;
import 'dart:ui'; // Used for lerpDouble

import 'package:image/image.dart' as img;

/// Utility class for color conversion and visualization
class ColorUtils {
  static Color fromImgColor(img.Color color) {
    return Color.fromRGBO(
      color.r.toInt(),
      color.g.toInt(),
      color.b.toInt(),
      1.0,
    );
  }

  // Perceptually uniform Viridis palette (9 stops)
  static final List<img.Color> _viridis = [
    img.ColorRgb8(68, 1, 84),
    img.ColorRgb8(71, 44, 122),
    img.ColorRgb8(59, 81, 139),
    img.ColorRgb8(44, 113, 142),
    img.ColorRgb8(33, 145, 140),
    img.ColorRgb8(39, 173, 129),
    img.ColorRgb8(92, 200, 99),
    img.ColorRgb8(170, 220, 50),
    img.ColorRgb8(253, 231, 37),
  ];

  // Helper to linearly interpolate two RGB colors
  static img.Color _lerp(img.Color a, img.Color b, double t) {
    t = t.clamp(0.0, 1.0);
    final r = ((1 - t) * a.r + t * b.r).round();
    final g = ((1 - t) * a.g + t * b.g).round();
    final bVal = ((1 - t) * a.b + t * b.b).round();
    return img.ColorRgb8(r, g, bVal);
  }

  /// Map speed (m/s) → perceptually-uniform Viridis colour.
  /// 0 m/s = deep purple, 30 m/s = yellow. Values outside range are clamped.
  static img.Color getSpeedColor(double? speedMps) {
    const maxSpeed = 30.0; // ≈108 km/h
    if (speedMps == null || speedMps.isNaN) return _viridis.first;
    final t = (speedMps.clamp(0.0, maxSpeed)) / maxSpeed;

    // Determine palette indices and interpolate
    final scaled = t * (_viridis.length - 1);
    final lower = scaled.floor();
    final upper = math.min(lower + 1, _viridis.length - 1);
    final frac = scaled - lower;
    if (frac == 0) return _viridis[lower];
    return _lerp(_viridis[lower], _viridis[upper], frac);
  }

  /// Diverging Red-White-Blue palette for climb (altitude-elevation).
  /// −10 m (strong descent) = blue, 0 m = white, +10 m (strong climb) = red.
  static const double _floorThreshold = 8.0; // metres (≈3 floors)
  static const double _accThreshold = 5.0; // metres, GPS vertical accuracy
  static final img.Color _highFloorColor =
      img.ColorRgb8(136, 34, 192); // purple

  static img.Color getClimbColor(
    double climbMeters, {
    double? altitudeAccuracy,
  }) {
    const minClimb = -10.0;
    const maxClimb = 10.0;

    // Anchor colours (non-const because constructor isn't const)
    final descentColor = img.ColorRgb8(59, 76, 192); // Deep blue
    final whiteColor = img.ColorRgb8(247, 247, 247); // Near white
    final climbColor = img.ColorRgb8(180, 4, 38); // Deep red

    // Detect high-floor indoor locations when altitude diff is positive and accuracy is good
    final highFloor = climbMeters >= _floorThreshold &&
        altitudeAccuracy != null &&
        altitudeAccuracy.isFinite &&
        altitudeAccuracy <= _accThreshold;

    if (highFloor) return _highFloorColor;

    final c = climbMeters.clamp(minClimb, maxClimb).toDouble();

    if (c < 0) {
      final t = (c - minClimb) / (-minClimb); // 0-1
      return _lerp(descentColor, whiteColor, t);
    } else if (c > 0) {
      final t = c / maxClimb; // 0-1
      return _lerp(whiteColor, climbColor, t);
    } else {
      return whiteColor;
    }
  }

  /// Convert HSV values to RGB color components
  /// This implementation works in both Flutter and headless environments
  /// Returns a list of [r, g, b] values in the 0-255 range
  static img.Color hsvToRgb8(double hue, double saturation, double value) {
    // Ensure hue is in 0-360 range
    hue = (hue % 360 + 360) % 360;

    final c = value * saturation;
    final x = c * (1 - ((hue / 60) % 2 - 1).abs());
    final m = value - c;

    double r = 0, g = 0, b = 0;
    if (hue < 60) {
      r = c;
      g = x;
      b = 0;
    } else if (hue < 120) {
      r = x;
      g = c;
      b = 0;
    } else if (hue < 180) {
      r = 0;
      g = c;
      b = x;
    } else if (hue < 240) {
      r = 0;
      g = x;
      b = c;
    } else if (hue < 300) {
      r = x;
      g = 0;
      b = c;
    } else {
      r = c;
      g = 0;
      b = x;
    }

    final red = ((r + m) * 255).round();
    final green = ((g + m) * 255).round();
    final blue = ((b + m) * 255).round();

    return img.ColorRgb8(red, green, blue);
  }

  /// Convert RGB values (0-255) to HSV (H: 0-360, S: 0-1, V: 0-1)
  /// Returns a list [hue, saturation, value]
  static List<double> rgbToHsv(img.Color color) {
    final r = color.r.toDouble() / 255.0;
    final g = color.g.toDouble() / 255.0;
    final b = color.b.toDouble() / 255.0;

    final maxVal = [r, g, b].reduce(math.max);
    final minVal = [r, g, b].reduce(math.min);
    final delta = maxVal - minVal;

    double hue = 0;
    if (delta != 0) {
      if (maxVal == r) {
        hue = 60 * (((g - b) / delta) % 6);
      } else if (maxVal == g) {
        hue = 60 * (((b - r) / delta) + 2);
      } else {
        // maxVal == b
        hue = 60 * (((r - g) / delta) + 4);
      }
    }
    // Ensure hue is positive
    if (hue < 0) {
      hue += 360;
    }

    final saturation = (maxVal == 0) ? 0.0 : delta / maxVal;
    final value = maxVal;

    return [hue, saturation, value];
  }
}
