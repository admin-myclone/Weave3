import 'package:block_chain/core/chain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weave3/admin/portal/widgets/sense_list/sense_list_item.dart';

/// Widget to display senses in a grid.
class SenseGridView extends ConsumerWidget {
  const SenseGridView({
    super.key,
    this.scrollController,
    this.crossAxisCount = 4, // Default grid columns
    this.childAspectRatio = 1.0, // Default aspect ratio
    this.onTap, // Add onTap callback parameter
    required this.selectionProvider,
  });

  final ScrollController? scrollController;
  final int crossAxisCount;
  final double childAspectRatio;
  final ValueChanged<String>? onTap;
  final StateProvider<String?> selectionProvider;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final indexer = Chain.instance.indexer;
    final itemCount = indexer.numGenesisPaths;
    return GridView.builder(
      controller: scrollController,
      padding: const EdgeInsets.all(4.0),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        childAspectRatio: childAspectRatio,
        crossAxisSpacing: 4.0,
        mainAxisSpacing: 4.0,
      ),
      itemCount: itemCount,
      itemBuilder: (context, index) {
        final sensePath = indexer.genesisPathAtIndex(itemCount - index - 1);
        // Reuse SenseListItem for now, might need a SenseGridItem later
        return SenseListItem(
          key: ValueKey(sensePath),
          sensePath: sensePath,
          onTap: () => onTap?.call(sensePath),
          selectionProvider: selectionProvider,
        );
      },
    );
  }
}
