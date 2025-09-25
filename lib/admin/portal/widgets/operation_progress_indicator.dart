// File rebuilt: OperationProgressIndicator implementation
// ---------------------------------------------
// A futuristic progress bar with electric dashes moving under a translucent ribbon
// that slightly flexes (wobbles) up/down, giving the illusion that the dashes
// push from behind a sheet of glass/cloth.

import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// ---------------------------------------------------------------------------
// STATE MANAGEMENT
// ---------------------------------------------------------------------------

/// Map of active operation IDs -> info used for animation properties.
final activeOperationsProvider = StateNotifierProvider<ActiveOperationsNotifier,
    Map<String, _OperationInfo>>((ref) => ActiveOperationsNotifier());

class _OperationInfo {
  _OperationInfo({
    required this.startTime,
    required this.segment,
    required this.color,
    required this.isCompleting,
    this.debounceTimer,
  });

  final DateTime startTime;
  final int segment; // deterministic ordering for consistent phase offsets
  final Color color;
  final bool isCompleting;
  final Timer? debounceTimer;
}

class ActiveOperationsNotifier
    extends StateNotifier<Map<String, _OperationInfo>> {
  ActiveOperationsNotifier() : super({});

  // Minimum time (ms) an operation should stay visible.
  static const _minDisplayMs = 800;

  // Dynamic palette that can be refreshed by any widget.
  static List<Color> _palette = [
    Colors.blue,
    Colors.purple,
    Colors.teal,
    Colors.indigo,
    Colors.cyan,
  ];

  static void setPalette(List<Color> newPalette) {
    if (newPalette.isNotEmpty) _palette = newPalette;
  }

  // Used to assign unique segment + color.
  int _nextIndex = 0;
  final _segmentById = <String, int>{};
  final _colorById = <String, Color>{};

  void startOperation(String id) {
    // Cancel any pending removal timer.
    state[id]?.debounceTimer?.cancel();

    final segment = _segmentById.putIfAbsent(id, () => _nextIndex);
    final baseColor = _palette[_nextIndex % _palette.length];
    final color = _colorById.putIfAbsent(id, () => _tweakColor(baseColor));
    _nextIndex++;

    state = {
      ...state,
      id: _OperationInfo(
        startTime: DateTime.now(),
        segment: segment,
        color: color,
        isCompleting: false,
      ),
    };
  }

  void completeOperation(String id) {
    final op = state[id];
    if (op == null) return;

    // Mark as completing
    final startedMs = DateTime.now().difference(op.startTime).inMilliseconds;
    final remaining = math.max(0, _minDisplayMs - startedMs);
    final t = Timer(Duration(milliseconds: remaining), () {
      final newState = Map<String, _OperationInfo>.from(state);
      newState.remove(id);
      state = newState;
      _segmentById.remove(id);
      _colorById.remove(id);
    });

    state = {
      ...state,
      id: _OperationInfo(
        startTime: op.startTime,
        segment: op.segment,
        color: op.color,
        isCompleting: true,
        debounceTimer: t,
      ),
    };
  }

  @override
  void dispose() {
    for (final op in state.values) {
      op.debounceTimer?.cancel();
    }
    super.dispose();
  }

  Color _tweakColor(Color base) {
    final hsv = HSVColor.fromColor(base);
    return hsv.withSaturation(1).withValue(1).toColor();
  }
}

// ---------------------------------------------------------------------------
// WIDGET
// ---------------------------------------------------------------------------
class OperationProgressIndicator extends ConsumerStatefulWidget {
  const OperationProgressIndicator({
    super.key,
    this.height = 3.0,
    this.color = Colors.blue,
    this.dotCount = 5,
    this.animationDuration = const Duration(milliseconds: 1400),
    this.wobbleAmplitude = 1.0,
  });

  final double height;
  final Color color;
  final int dotCount;
  final Duration animationDuration;
  final double wobbleAmplitude; // vertical wobble in px

  @override
  ConsumerState<OperationProgressIndicator> createState() =>
      _OperationProgressIndicatorState();
}

