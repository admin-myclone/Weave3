import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:leveled_logger/leveled_logger.dart';
import 'package:weave3/admin/portal/widgets/log_viewer/log_viewer_providers.dart';

/// A widget for displaying a log level in a tappable badge
/// that shows a popup menu for level selection
class LogLevelBadge extends ConsumerWidget {
  /// The current log level
  final LogLevel level;

  /// Callback when the level changes
  final ValueChanged<LogLevel> onLevelChanged;

  /// Background color for the menu
  /// If not provided, uses a consistent dark color
  final Color? menuBackgroundColor;

  /// Creates a log level badge
  const LogLevelBadge({
    super.key,
    required this.level,
    required this.onLevelChanged,
    this.menuBackgroundColor,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return InkWell(
      onTap: () => _showLevelMenu(context),
      borderRadius: BorderRadius.circular(4.0),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 8.0,
          vertical: 2.0,
        ),
        decoration: BoxDecoration(
          color: ref.read(logLevelColorProvider(level)).withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(4.0),
          border: Border.all(color: ref.read(logLevelColorProvider(level))),
        ),
        child: Text(
          level.name.toUpperCase(),
          style: TextStyle(
            color: ref.read(logLevelColorProvider(level)),
            fontSize: 10.0,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  /// Shows level selection menu
  void _showLevelMenu(BuildContext context) {
    // Get widget ref from context for provider access
    final containerRef = ProviderScope.containerOf(context);

    final button = context.findRenderObject() as RenderBox;
    final overlay = Overlay.of(context).context.findRenderObject() as RenderBox;
    final position = RelativeRect.fromRect(
      Rect.fromPoints(
        button.localToGlobal(Offset.zero, ancestor: overlay),
        button.localToGlobal(button.size.bottomRight(Offset.zero),
            ancestor: overlay),
      ),
      Offset.zero & overlay.size,
    );

    // Use consistent dark color if no background color provided
    final bgColor = menuBackgroundColor ?? const Color(0xFF1E1E1E);

    showMenu<LogLevel>(
      context: context,
      position: position,
      color: bgColor,
      items: LogLevel.values.map((level) {
        return PopupMenuItem<LogLevel>(
          value: level,
          child: Row(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: containerRef.read(logLevelColorProvider(level)),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                level.name.toUpperCase(),
                style: TextStyle(
                  color: containerRef.read(logLevelColorProvider(level)),
                  fontSize: 10.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    ).then((LogLevel? newLevel) {
      if (newLevel != null) {
        onLevelChanged(newLevel);
      }
    });
  }
}
