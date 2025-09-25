import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pretty_logger/pretty_logger.dart';
import 'package:sense/src/monitor/monitor_controller.dart';
import 'package:sense/src/sensors/text_sensor.dart';

/// Widget for keyboard input in the monitor
class MonitorKeyboard extends ConsumerWidget {
  const MonitorKeyboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: TextField(
        decoration: const InputDecoration(
          border: InputBorder.none,
          hintText: '##',
        ),
        maxLines: null,
        style: Theme.of(context).textTheme.labelLarge,
        controller: TextSensor.instance.controller,
        onChanged: (text) async {
          try {
            final senses = await TextSensor.instance.capture();
            ref.read(monitorControllerProvider.notifier).setSenses(senses);
          } catch (e) {
            log.severe('Error capturing text: $e');
            rethrow;
          }
        },
      ),
    );
  }
}
