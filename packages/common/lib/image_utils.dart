/// Utility class for image-related operations.
class ImageUtils {
  /// Calculates the dimensions needed to scale an image while maintaining its aspect ratio,
  /// ensuring the shorter edge meets a minimum dimension (hardcoded to 512).
  ///
  /// Returns the original dimensions if the image already meets or exceeds the minimum size.
  /// Returns a record: `({int width, int height})`
  static ({int width, int height}) computeScaledSize(int width, int height) {
    // Throw if dimensions are not positive
    if (width <= 0 || height <= 0) {
      throw ArgumentError('w/h must be positive');
    }

    // Implement provided logic exactly
    const minDimension = 512;
    var scaledWidth = width;
    var scaledHeight = height;

    if (width > height) {
      // If wider than tall
      scaledWidth = minDimension;
      scaledHeight = (height * minDimension / width).round();
    } else {
      // If taller or square
      scaledWidth = (width * minDimension / height).round();
      scaledHeight = minDimension;
    }

    // Return the calculated dimensions as a record
    return (width: scaledWidth, height: scaledHeight);
  }
}
