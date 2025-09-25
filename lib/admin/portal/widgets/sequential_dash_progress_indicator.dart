import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:weave3/admin/portal/widgets/operation_progress_indicator.dart';

/// A minimalist sequential dash progress indicator.
/// Shows a series of dashes that light up in sequence as progress occurs.
class SequentialDashProgressIndicator extends ConsumerStatefulWidget {
  const SequentialDashProgressIndicator({
    super.key,
    this.height = 1.0,
    this.dashCount = 36,
    this.dashWidth = 8.0,
    this.dashSpacing = 4.0,
    this.color = Colors.blue,
    this.animationDuration = const Duration(milliseconds: 1500),
  });

  final double height;
  final int dashCount;
  final double dashWidth;
  final double dashSpacing;
  final Color color;
  final Duration animationDuration;

  @override
  ConsumerState<SequentialDashProgressIndicator> createState() =>
      _SequentialDashProgressIndicatorState();
}

class _SequentialDashProgressIndicatorState
    extends ConsumerState<SequentialDashProgressIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    )..repeat();
  }

  @override
  void didUpdateWidget(covariant SequentialDashProgressIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.animationDuration != widget.animationDuration) {
      _controller.duration = widget.animationDuration;
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Watch for active operations
    final operations = ref.watch(activeOperationsProvider);
    final isActive = operations.isNotEmpty;

    return SizedBox(
      height: widget.height,
      width: double.infinity,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return CustomPaint(
            size: Size.infinite,
            painter: _SequentialDashPainter(
              progress: _controller.value,
              color: widget.color,
              dashCount: widget.dashCount,
              dashWidth: widget.dashWidth,
              dashSpacing: widget.dashSpacing,
              operationCount: operations.length,
              isActive: isActive,
            ),
          );
        },
      ),
    );
  }
}

class _SequentialDashPainter extends CustomPainter {
  _SequentialDashPainter({
    required this.progress,
    required this.color,
    required this.dashCount,
    required this.dashWidth,
    required this.dashSpacing,
    required this.operationCount,
    this.isActive = false,
  });

  final double progress;
  final Color color;
  final int dashCount;
  final double dashWidth;
  final double dashSpacing;
  final int operationCount;
  final bool isActive;

  @override
  void paint(Canvas canvas, Size size) {
    final height = size.height;
    final width = size.width;

    // Calculate spacing for dashes
    final totalDashCount = dashCount;
    final dashWidthPx = dashWidth;
    final dashSpacingPx = dashSpacing;
    final totalDashWidth =
        (dashWidthPx + dashSpacingPx) * totalDashCount - dashSpacingPx;

    // Scale to fit if needed
    final scale = width / totalDashWidth > 1.0 ? 1.0 : width / totalDashWidth;
    final scaledDashWidth = dashWidthPx * scale;
    final scaledSpacing = dashSpacingPx * scale;

    // Draw dashed background
    final inactivePaint = Paint()
      ..color = color.withValues(alpha: isActive ? 0.2 : 0.08)
      ..strokeWidth = height
      ..strokeCap = StrokeCap.butt;

    // Draw the dashed background
    for (var i = 0; i < totalDashCount; i++) {
      final dashLeft = i * (scaledDashWidth + scaledSpacing);
      final dashRight = dashLeft + scaledDashWidth;

      // Draw inactive dash
      canvas.drawLine(
        Offset(dashLeft, height / 2),
        Offset(dashRight, height / 2),
        inactivePaint,
      );
    }

    // If no operations are running, we're done
    if (operationCount <= 0) return;

    // Active dash paint
    final activePaint = Paint()
      ..color = color // Full opacity
      ..strokeWidth = height
      ..strokeCap = StrokeCap.butt;

    // Draw moving dashes (2 per operation) on top of the dashed background
    for (var op = 0; op < operationCount; op++) {
      // Offset the animation for each operation
      final basePhase = op / operationCount * 0.5;

      // Draw two moving highlights per operation (moving in opposite directions)
      _drawMovingHighlight(canvas, size, progress, basePhase, true, activePaint,
          scaledDashWidth, scaledSpacing, totalDashCount);
      _drawMovingHighlight(canvas, size, progress, basePhase + 0.25, false,
          activePaint, scaledDashWidth, scaledSpacing, totalDashCount);
    }
  }

  // Draw a moving highlight over dashes
  void _drawMovingHighlight(
      Canvas canvas,
      Size size,
      double progress,
      double basePhase,
      bool leftToRight,
      Paint paint,
      double dashWidth,
      double dashSpacing,
      int dashCount) {
    // Calculate position based on animation progress
    final p = (progress + basePhase) % 1.0;

    // For more visible movement, highlight multiple consecutive dashes
    // Always highlight 2 consecutive dashes
    const highlightCount = 2;

    // Calculate a smooth progression for the dash highlighting
    final effectiveDashCount = dashCount;
    final startIndex = (p * effectiveDashCount).floor();

    // Highlight consecutive dashes
    for (var i = 0; i < highlightCount; i++) {
      final dashIndex = leftToRight
          ? (startIndex + i) % dashCount
          : (dashCount - 1 - (startIndex + i) % dashCount);

      // Ensure index is within bounds
      if (dashIndex >= 0 && dashIndex < dashCount) {
        // Calculate the position of this dash
        final dashLeft = dashIndex * (dashWidth + dashSpacing);
        final dashRight = dashLeft + dashWidth;

        // Draw the highlighted dash with full intensity
        canvas.drawLine(
          Offset(dashLeft, size.height / 2),
          Offset(dashRight, size.height / 2),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _SequentialDashPainter old) =>
      progress != old.progress || operationCount != old.operationCount;
}
