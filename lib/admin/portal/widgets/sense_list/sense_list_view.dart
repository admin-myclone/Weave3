import 'package:block_chain/core/chain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weave3/admin/portal/widgets/sense_list/sense_list_item.dart';

/// Widget to display the scrollable list of senses.
class SenseListView extends ConsumerWidget {
  const SenseListView({
    super.key,
    this.scrollController,
    this.onTap,
    required this.selectionProvider,
  });

  final ScrollController? scrollController;
  final ValueChanged<String>? onTap;
  final StateProvider<String?> selectionProvider;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final indexer = Chain.instance.indexer;
    final itemCount = indexer.numGenesisPaths;

    // Return the ListView directly, Expanded will be handled by the parent
    return ListView.builder(
      controller: scrollController,
      padding: const EdgeInsets.all(4.0),
      itemCount: itemCount,
      itemBuilder: (context, index) {
        // Get the sense path for the current index
        final sensePath = indexer.genesisPathAtIndex(itemCount - index - 1);
        // Build the list item
        return Padding(
          padding: const EdgeInsets.all(2.0),
          child: SenseListItem(
            key: ValueKey(sensePath),
            sensePath: sensePath,
            onTap: () => onTap?.call(sensePath),
            selectionProvider: selectionProvider,
          ),
        );
      },
    );
  }
}
