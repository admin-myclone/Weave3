import 'package:block_chain/core/block_ext.dart';
import 'package:block_chain/core/chain.dart';
import 'package:common/peher.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:pretty_logger/pretty_logger.dart';

/// A widget that displays a list of blocks.
class BlockListWidget extends ConsumerWidget {
  final List<BlockExt> blocks;

  const BlockListWidget({super.key, required this.blocks});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    log.finer('Building block list widget');
    // Combine all blocks into a single inline "sentence". Each block becomes one word.
    final sentenceSpans = blocks.map((block) {
      final blob = Chain.instance.getBlob(block.peher);
      return blob.snippet(title: block.index.toString());
    }).toList();

    // Render the complete sentence as a single inline RichText widget.
    final start =
        DateFormat('dd MMM yyyy HH:mm:ss').format(blocks.first.peher.dayStart);
    final duration = (PeherExt.duration * PeherExt.perDay).inSeconds / 60;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            style: Theme.of(context).textTheme.labelLarge,
            children: sentenceSpans,
          ),
        ),
        Text(
          '$start ($duration min)',
          style: Theme.of(context).textTheme.labelSmall,
        ),
      ],
    );
  }
}
