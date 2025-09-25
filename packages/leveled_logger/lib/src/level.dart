/// Defines the available log levels ordered by importance / severity.
///
/// The [priority] getter can be used for fast numeric comparison instead of a
/// switch statement.
///
/// ```dart
/// if (record.level.priority >= LogLevel.error.priority) {
///   // handle error / fatal
/// }
/// ```
///
/// Inspired by Uber's zap and Go's log/slog.
///
enum LogLevel {
  trace,
  debug,
  info,
  warn,
  error,
  fatal,
}

/// Extension exposing helper utilities for [LogLevel].
extension LogLevelX on LogLevel {
  /// Numeric importance of the level (lower is less important).
  int get priority => index;

  /// Upper-cased short string.
  String get label => name.toUpperCase();

  /// First letter of the label.
  String get shortLabel => label[0];
}
