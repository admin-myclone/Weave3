# Leveled Logger

Lightweight, dependency-free logging inspired by Uber's zap.

* **Leveled** – trace < debug < info < warn < error < fatal
* **Structured** – key/value fields emitted as compact JSON
* **Named loggers** – change level per component at runtime
* **Central FIFO buffer** – retain recent high-severity records for crash reports
* **Pluggable sinks** – console, file, network, …

```dart
import 'package:leveled_logger/leveled_logger.dart';

void main() {
  final log = Logger('auth');
  log.info('user signed in', {'uid': 42});

  // Activate verbose mode for DB component
  final db = Logger('db')..level = LogLevel.debug;
  db.debug('sql exec', {'sql': 'SELECT * FROM foo', 'ms': 12});

  // Later at runtime
  Logger('auth').level = LogLevel.error;

  // Dump buffered WARN+ entries (attach to crash report)
  print(LogManager.instance.buffer.toJsonLines());
}
```

See `example/` for more details.
