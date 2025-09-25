import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sense/src/monitor/monitor_controller.dart';
import 'package:sense/src/monitor/widgets/monitor_widgets.dart';
import 'package:weave_proto/tether/v1/schema.pb.dart';

/// A widget that displays the current sense and allows the user to input a new sense.
class Monitor extends ConsumerWidget {
  /// Called when a new sense is created.
  final void Function(Sense)? onSense;

  /// Creates a new monitor.
  const Monitor({super.key, this.onSense});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final inputType = ref.watch(monitorControllerProvider).inputType;

    Widget child;
    switch (inputType) {
      case SenseInputType.keyboard:
        child = const MonitorKeyboard();
        break;
      case SenseInputType.mic:
        child = const MonitorMic();
        break;
      case SenseInputType.gallery:
        child = const MonitorGallery();
        break;
      case SenseInputType.position:
        child = const MonitorPosition();
        break;
      case SenseInputType.none:
        child = const MonitorNone();
        break;
    }

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.0),
        border: Border.all(color: Theme.of(context).colorScheme.outline),
        color: Theme.of(context).colorScheme.surface,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: child,
      ),
    );
  }
}
