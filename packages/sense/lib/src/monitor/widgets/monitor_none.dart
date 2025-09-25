import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// A widget that displays when no monitor is active.
class MonitorNone extends ConsumerWidget {
  /// Creates a new monitor none widget.
  const MonitorNone({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return const Center(
      child: SizedBox(
        width: 32,
        height: 32,
        // Maybe add a placeholder icon or text here if needed?
        child: Icon(Icons.pause_circle_outline), // Example placeholder
      ),
    );
  }
}
