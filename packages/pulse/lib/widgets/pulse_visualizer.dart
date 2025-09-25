import 'dart:async';

import 'package:flutter/material.dart';
import 'package:pulse/pulse.dart';

/// A widget that visualizes the last 9 Pulse phases in a 3x3 grid using standard widgets.
class PulseVisualizer extends StatefulWidget {
  /// Creates a PulseVisualizer widget.
  const PulseVisualizer({super.key});

  @override
  State<PulseVisualizer> createState() => _PulseVisualizerState();
}

class _PulseVisualizerState extends State<PulseVisualizer> {
  StreamSubscription? _pulseSubscription;
  final List<SquarePhase?> _pulseHistory = List.filled(9, null, growable: true);

  static const int gridSize = 3;
  static const double dotDiameter = 6.0; // Diameter for the Container
  static const double spacing = 3.0; // Spacing between dots

  @override
  void initState() {
    super.initState();
    _pulseSubscription = Pulse.instance.allStream.listen((event) {
      final newPhase = event.phase;
      if (mounted) {
        setState(() {
          _pulseHistory.insert(0, newPhase);
          if (_pulseHistory.length > 9) {
            _pulseHistory.removeLast();
          }
        });
      }
    });
    Pulse.log.info('PulseVisualizer initialized.');
  }

  Color _getColorForPhase(SquarePhase? phase) {
    switch (phase) {
      case SquarePhase.heavy:
        return Colors.deepOrange;
      case SquarePhase.light:
        return Colors.amber;
      case SquarePhase.check:
        return Colors.greenAccent;
      case SquarePhase.skip:
      case null:
        return Colors.white.withAlpha(128);
    }
  }

  @override
  void dispose() {
    Pulse.log.info('Disposing PulseVisualizer');
    _pulseSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Calculate total size needed
    const totalSize = (gridSize * dotDiameter) + ((gridSize - 1) * spacing);
    final theme = Theme.of(context);
    return SizedBox(
      width: totalSize,
      height: totalSize,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(gridSize, (row) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(gridSize, (col) {
              final index = row * gridSize + col;
              final phase =
                  (index < _pulseHistory.length) ? _pulseHistory[index] : null;
              final color = _getColorForPhase(phase);
              // Build the dot container
              return Container(
                width: dotDiameter,
                height: dotDiameter,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: theme.colorScheme.outline.withAlpha(128),
                    width: 0.5, // Thin border
                  ),
                ),
              );
            }),
          );
        }),
      ),
    );
  }
}
