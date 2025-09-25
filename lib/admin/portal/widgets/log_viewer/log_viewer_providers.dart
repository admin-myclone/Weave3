import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:leveled_logger/leveled_logger.dart';

/// Provider family for getting a log level's display color
/// Usage: ref.watch(logLevelColorProvider(LogLevel.info))
final logLevelColorProvider = Provider.family<Color, LogLevel>((ref, level) {
  switch (level) {
    case LogLevel.trace:
      return Colors.grey;
    case LogLevel.debug:
      return Colors.cyan;
    case LogLevel.info:
      return Colors.green;
    case LogLevel.warn:
      return Colors.orange;
    case LogLevel.error:
      return Colors.red;
    case LogLevel.fatal:
      return Colors.purple;
  }
});
