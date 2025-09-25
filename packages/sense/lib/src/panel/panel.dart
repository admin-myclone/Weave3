import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pretty_logger/pretty_logger.dart';
import 'package:sense/sense_input.dart';
import 'package:sense/src/monitor/monitor_controller.dart';
import 'package:sense/src/panel/send_bar.dart';
import 'package:sense/src/panel/sensors_bar.dart';
import 'package:weave_proto/tether/v1/schema.pb.dart';

/// The Panel widget
class Panel extends ConsumerWidget {
  /// Called when new senses are created.
  final void Function(List<Sense>) onSenses;

  /// Creates a new panel.
  const Panel({super.key, required this.onSenses});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(monitorControllerProvider.notifier);
    final state = ref.watch(monitorControllerProvider);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Show SensorsBar only when input type is none
        if (state.inputType == SenseInputType.none)
          SensorsBar(
            currentType: state.inputType,
            onTypeChanged: (newType) => controller.setInputType(newType),
          )
        // Show the SendBar for all input types except SenseInputType.none
        else
          SendBar(
            onCancel: () => controller.setInputType(SenseInputType.none),
            onSend: () {
              log.info('Sending ${state.senses.length} senses');
              if (state.senses.isEmpty) return;
              onSenses(state.senses);
              controller.reset();
            },
          ),
      ],
    );
  }
}
