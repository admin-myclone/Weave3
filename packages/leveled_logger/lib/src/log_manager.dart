import 'dart:async';

import 'package:leveled_logger/src/level.dart';
import 'package:leveled_logger/src/log_record.dart';
import 'package:leveled_logger/src/ring_buffer.dart';

/// Singleton responsible for global log coordination.
class LogManager {
  /// Singleton instance
  static late final LogManager instance;

  /// Initialize the singleton instance of the LogManager
  static void init() {
    instance = LogManager._();
  }

  /// Private constructor
  LogManager._();

  /// Map of logger name to log level
  final Map<String, LogLevel> _levels = {};

  /// Map of logger name to logger instance (cache)
  final Map<String, dynamic> _loggerInstances = {};

  /// Set of loggers that are silenced (won't emit any logs)
  final Set<String> _silencedLoggers = {};

  /// Central buffer which stores all emitted log records.
  final RingBuffer buffer = RingBuffer(1024);

  /// Get all logger names that have custom levels set
  Set<String> get loggers => _levels.keys.toSet();

  /// Check if a logger instance is cached
  bool hasLogger(String name) => _loggerInstances.containsKey(name);

  /// Register a logger instance in the cache
  void registerLogger(String name, dynamic logger) =>
      _loggerInstances[name] = logger;

  /// Get a logger instance from the cache
  dynamic getLogger(String name) => _loggerInstances[name];

  /// Stream controller for log index events
  final StreamController<int> _logIndexController =
      StreamController.broadcast();

  /// Stream of log indices that were added to the buffer
  Stream<int> get logIndexStream => _logIndexController.stream;

  /// Get the last N records from the buffer, or all if count is -1
  List<LogRecord> getLastRecords([int count = -1]) {
    if (count < 0) {
      return buffer.toList();
    }
    return buffer.last(count);
  }

  /// Get the level for a specific logger
  LogLevel levelFor(String logger) => _levels[logger] ?? LogLevel.info;

  /// Set the level for a specific logger
  void setLevel(String logger, LogLevel level) => _levels[logger] = level;

  /// Check if a logger is silenced
  bool isSilenced(String logger) => _silencedLoggers.contains(logger);

  /// Set silenced state for a logger
  /// If [silenced] is true, silences the logger (prevents any logs from being emitted)
  /// If [silenced] is false, unsilences the logger (restores normal logging)
  void silence(String logger, [bool silenced = true]) {
    if (silenced) {
      _silencedLoggers.add(logger);
    } else {
      _silencedLoggers.remove(logger);
    }
  }

  /// Get the set of silenced loggers
  Set<String> get silencedLoggers => Set.unmodifiable(_silencedLoggers);

  /// Emit a log record
  void emit(LogRecord record) {
    // Skip emission completely if logger is silenced
    if (isSilenced(record.logger)) {
      return;
    }

    // Buffer all logs and emit the index to stream
    final index = buffer.add(record);
    _logIndexController.add(index);
  }
}
