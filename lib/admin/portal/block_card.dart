import 'package:block_chain/core/block_ext.dart';
import 'package:block_chain/core/chain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:weave3/widgets/block_widget.dart';
import 'package:weave3/widgets/sense_widget.dart';

/// A card that displays a block.
class BlockCard extends ConsumerStatefulWidget {
  final BlockExt block;

  const BlockCard({super.key, required this.block});

  @override
  ConsumerState<BlockCard> createState() => _BlockCardState();
}

class _BlockCardState extends ConsumerState<BlockCard> {
  // Track the currently selected sense hash
  String? _selectedSenseHash;

  @override
  Widget build(BuildContext context) {
    final blob = Chain.instance.getBlob(widget.block.peher);
    final senses = blob.senses;

    // Initialize selected sense if not set
    _selectedSenseHash ??= senses.isNotEmpty ? senses.first.hash : null;

    return ExpansionTile(
      showTrailingIcon: false,
      maintainState: true,
      tilePadding: const EdgeInsets.symmetric(horizontal: 16),
      title: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Theme.of(context).colorScheme.outline),
        ),
        child: BlockWidget(block: widget.block),
      ),
      children: [
        Column(
          children: [
            // Display all sense paths in the block
            for (final sensePath in widget.block.genesisPaths)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: SenseWidget(sensePath: sensePath),
              ),
          ],
        ),
      ],
    );
  }
}
