import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:pretty_logger/pretty_logger.dart';
import 'package:rxdart/rxdart.dart';

class LogHandler {
  static const int _maxRecordsStoredOnApp = 4000;
  static final BehaviorSubject<List<LogEvent>> _logRecords =
      BehaviorSubject<List<LogEvent>>.seeded([]);
  static Stream<List<LogEvent>> get logRecordsStream => _logRecords.stream;

  static void init() {
    log.level = Level.info;
    Logger.addLogListener(_handleLog);
    log.info('weave, debugMode: $kDebugMode, logLevel: ${log.level}');
  }

  static void dispose() => Logger.removeLogListener(_handleLog);

  static void _handleLog(LogEvent record) {
    final newRecords = List<LogEvent>.from(_logRecords.value);
    final prevRecordIdx = newRecords.lastIndexWhere(
      (LogEvent l) => l.time.isBefore(record.time),
    );
    newRecords.insert(prevRecordIdx + 1, record);
    if (newRecords.length > _maxRecordsStoredOnApp) {
      newRecords.removeAt(0);
    }
    _logRecords.add(newRecords);
  }

  static String formatLogRecord(
    LogEvent record, {
    bool withDate = true,
  }) {
    final lines = log.printer.getPrinter.log(record).join('\n');
    final dateTime = DateFormat('HH:mm:ss.SS').format(record.time);
    final datePrefix = withDate ? DateFormat.yMd().format(record.time) : '';
    return '[${record.level.name.toUpperCase()}]  |  $datePrefix  |  $dateTime  ->  $lines';
  }
}
