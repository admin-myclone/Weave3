import 'dart:math';

/// Utility functions for mathematical operations
class MathUtils {
  /// Squash function to normalize values
  ///
  /// This function maps any positive value to a range of [0,1]
  /// with the following properties:
  /// - f(0) = 0
  /// - f(h) = 0.5 (h is the half point)
  /// - f(∞) = 1
  ///
  /// Parameters:
  /// - x: the value to normalize
  /// - p: power parameter (higher = sharper transition)
  /// - h: half point (value where result = 0.5)
  static double squashHalf(double x, {required double p, required double h}) {
    final xp = pow(x, p).toDouble();
    final hp = pow(h, p).toDouble();
    return xp / (xp + hp);
  }

  /// Returns a smooth minimum biased toward smaller values using harmonic mean.
  /// Adds a small epsilon based on the maximum value to avoid division by zero.
  ///
  /// Parameters:
  /// - values: list of values to find the smooth minimum of
  /// - epsilon: small constant added to each value to avoid division by zero (default: 0.01)
  static double minish(List<double> values, {double epsilon = 0.01}) {
    // Input non-negativity enforced in [smoothMean]
    return smoothMean(values, power: -1.0, epsilon: epsilon);
  }

  /// Returns a smooth maximum biased toward larger values using a generalized
  /// power mean (defaults to quadratic mean / RMS). Always bounded by the
  /// maximum of the input list.
  ///
  /// Parameters:
  /// - values: list of values to summarise
  /// - power: exponent to raise the values; >1 biases towards larger elements
  static double maxish(List<double> values, {double power = 5.0}) {
    assert(power >= 1.0, 'MathUtils.maxish expects power >= 1');
    // Input non-negativity enforced in [smoothMean]
    return smoothMean(values, power: power);
  }

  /// Generalised power mean ("smoothMean") that works for any non-zero power.
  /// Positive `power` biases towards larger values, negative towards smaller.
  /// A small `epsilon` is added to every value to avoid division-by-zero when
  /// power is negative, and subtracted back at the end so the result remains
  /// unbiased.
  ///
  /// - [values] List of input numbers (must not be empty)
  /// - [power]  Exponent of the mean; p = 1 → arithmetic, p = 2 → RMS,
  ///            p = −1 → harmonic, etc. (must not be 0)
  /// - [epsilon] Constant shift to each value (default 0.01)
  static double smoothMean(
    List<double> values, {
    double power = 1.0,
    double epsilon = 0.01,
  }) {
    if (values.isEmpty) return 0.0;
    if (values.length == 1) return values[0];

    assert(power != 0.0, 'power cannot be zero');
    assert(epsilon > 0, 'epsilon must be positive');
    assert(
        values.every((v) => v >= 0), 'smoothMean expects non-negative values');

    var sumPow = 0.0;
    for (final v in values) {
      sumPow += pow(v + epsilon, power).toDouble();
    }

    final meanPow = sumPow / values.length;
    final result = pow(meanPow, 1 / power).toDouble() - epsilon;
    return result;
  }

  /// Calculate Shannon entropy of a list of values using Laplace smoothing
  /// with squashing applied to normalize values before binning
  /// Returns a value between 0 (completely ordered) and 1 (maximum disorder)
  ///
  /// Parameters:
  /// - values: list of numeric values to calculate entropy for
  /// - h: half point for squashing (value where result = 0.5)
  /// - p: power parameter for squashing (higher = sharper transition)
  /// - bins: number of bins for discretization (default: 10)
  /// - alpha: Laplace smoothing factor (default: 0.1)
  static double calculateEntropy(
    List<double> values, {
    required double h,
    required double p,
    int bins = 10,
    double alpha = 0.1,
  }) {
    if (values.isEmpty) return 0.0;

    // Apply squashHalf to each value to normalize them to 0-1 range
    final processedValues =
        values.map((val) => squashHalf(val, p: p, h: h)).toList();

    // Fast path for constant values
    if (processedValues.every((val) => val == processedValues[0])) {
      return 0.0; // No entropy for constant values
    }

    // Create histogram with Laplace smoothing
    final counts =
        List<double>.filled(bins, alpha); // Start with alpha in each bin
    final totalSamples =
        processedValues.length + (alpha * bins); // Adjusted total count

    // Fill histogram
    for (final value in processedValues) {
      // Values are already in 0-1 range, just get bin index
      final binIndex = (value * bins).floor().clamp(0, bins - 1);
      counts[binIndex] += 1.0;
    }

    // Calculate entropy with smoothed probabilities
    var entropy = 0.0;
    final logBase = log(2.0); // For entropy in bits

    for (final count in counts) {
      final p = count / totalSamples;
      entropy -= p * (log(p) / logBase);
    }

    // Normalize to 0-1 range (max entropy for N bins is log2(N))
    return entropy / log(bins) * logBase;
  }
}
