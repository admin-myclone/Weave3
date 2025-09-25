import 'package:flutter/material.dart';
import 'package:sense/src/monitor/widgets/monitor_widgets.dart';

class SensorsBar extends StatelessWidget {
  final SenseInputType currentType;
  final ValueChanged<SenseInputType>? onTypeChanged;

  const SensorsBar({super.key, required this.currentType, this.onTypeChanged});

  @override
  Widget build(BuildContext context) {
    return OverflowBar(
      alignment: MainAxisAlignment.center,
      children: [
        FloatingActionButton.small(
          heroTag: 'keyboard_button',
          onPressed: () => _toggleType(SenseInputType.keyboard),
          child: const Icon(Icons.keyboard),
        ),
        FloatingActionButton.small(
          heroTag: 'mic_button',
          onPressed: () => _toggleType(SenseInputType.mic),
          child: const Icon(Icons.mic),
        ),
        FloatingActionButton.small(
          heroTag: 'gallery_button',
          onPressed: () => _toggleType(SenseInputType.gallery),
          child: const Icon(Icons.photo_library),
        ),
        FloatingActionButton.small(
          heroTag: 'position_button',
          onPressed: () => _toggleType(SenseInputType.position),
          tooltip: 'Capture current position',
          child: const Icon(Icons.location_on),
        ),
      ],
    );
  }

  void _toggleType(SenseInputType type) {
    final newType = currentType == type ? SenseInputType.none : type;
    onTypeChanged?.call(newType);
  }
}
