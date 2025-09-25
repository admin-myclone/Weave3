import 'package:block_chain/core/block_ext.dart';
import 'package:flutter/material.dart';
import 'package:pretty_logger/pretty_logger.dart';

import 'package:weave3/admin/portal/block_card.dart';
import 'package:weave3/widgets/block_list_widget.dart';

/// A card that displays a list of blocks.
class BlockListCard extends StatelessWidget {
  final List<BlockExt> blocks;

  const BlockListCard({super.key, required this.blocks});

  @override
  Widget build(BuildContext context) {
    log.finer('Building block list card');
    return ExpansionTile(
      showTrailingIcon: false,
      maintainState: true,
      tilePadding: const EdgeInsets.symmetric(horizontal: 16),
      childrenPadding: const EdgeInsets.symmetric(horizontal: 16),
      title: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Theme.of(context).colorScheme.outline),
        ),
        child: BlockListWidget(blocks: blocks),
      ),
      children: [
        Container(
          decoration: BoxDecoration(
            color: Theme.of(context).focusColor,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: blocks.map((block) {
              return BlockCard(
                key: ValueKey(block.index),
                block: block,
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
