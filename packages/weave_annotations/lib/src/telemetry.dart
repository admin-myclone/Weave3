/// Annotation for collecting method execution time telemetry.
///
/// Use this annotation on methods to automatically generate code that collects
/// and records their execution time using [TelemetryData]. The measurement tag
/// will be automatically generated as 'classname.methodname'.
class Telemetry {
  /// Creates a new [Telemetry] annotation
  const Telemetry();
}

/// A constant [Telemetry] instance that can be used in decorator syntax.
const telemetry = Telemetry();
