import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weave3/admin/portal/screens/senses_page/senses_page.dart';
import 'package:weave_proto/tether/v1/schema.pbenum.dart';

/// Bottom sheet pane that allows the user to toggle which sense types are
/// visible on the Senses page. All types are selected by default.
class SenseFilterPane extends ConsumerWidget {
  const SenseFilterPane({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Current selected filter set
    final filterSet = ref.watch(senseTypeFilterProvider);
    // Convenience for updating
    final notifier = ref.read(senseTypeFilterProvider.notifier);

    // List of all sense types we expose in the filter UI
    const allTypes = <Sense_Type>{
      Sense_Type.TYPE_IMAGE,
      Sense_Type.TYPE_TEXT,
      Sense_Type.TYPE_HEALTH,
      Sense_Type.TYPE_POSITIONS,
    };

    // Helper to convert enum to human-readable label
    String labelFor(Sense_Type t) {
      switch (t) {
        case Sense_Type.TYPE_IMAGE:
          return 'Image';
        case Sense_Type.TYPE_TEXT:
          return 'Text';
        case Sense_Type.TYPE_HEALTH:
          return 'Health';
        case Sense_Type.TYPE_POSITIONS:
          return 'Positions';
        default:
          return t.name;
      }
    }

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Filter Senses',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                // "All" chip
                FilterChip(
                  label: const Text('All'),
                  selected: filterSet.length == allTypes.length,
                  onSelected: (_) {
                    notifier.state = {...allTypes};
                  },
                ),
                // Individual type chips
                for (final t in allTypes)
                  FilterChip(
                    label: Text(labelFor(t)),
                    selected: filterSet.contains(t),
                    onSelected: (selected) {
                      final newSet = {...filterSet};
                      if (selected) {
                        newSet.add(t);
                      } else {
                        newSet.remove(t);
                      }
                      // Ensure at least one type remains selected
                      if (newSet.isEmpty) return;
                      notifier.state = newSet;
                    },
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
