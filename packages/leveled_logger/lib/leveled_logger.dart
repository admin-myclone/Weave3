import 'package:leveled_logger/leveled_logger.dart';

export 'src/level.dart';
export 'src/log_manager.dart';
export 'src/log_record.dart';
export 'src/logger.dart';
export 'src/ring_buffer.dart';
export 'src/sinks/console_sink.dart';

class LeveledLogger {
  static void init() {
    LogManager.init();
    Logger.init();
  }
}