class _OperationProgressIndicatorState
    extends ConsumerState<OperationProgressIndicator>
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
  void didUpdateWidget(covariant OperationProgressIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.animationDuration != widget.animationDuration) {
      _controller.duration = widget.animationDuration;
      _controller.repeat();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final scheme = Theme.of(context).colorScheme;
    final base = scheme.primary;
    final palette = List<Color>.generate(5, (i) {
      final hsv = HSVColor.fromColor(base);
      return hsv
          .withHue((hsv.hue + i * 20) % 360)
          .withSaturation(0.75)
          .withValue(1)
          .toColor();
    });
    ActiveOperationsNotifier.setPalette(palette);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Palette is set in didChangeDependencies.

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final offsetY =
            widget.wobbleAmplitude * math.sin(_controller.value * 2 * math.pi);
        return Transform.translate(
          offset: Offset(0, offsetY),
          child: SizedBox(
            height: widget.height,
            width: double.infinity,
            child: CustomPaint(
              painter: _SlidingDashesPainter(
                progress: _controller.value,
                color: widget.color,
                activeOperations: ref.watch(activeOperationsProvider),
                dotCount: widget.dotCount,
              ),
            ),
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// PAINTER
// ---------------------------------------------------------------------------
class _SlidingDashesPainter extends CustomPainter {
  _SlidingDashesPainter({
    required this.progress,
    required this.color,
    required this.activeOperations,
    required this.dotCount,
  });

  final double progress;
  final Color color;
  final int dotCount;
  final Map<String, _OperationInfo> activeOperations;

  static const double _dashWidth = 5.0; // wider dashes that stand out
  static const double _dashHeight = 1.5; // thicker dashes
  static const double _trackHeight = 0.45;

  @override
  void paint(Canvas canvas, Size size) {
    if (activeOperations.isEmpty) return;

    final trackY = size.height / 2;

    // Order operations by their segment to keep phase stable.
    final ops = activeOperations.entries.toList()
      ..sort((a, b) => a.value.segment.compareTo(b.value.segment));

    final visible = ops.take(dotCount).toList();

    // Collect dash positions for bump drawing.
    final dashOffsets = <Offset>[];

    Offset startOffsetFor(int idx, double width, double basePhase) {
      final p = (progress + basePhase) % 1.0;
      final eased = _easeInOutCubic(p);
      return Offset(width - eased * width, trackY);
    }

    Offset completeOffsetFor(int idx, double width, double basePhase) {
      final p = (progress + basePhase + 0.15) % 1.0;
      final eased = _easeInOutCubic(p);
      return Offset(eased * width, trackY);
    }

    for (var i = 0; i < visible.length; i++) {
      final base = (i / visible.length) * 0.7;
      dashOffsets.add(startOffsetFor(i, size.width, base));
      dashOffsets.add(completeOffsetFor(i, size.width, base));
    }

    _drawRibbonWithBumps(canvas, size, trackY, dashOffsets);

    // Draw each dash with electric styling.
    for (var i = 0; i < visible.length; i++) {
      final base = (i / visible.length) * 0.7;
      final start = startOffsetFor(i, size.width, base);
      final end = completeOffsetFor(i, size.width, base);

      final opColor = visible[i].value.color;
      final themedColor = _blendWithRibbon(opColor);
      _paintDash(canvas, start, themedColor);
      _paintDash(canvas, end, themedColor);
    }
  }

  void _paintDash(Canvas canvas, Offset center, Color baseColor) {
    // Simplified dash implementation using line rather than RRect
    // for more distinct non-rounded appearance

    // Horizontal position with 1px vertical range for dash line
    final dashStart = Offset(center.dx - _dashWidth / 2, center.dy);
    final dashEnd = Offset(center.dx + _dashWidth / 2, center.dy);

    // Shadow beneath
    canvas.drawLine(
      dashStart.translate(0, 0.6),
      dashEnd.translate(0, 0.6),
      Paint()
        ..color = Colors.black.withValues(alpha: 90)
        ..strokeWidth = _dashHeight * 0.7
        ..strokeCap = StrokeCap.round
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.5),
    );

    // Core dash - brighter base
    canvas.drawLine(
      dashStart,
      dashEnd,
      Paint()
        ..color = Colors.white.withValues(alpha: 255)
        ..strokeWidth = _dashHeight
        ..strokeCap = StrokeCap.butt,
    );

    // Color overlay
    canvas.drawLine(
      dashStart,
      dashEnd,
      Paint()
        ..color = _intensifyColor(baseColor).withValues(alpha: 210)
        ..strokeWidth = _dashHeight
        ..strokeCap = StrokeCap.butt,
    );

    // Glow effect
    canvas.drawLine(
      dashStart,
      dashEnd,
      Paint()
        ..color = _intensifyColor(baseColor).withValues(alpha: 60)
        ..strokeWidth = _dashHeight * 1.5
        ..strokeCap = StrokeCap.butt
        ..maskFilter = const MaskFilter.blur(BlurStyle.outer, 2.5),
    );
  }

  // Draw translucent ribbon & bumps
  void _drawRibbonWithBumps(
      Canvas canvas, Size size, double y, List<Offset> bumps) {
    // Dropshadow below ribbon for separation
    canvas.drawLine(
      Offset(0, y + _trackHeight),
      Offset(size.width, y + _trackHeight),
      Paint()
        ..color = Colors.black.withValues(alpha: 18)
        ..strokeWidth = _trackHeight,
    );

    // Raised ovals
    final bumpPaint = Paint()
      ..color = color.withValues(alpha: 18)
      ..style = PaintingStyle.fill;
    for (final o in bumps) {
      // Draw bump as simple rectangle
      canvas.drawRect(
        Rect.fromCenter(
          center: o,
          width: _dashWidth * 1.6,
          height: _dashHeight * 2,
        ),
        bumpPaint,
      );
    }

    // Main ribbon stroke
    canvas.drawLine(
      Offset(0, y),
      Offset(size.width, y),
      Paint()
        ..color = color.withValues(alpha: 38)
        ..strokeWidth = _trackHeight,
    );
  }

  // Helpers
  double _easeInOutCubic(double t) =>
      t < 0.5 ? 4 * t * t * t : 1 - math.pow(-2 * t + 2, 3) / 2;

  Color _intensifyColor(Color c) {
    final hsv = HSVColor.fromColor(c);
    final sat = math.min(1.0, hsv.saturation * 1.3);
    final val = math.min(1.0, hsv.value * 1.2);
    return hsv.withSaturation(sat).withValue(val).toColor();
  }

  Color _blendWithRibbon(Color opColor) {
    return Color.lerp(color, opColor, 0.35)!;
  }

  @override
  bool shouldRepaint(covariant _SlidingDashesPainter old) =>
      progress != old.progress || activeOperations != old.activeOperations;
}
