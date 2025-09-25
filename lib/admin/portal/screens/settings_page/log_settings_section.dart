import 'package:flutter/material.dart';
import 'package:leveled_logger/leveled_logger.dart';
import 'package:weave3/admin/portal/widgets/log_viewer/log_level_badge.dart';
import 'package:weave3/config/tweaks.dart';

/// A section for the settings page that allows management of logger levels
/// with persistence between app restarts
class LogSettingsSection extends StatefulWidget {
  /// Creates a log settings section
  const LogSettingsSection({super.key});

  @override
  State<LogSettingsSection> createState() => _LogSettingsSectionState();
}

class _LogSettingsSectionState extends State<LogSettingsSection> {
  // Text filter for logger search
  final TextEditingController _filterController = TextEditingController();
  String _filterText = '';

  @override
  void initState() {
    super.initState();
    _filterController.addListener(_onFilterChanged);
  }

  @override
  void dispose() {
    _filterController.removeListener(_onFilterChanged);
    _filterController.dispose();
    super.dispose();
  }

  void _onFilterChanged() {
    setState(() {
      _filterText = _filterController.text.toLowerCase();
    });
  }

  /// Set the level for a specific logger
  void _setLoggerLevel(String logger, LogLevel level) {
    setState(() {
      // Use TweakSystem to ensure setting is persisted
      Tweaks.instance.setLoggerLevel(logger, level);
    });
  }

  @override
  Widget build(BuildContext context) {

    // Get loggers directly from Tweaks and filter by search text
    final filteredLoggers = Tweaks.instance.availableLoggers
        .where((logger) => logger.toLowerCase().contains(_filterText))
        .toList()
      ..sort(); // Sort alphabetically

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Logger search field
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: TextField(
            controller: _filterController,
            decoration: const InputDecoration(
              labelText: 'Search Loggers',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
          ),
        ),

        const SizedBox(height: 8),

        // Logger list
        if (filteredLoggers.isEmpty)
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text('No loggers found',
                style: TextStyle(fontStyle: FontStyle.italic)),
          )
        else
          ...filteredLoggers.map((logger) {
            // Get logger data from Tweaks system
            final level = Tweaks.instance.getLoggerLevel(logger);

            // Special case for default logger
            final isDefaultLogger = logger == 'Default';
            final displayLevel = level; // We don't need special handling now

            return ListTile(
              title: Text(
                logger,
                overflow: TextOverflow.ellipsis,
                style: isDefaultLogger
                    ? const TextStyle(fontWeight: FontWeight.bold)
                    : null,
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Level badge with popup menu
                  LogLevelBadge(
                    level: displayLevel,
                    onLevelChanged: (newLevel) {
                      // Use the same mechanism for all loggers
                      _setLoggerLevel(logger, newLevel);
                      // No need to call _saveLoggerSettings() as it's handled by Tweaks
                    },
                  ),
                  // Direct silence button with toggle behavior
                  IconButton(
                    icon: Tweaks.instance.isLoggerSilenced(logger)
                        ? const Icon(Icons.volume_off, color: Colors.red)
                        : const Icon(Icons.volume_up, color: Colors.blue),
                    tooltip: Tweaks.instance.isLoggerSilenced(logger)
                        ? 'Unsilence'
                        : 'Silence',
                    onPressed: () {
                      setState(() {
                        // Toggle silenced state using TweakSystem for persistence
                        Tweaks.instance.setSilenced(
                            logger, !Tweaks.instance.isLoggerSilenced(logger));
                      });
                    },
                  ),
                ],
              ),
            );
          }),
      ],
    );
  }
}
