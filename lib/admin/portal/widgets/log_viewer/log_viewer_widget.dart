import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:leveled_logger/leveled_logger.dart';
import 'package:weave3/admin/portal/widgets/log_viewer/log_entry_item.dart';
import 'package:weave3/admin/portal/widgets/log_viewer/log_level_badge.dart';
import 'package:weave3/admin/portal/widgets/log_viewer/log_viewer_providers.dart';

/// A widget that displays logs from the LogManager and allows changing log levels.
class LogViewerWidget extends ConsumerStatefulWidget {
  /// Creates a log viewer widget.
  const LogViewerWidget({super.key});

  @override
  ConsumerState<LogViewerWidget> createState() => _LogViewerWidgetState();
}

class _LogViewerWidgetState extends ConsumerState<LogViewerWidget> {
  final _logManager = LogManager.instance;
  // Using ListView.builder so we can efficiently display any number of logs

  // Logs and loggers
  List<LogRecord> _logs = [];
  Set<String> _loggers = {};
  late StreamSubscription<int> _logIndexSubscription;

  // Control whether to show timestamps
  bool _showTimestamps = false;

  // Track if we're currently at the bottom of the scroll view
  bool _isAtBottom = true;

  // Scroll controller for auto-scrolling to bottom
  final ScrollController _scrollController = ScrollController();

  /// Initial level for filtering (defaults to TRACE)
  LogLevel _currentLevel = LogLevel.trace;

  /// Handle level change from badge
  void _onLevelChanged(LogLevel newLevel) {
    setState(() {
      _currentLevel = newLevel;
      _filterLogs();
    });
  }

  /// Apply current filter settings to logs
  void _filterLogs() {
    // Clear existing logs
    _logs.clear();

    // Reload logs from buffer, filtering by the current level
    final allLogs = _logManager.buffer.toList();

    // Standard filtering - logs at or above this level
    _logs = allLogs
        .where((record) => record.level.priority >= _currentLevel.priority)
        .toList();

    // Also update loggers set
    _loggers = _logs.map((record) => record.logger).toSet();
  }

