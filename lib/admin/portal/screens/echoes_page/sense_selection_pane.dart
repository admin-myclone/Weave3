import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weave3/admin/portal/widgets/sense_list/sense_grid_view.dart';

/// Provider to hold the path of the selected sense
final selectedPathProvider = StateProvider<String?>((ref) => null);

/// A widget designed to be shown in a modal bottom sheet for selecting a sense.
class SenseSelectionPane extends ConsumerWidget {
  const SenseSelectionPane({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final screenHeight = MediaQuery.of(context).size.height;
    final maxHeight = screenHeight * 0.6;
    return Container(
      constraints: BoxConstraints(maxHeight: maxHeight),
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Pick a Sense',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          Expanded(
            child: SenseGridView(
              onTap: (sensePath) {
                ref.read(selectedPathProvider.notifier).state = sensePath;
                Navigator.pop(context);
              },
              selectionProvider: selectedPathProvider,
            ),
          ),
        ],
      ),
    );
  }
}
