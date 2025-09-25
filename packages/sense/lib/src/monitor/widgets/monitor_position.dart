import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sense/src/monitor/monitor_controller.dart';
import 'package:sense/src/sensors/position_sensor.dart';
import 'package:weave_proto/tether/v1/schema.pb.dart';

/// A widget that displays a position capture interface
class MonitorPosition extends ConsumerStatefulWidget {
  const MonitorPosition({super.key});

  @override
  ConsumerState<MonitorPosition> createState() => _MonitorPositionState();
}

class _MonitorPositionState extends ConsumerState<MonitorPosition> {
  @override
  void initState() {
    super.initState();

    // Automatically capture position when the widget is initialized
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _capturePosition();
    });
  }

  @override
  Widget build(BuildContext context) {
    final senses = ref.watch(monitorControllerProvider).senses;

    // If no position data available, show nothing
    if (senses.isEmpty) {
      return const SizedBox.shrink();
    }

    // Get the first sense
    final sense = senses.first;

    // Ensure it's a position sense with image data
    if (sense.type != Sense_Type.TYPE_POSITIONS || !sense.data.hasImage()) {
      return const SizedBox.shrink();
    }

    // Get image data
    final imageData = Uint8List.fromList(sense.data.image);

    // Show captured position
    return Center(
      child: GestureDetector(
        onTap: _capturePosition,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Image.memory(
              imageData,
              fit: BoxFit.contain,
            ),
            Positioned(
              bottom: 10,
              right: 10,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(
                  Icons.refresh,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _capturePosition() async {
    try {
      // Get position senses from the position sensor
      final senses = await PositionSensor.instance.capture();

      if (senses.isEmpty) {
        return;
      }

      // Ensure the position sense has image data
      assert(
          senses.first.data.hasImage(), 'Position sense must have image data');

      // Store the captured senses in the controller
      ref.read(monitorControllerProvider.notifier).setSenses(senses);
    } catch (e) {
      // Failed to capture position
    }
  }
}
