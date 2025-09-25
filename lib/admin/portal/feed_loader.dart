import 'package:block_chain/core/chain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pretty_logger/pretty_logger.dart';

import 'package:weave3/admin/portal/block_list_card.dart';
import 'package:weave3/admin/portal/portal_controller.dart';

/// A widget to display the blockchain.
class Feed extends StatefulWidget {
  const Feed({super.key, required this.portalController});

  final PortalController portalController;

  @override
  State<Feed> createState() => _FeedState();
}

class _FeedState extends State<Feed> {
  bool _isInitialBuild = true;

  @override
  Widget build(BuildContext context) {
    if (_isInitialBuild) {
      // Schedule scroll to end after the first frame is rendered
      WidgetsBinding.instance.addPostFrameCallback((_) {
        log.info('Feed: Initial build, scrolling to end');
        widget.portalController.scrollToEnd();
        setState(() => _isInitialBuild = false);
      });
    }
    final chain = widget.portalController.chain;
    final days = chain.days;
    return ListView.builder(
      controller: widget.portalController.scrollController,
      padding: const EdgeInsets.only(bottom: 16),
      itemCount: days.length,
      shrinkWrap: false, // Ensure ListView takes full available space
      itemBuilder: (context, index) {
        final blocks = days.values.elementAt(index);
        return Visibility(
          visible: blocks.isNotEmpty,
          replacement: const SizedBox.shrink(),
          child: BlockListCard(
            key: ValueKey(blocks.first.peher),
            blocks: blocks,
          ),
        );
      },
    );
  }
}

/// A widget to display the blockchain.
class FeedLoader extends ConsumerWidget {
  const FeedLoader({super.key, required this.portalController});

  final PortalController portalController;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Use StreamBuilder directly with Chain.instance.blockWritten
    return StreamBuilder<DateTime>(
      stream: Chain.instance.blockWritten,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(child: ErrorWidget(snapshot.error.toString()));
        }
        return Feed(portalController: portalController);
      },
    );
  }
}
