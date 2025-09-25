import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weave3/admin/portal/widgets/quake_console/quake_console_providers.dart';

/// A draggable console panel that slides down from the top of the screen,
/// similar to the Quake terminal
class QuakeConsole extends ConsumerWidget {
  /// The child widget to display inside the console
  final Widget child;

  /// Creates a Quake-style console
  const QuakeConsole({super.key, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.watch(quakeConsoleControllerProvider);
    final screenHeight = MediaQuery.of(context).size.height;
    final consoleHeight = screenHeight * 0.69;
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: AnimatedBuilder(
        animation: controller.animation,
        builder: (context, child) {
          final height =
              MediaQuery.of(context).size.height * 0.7 * controller.value;

          // When closed, render nothing to avoid hit testing
          if (height < 1) return const SizedBox.shrink();
          return SizedBox(height: height, child: child);
        },
        child: Container(
          // Fill the available space from parent Positioned widget
          color: const Color(0xFF01203A).withValues(alpha: 0.98),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onVerticalDragStart: (_) => controller.stopAnimation(),
            onVerticalDragUpdate: (details) {
              // Invert delta.dy because downward motion should increase value.
              final newValue =
                  controller.value + (details.delta.dy / consoleHeight);
              controller.updatePosition(newValue);
            },
            onVerticalDragEnd: (details) {
              final velocity = details.velocity.pixelsPerSecond.dy;

              // Fast fling decides immediately
              if (velocity.abs() > 600) {
                controller.animateTo(velocity < 0 ? 0.0 : 1.0);
                return;
              }

              // Otherwise decide based on where the panel currently is.
              final progress = controller.value;
              if (progress < 0.25) {
                controller.animateTo(0.0); // snap closed
              } else if (progress < 0.75) {
                controller.animateTo(0.5); // half-open
              } else {
                controller.animateTo(1.0); // fully open
              }
            },
            child: child,
          ),
        ),
      ),
    );
  }
}
