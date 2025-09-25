import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// A peher is a 3-hour interval beginning at midnight.
/// It is a traditional Hindu concept used in astrology and calendar systems.
/// Each peher is named after a specific deity or concept.
extension PeherExt on DateTime {
  static const int perDay = 8;
  static late final Duration _duration;

  /// The duration of a peher.
  static Duration get duration => _duration;

  /// Initializes the peher count and duration.
  static void setDuration({Duration duration = const Duration(hours: 3)}) {
    _duration = duration;
  }

  /// Returns the start of the day in which this DateTime falls.
  DateTime get dayStart {
    final midnight = DateTime(year, month, day);
    final msSinceMidnight = difference(midnight).inMilliseconds;
    final d = (_duration * perDay).inMilliseconds;
    final startMs = (msSinceMidnight ~/ d) * d;
    return midnight.add(Duration(milliseconds: startMs));
  }

  /// Derives the peher index from this DateTime.
  /// Each peher is a 3-hour interval beginning at midnight.
  int get peherIndex {
    final ms = difference(dayStart).inMilliseconds;
    final d = _duration.inMilliseconds;
    return (ms ~/ d) + 1;
  }

  /// Returns the start time of the peher in which this DateTime falls.
  DateTime get peherStart => dayStart.add(_duration * (peherIndex - 1));

  /// Returns the end time of the prahar (which is 3 hours after the start).
  DateTime get peherEnd => peherStart.add(_duration);

  /// Returns the peher in which this DateTime falls.
  DateTime get peher => peherStart;

  /// Returns the next peher.
  DateTime get nextPeher => peherStart.add(_duration);

  /// Returns the previous peher.
  DateTime get prevPeher => peherStart.subtract(_duration);

  /// Returns the difference in pehers between this and another DateTime.
  int diffPeher(DateTime other) {
    final diff = difference(other).inMilliseconds;
    final d = _duration.inMilliseconds;
    return diff ~/ d;
  }

  /// Returns the DateTime that is the given number of pehers after this DateTime.
  DateTime addPeher(int pehers) => peherStart.add(_duration * pehers);

  /// Returns the color associated with this peher.
  Color get color {
    final effectiveIndex = ((peherIndex - 1) % 8) + 1;
    switch (effectiveIndex) {
      case 1:
        return Colors.black; // Midnight
      case 2:
        return Colors.deepPurple; // Pre-dawn
      case 3:
        return Colors.deepOrange; // Early Morning
      case 4:
        return Colors.orange.shade800; // Late Morning
      case 5:
        return Colors.amber.shade900; // Afternoon
      case 6:
        return Colors.blue.shade800; // Late Afternoon
      case 7:
        return Colors.red.shade800; // Evening
      case 8:
        return Colors.indigo; // Night
      default:
        return Colors.grey;
    }
  }

  String get subtitle {
    final dateFormat = DateFormat('dd MMM yyyy');
    final timeFormat = DateFormat('HH:mm:ss');
    final dateStr = dateFormat.format(this);
    final startStr = timeFormat.format(peherStart);
    final endStr = timeFormat.format(peherEnd);
    return '[$dateStr / $peherIndex] {$startStr - $endStr}';
  }
}
