import 'package:leveled_logger/leveled_logger.dart';

/// Immutable structured log record.
class LogRecord {
  /// Unique identifier for this log record, useful for UI tracking
  final String id = DateTime.now().microsecondsSinceEpoch.toString();
  LogRecord(this.logger, this.level, this.message,
      [Map<String, Object?> fields = const {}])
      : time = DateTime.now(),
        fields = Map.unmodifiable(fields);

  final String logger;
  final LogLevel level;
  final String message;
  final DateTime time;
  final Map<String, Object?> fields;

  /// Logger instance
  Logger get loggerInstance => Logger(logger);

  Map<String, Object?> toJson() => {
        't': time.toIso8601String(),
        'lvl': level.name,
        'logger': logger,
        'msg': message,
        ...fields,
      };
}
