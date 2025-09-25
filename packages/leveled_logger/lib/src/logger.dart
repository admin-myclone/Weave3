import 'package:leveled_logger/src/level.dart';
import 'package:leveled_logger/src/log_manager.dart';
import 'package:leveled_logger/src/log_record.dart';

/// Retrieves a named [Logger] instance. Creation is cheap; instances are
/// cached per name.
class Logger {
  /// Singleton instance of the default logger
  static late final Logger instance;

  /// Initialize the singleton instance of the Logger
  static void init() {
    instance = Logger('Default');
  }

  factory Logger([String name = 'Default']) {
    // Use LogManager as the single source of truth
    final logManager = LogManager.instance;

    // Get or create logger instance from LogManager
    if (!logManager.hasLogger(name)) {
      // For new loggers, set default level if not already set
      if (!logManager.loggers.contains(name)) {
        logManager.setLevel(name, LogLevel.info);
      }
      // Register the new logger instance
      logManager.registerLogger(name, Logger._(name));
    }

    return logManager.getLogger(name);
  }

  /// Private constructor
  Logger._(this._name);

  /// Logger name
  final String _name;
  String get name => _name;

  /// Get a 2-letter abbreviation of the logger name
  /// For example, "PositionManager" becomes "PM", "Tweaks" becomes "TW"
  String get shortName {
    final loggerName = _name;
    if (loggerName.isEmpty) return '';

    // Extract all uppercase letters
    final upperCases =
        RegExp(r'[A-Z]').allMatches(loggerName).map((m) => m.group(0)).join();

    // If we have at least 2 uppercase letters, use the first 2
    if (upperCases.length >= 2) {
      return upperCases.substring(0, 2);
    }
    // If we have 1 uppercase letter and the name is long enough
    else if (upperCases.length == 1 && loggerName.length >= 2) {
      // Find first non-uppercase letter after the uppercase one
      final upperIndex = loggerName.indexOf(upperCases[0]);
      if (upperIndex < loggerName.length - 1) {
        return upperCases + loggerName[upperIndex + 1];
      }
    }

    // Otherwise use first 2 letters (or pad if needed)
    if (loggerName.length >= 2) {
      return loggerName.substring(0, 2).toUpperCase();
    } else {
      // Handle single-letter names by duplicating
      return (loggerName + loggerName).toUpperCase();
    }
  }

  /// Current log level
  LogLevel get level => LogManager.instance.levelFor(_name);
  set level(LogLevel l) => LogManager.instance.setLevel(_name, l);

  /// Stream of log indices that have been added to the buffer
  Stream<int> get logIndexStream => LogManager.instance.logIndexStream;

  /// Emit a log record
  void _log(LogLevel lvl, String msg,
      [Map<String, Object?> fields = const {}]) {
    if (lvl.priority < level.priority) return;
    final rec = LogRecord(name, lvl, msg, fields);
    LogManager.instance.emit(rec);
  }

  /// Emit a trace log
  void trace(String msg, [Map<String, Object?> fields = const {}]) =>
      _log(LogLevel.trace, msg, fields);

  /// Emit a debug log
  void debug(String msg, [Map<String, Object?> fields = const {}]) =>
      _log(LogLevel.debug, msg, fields);

  /// Emit an info log
  void info(String msg, [Map<String, Object?> fields = const {}]) =>
      _log(LogLevel.info, msg, fields);

  /// Emit a warning log
  void warn(String msg, [Map<String, Object?> fields = const {}]) =>
      _log(LogLevel.warn, msg, fields);

  /// Emit an error log
  void error(String msg, [Map<String, Object?> fields = const {}]) =>
      _log(LogLevel.error, msg, fields);

  /// Emit a fatal log
  void fatal(String msg, [Map<String, Object?> fields = const {}]) =>
      _log(LogLevel.fatal, msg, fields);
}
