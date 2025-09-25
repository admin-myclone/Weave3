import 'dart:collection';
import 'dart:convert';

import 'package:leveled_logger/src/log_record.dart';

/// Simple fixed-size FIFO ring buffer for [LogRecord]s.
class RingBuffer {
  RingBuffer(this.size) : assert(size > 0, 'RingBuffer size must be positive');

  final int size;
  final ListQueue<LogRecord> _queue = ListQueue();

  /// Add a record to the buffer, returning its index
  int add(LogRecord record) {
    if (_queue.length == size) _queue.removeFirst();
    _queue.addLast(record);
    return _queue.length - 1; // Return index where record was inserted
  }

  /// Get a record at a specific index, or null if index is out of bounds
  LogRecord? get(int index) {
    if (index < 0 || index >= _queue.length) return null;
    return _queue.elementAt(index);
  }
  
  /// Operator to access records by index
  LogRecord operator [](int index) {
    final record = get(index);
    if (record == null) {
      throw IndexError.withLength(index, _queue.length, indexable: this, name: 'index', message: 'Record index out of range');
    }
    return record;
  }
  
  /// Get the last N records
  List<LogRecord> last(int n) {
    if (n <= 0) return [];
    if (n >= _queue.length) return toList();
    
    return List<LogRecord>.from(
      _queue.skip(_queue.length - n)
    );
  }

  /// Convert buffer contents to a list
  List<LogRecord> toList() => List<LogRecord>.from(_queue);

  /// Convert buffer contents to an unmodifiable list
  List<LogRecord> dump() => List.unmodifiable(_queue);

  /// Convert buffer contents to a JSON string with one record per line
  String toJsonLines() => dump().map((e) => jsonEncode(e.toJson())).join('\n');

  /// Clear the buffer
  void clear() => _queue.clear();
}
