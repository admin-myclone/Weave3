import 'package:flutter/material.dart';
import 'package:leveled_logger/leveled_logger.dart';

/// Widget that displays a single log entry with expandable fields
class LogEntryItem extends StatelessWidget {
  /// The log record to display
  final LogRecord record;

  /// Whether the entry is expanded to show details
  final bool isExpanded;

  /// The background color for the header
  final Color cardColor;

  /// The text color
  final Color textColor;

  /// The highlight color for logger names
  final Color highlightColor;

  /// Function to get color for a specific log level
  final Color Function(LogLevel level) getColorForLevel;

  /// Callback when the user taps to expand/collapse
  final VoidCallback onTap;

  /// Whether to show the timestamp
  final bool showTimestamp;

  /// Creates a log entry item
  const LogEntryItem({
    super.key,
    required this.record,
    required this.isExpanded,
    required this.cardColor,
    required this.textColor,
    required this.highlightColor,
    required this.getColorForLevel,
    required this.onTap,
    this.showTimestamp = true,
  });

  // Fixed-width font family to use for all log text
  static const fixedWidthFont = 'Courier New';

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Log entry header
        GestureDetector(
          onTap: onTap,
          child: Container(
            color: const Color(0xFF01203A), // Same as main console
            child: Row(
              children: [
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      children: [
                        // Logger name first
                        TextSpan(
                          text: '[${Logger(record.logger).shortName}] ',
                          style: TextStyle(
                            color: highlightColor,
                            fontFamily: fixedWidthFont,
                            fontSize: 12,
                          ),
                        ),
                        // Level second
                        TextSpan(
                          text:
                              '[${record.level.label[0]}] ', // Just first letter of level
                          style: TextStyle(
                            color: getColorForLevel(record.level),
                            fontFamily: fixedWidthFont,
                            fontSize: 12,
                          ),
                        ),
                        // Timestamp third (if enabled)
                        if (showTimestamp)
                          TextSpan(
                            text:
                                '[${record.time.toIso8601String().substring(11, 23)}] ',
                            style: TextStyle(
                              color: textColor,
                              fontFamily: fixedWidthFont,
                              fontSize: 12,
                            ),
                          ),
                        // Message with fields directly inline (like ConsoleSink)
                        TextSpan(
                          text: record.message +
                              (record.fields.isNotEmpty
                                  ? ' ${record.fields}'
                                  : ''),
                          style: TextStyle(
                            color: textColor,
                            fontFamily: fixedWidthFont,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Divider(
          height: 1,
          color: const Color(0xFF01203A).withValues(alpha: 0.7),
        ),
      ],
    );
  }
}
