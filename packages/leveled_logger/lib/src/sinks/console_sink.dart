import 'dart:convert';
import 'dart:developer' as developer;
import 'package:leveled_logger/src/level.dart';
import 'package:leveled_logger/src/log_manager.dart';
import 'package:leveled_logger/src/log_record.dart';

/// Very small pretty-printer console sink.
class ConsoleSink {
  /// Optional pretty JSON encoder used only when printing entire records.
  final JsonEncoder prettyEncoder = const JsonEncoder.withIndent(' ');

  /// Create and register this sink with LogManager
  ConsoleSink() {
    // Subscribe to log index stream
    final logManager = LogManager.instance;
    logManager.logIndexStream.listen((index) {
      final record = logManager.buffer[index];
      call(record);
    });
  }

  /// Process a log record for console output
  void call(LogRecord record) {
    final color = {
      LogLevel.trace: '\x1B[90m', // grey
      LogLevel.debug: '\x1B[36m', // cyan
      LogLevel.info: '\x1B[32m', // green
      LogLevel.warn: '\x1B[33m', // yellow
      LogLevel.error: '\x1B[31m', // red
      LogLevel.fatal: '\x1B[35m', // magenta
    }[record.level]!;

    // Convert to dart:developer log level (0-2000)
    final devLevel = _convertToDeveloperLevel(record.level);

    // Format fields if present
    var fieldsStr = '';
    if (record.fields.isNotEmpty) {
      fieldsStr = ' ${record.fields}';
    }

    // Format message with color for console output
    final formattedMsg =
        '$color[${record.level.label[0]}] ${record.message}$fieldsStr\x1B[0m';

    // Use developer.log for better cross-platform support
    developer.log(
      formattedMsg,
      time: record.time,
      name: record.loggerInstance.shortName,
      level: devLevel,
    );
  }

  /// Converts our LogLevel to dart:developer's numeric level format (0-2000).
  /// - 0: all, 2000: nothing
  /// - Maps our levels to reasonable spread across this range
  int _convertToDeveloperLevel(LogLevel level) {
    switch (level) {
      case LogLevel.trace:
        return 300;
      case LogLevel.debug:
        return 500;
      case LogLevel.info:
        return 800;
      case LogLevel.warn:
        return 1200;
      case LogLevel.error:
        return 1600;
      case LogLevel.fatal:
        return 1900;
    }
  }
}
