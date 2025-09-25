import 'package:block_chain/core/block_ext.dart';
import 'package:block_chain/core/chain.dart';
import 'package:common/peher.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pretty_logger/pretty_logger.dart';

/// A widget that displays a block.
class BlockWidget extends ConsumerWidget {
  final BlockExt block;

  const BlockWidget({super.key, required this.block});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    log.finer('Building block widget');
    final peher = block.peher;
    final blob = Chain.instance.getBlob(peher);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            children: [
              blob.stamp(title: block.index.toString()),
              const WidgetSpan(child: SizedBox(width: 4)),
              TextSpan(
                text: block.formattedHash,
                style: TextStyle(color: peher.color),
              ),
            ],
            style: Theme.of(context).textTheme.labelLarge,
          ),
        ),
        RichText(
          text: TextSpan(
            text: peher.subtitle,
            style: Theme.of(context).textTheme.labelSmall,
          ),
        ),
      ],
    );
  }
}