  /// Immediately jumps to the bottom of the log list
  void _jumpToBottom() {
    // Use a small delay to ensure the list has been built
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 50),
          curve: Curves.easeOut,
        );
      }
    });
  }

  /// Updates the scroll position status - if we're at bottom or not
  void _updateScrollPosition() {
    if (!_scrollController.hasClients) return;

    // Check if we're within 20 pixels of the bottom
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    final atBottom = (maxScroll - currentScroll) < 20;

    if (atBottom != _isAtBottom) {
      setState(() {
        _isAtBottom = atBottom;
      });
    }
  }

  @override
  void initState() {
    super.initState();

    // Initial data load
    _updateLogs();

    // Listen for scroll position changes to track if we're at the bottom
    _scrollController.addListener(_updateScrollPosition);

    // Subscribe to log events
    _logIndexSubscription = _logManager.logIndexStream.listen((index) {
      if (mounted) {
        final record = _logManager.buffer[index];

        // Check if the log passes our current filter
        final passesFilter = record.level.priority >= _currentLevel.priority;

        if (passesFilter) {
          setState(() {
            // Add record if it passes our filter
            _logs.add(record);
            _loggers.add(record.logger);
          });
        } else {
          // Always add the logger name for filter UI, even if the log doesn't pass filter
          setState(() {
            _loggers.add(record.logger);
          });
        }
        // Auto-scrolling disabled to prevent interfering with user viewing experience
      }
    });
  }

  @override
  void dispose() {
    _logIndexSubscription.cancel();
    _scrollController.removeListener(_updateScrollPosition);
    _scrollController.dispose();
    super.dispose();
  }

  void _updateLogs() {
    if (!mounted) return;

    // Extract unique logger names for the filter UI before filtering
    final allLogs = _logManager.buffer.toList();
    final allLoggers = allLogs.map((record) => record.logger).toSet();

    // Add logger names from level overrides that might not be in logs yet
    for (final logger in _logManager.loggers) {
      allLoggers.add(logger);
    }

    setState(() {
      // Store all loggers
      _loggers = allLoggers;

      // Apply filtering according to current settings
      _filterLogs();
    });
  }

  // Clear all logs
  void _clearLogs() {
    setState(() {
      _logs.clear();
    });
  }

  // Toggle timestamps visibility
  void _toggleTimestamps() {
    setState(() {
      _showTimestamps = !_showTimestamps;
    });
  }

  // Get color for a log level using provider
  Color _getColorForLevel(LogLevel level) {
    return ref.read(logLevelColorProvider(level));
  }

  @override
  Widget build(BuildContext context) {
    // Use the same color as the main console
    const textColor = Colors.white70;
    const mainConsoleColor = Color(0xFF01203A);
    return Scaffold(
      appBar: PreferredSize(
        // Make the AppBar thinner
        preferredSize: const Size.fromHeight(40),
        child: AppBar(
          backgroundColor: const Color(0xFF01203A).withValues(alpha: 0.92),
          elevation: 1, // Subtle elevation
          shadowColor: Colors.black38,
          titleSpacing: 8, // Reduce horizontal padding
          toolbarHeight: 40, // Thinner toolbar
          title: LogLevelBadge(
            level: _currentLevel,
            onLevelChanged: _onLevelChanged,
          ),
          actions: [
            // Timestamp toggle
            IconButton(
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
              icon: Icon(
                _showTimestamps
                    ? Icons.access_time
                    : Icons.access_time_outlined,
                size: 20,
              ),
              onPressed: _toggleTimestamps,
              tooltip: _showTimestamps ? 'Hide timestamps' : 'Show timestamps',
            ),
            // Clear logs button
            IconButton(
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
              icon: const Icon(Icons.delete_outline, size: 20),
              onPressed: _clearLogs,
              tooltip: 'Clear logs',
            ),
            // Filter mode toggle integrated into the log level badge
            // Refresh button
            IconButton(
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
              icon: const Icon(Icons.refresh, size: 20),
              onPressed: _updateLogs,
              tooltip: 'Refresh logs',
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            // Fill all available space with no padding
            width: double.infinity,
            height: double.infinity,
            color: const Color(0xFF01203A),
            child: _logs.isEmpty
                ? const Center(
                    child: Text(
                      'No logs yet',
                      style: TextStyle(
                        color: Colors.white30,
                        letterSpacing: 0.3,
                        height: 1.4,
                        fontSize: 14,
                      ),
                    ),
                  )
                : NotificationListener<ScrollNotification>(
                    onNotification: (notification) {
                      // Track when user is actively scrolling
                      if (notification is ScrollStartNotification) {
                      } else if (notification is ScrollEndNotification) {}
                      return false; // Don't stop notification bubble
                    },
                    child: ListView.builder(
                      controller: _scrollController, // Add scroll controller
                      padding: EdgeInsets.zero, // Remove any padding
                      physics: const AlwaysScrollableScrollPhysics(),
                      itemCount: _logs.length,
                      itemBuilder: (context, index) {
                        final record = _logs[index];
                        return LogEntryItem(
                          record: record,
                          isExpanded:
                              false, // No longer used but kept for compatibility
                          cardColor: mainConsoleColor,
                          textColor: textColor,
                          highlightColor: Colors.amber,
                          showTimestamp: _showTimestamps,
                          getColorForLevel: _getColorForLevel,
                          onTap: () {}, // No action needed
                        );
                      },
                    ),
                  ),
          ),
          // Jump to bottom button - only visible when not at bottom
          if (!_isAtBottom && _logs.isNotEmpty)
            Positioned(
              right: 16,
              bottom: 16,
              child: FloatingActionButton.small(
                heroTag: 'jumpToBottom',
                backgroundColor: const Color(0xFF0A4F8D),
                onPressed: _jumpToBottom,
                tooltip: 'Jump to newest logs',
                child: const Icon(Icons.arrow_downward, size: 20),
              ),
            ),
        ],
      ),
      // Footer with log count and additional controls
      bottomNavigationBar: Container(
        height: 28,
        color: const Color(0xFF01203A).withValues(alpha: 0.92),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: [
            // Log count
            Text(
              '${_logs.length} logs',
              style: const TextStyle(
                color: Colors.white54,
                fontSize: 11,
                fontFamily: 'Courier New',
              ),
            ),
            const Spacer(),
            // Active loggers count
            Text(
              '${_loggers.length} loggers',
              style: const TextStyle(
                color: Colors.white54,
                fontSize: 11,
                fontFamily: 'Courier New',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
