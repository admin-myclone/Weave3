import 'dart:async';

import 'package:block_chain/core/chain.dart';
import 'package:flutter/material.dart';
import 'package:pretty_logger/pretty_logger.dart';
import 'package:weave_proto/tether/v1/schema.pb.dart';

/// A controller for the portal.
class PortalController {
  /// Shorthand for accessing the Chain singleton
  Chain get chain => Chain.instance;

  /// The scroll controller for the portal.
  final ScrollController scrollController = ScrollController();

  /// Portal controller constructor.
  PortalController();

  void scrollToEnd() {
    if (scrollController.hasClients) {
      log.info('PortalController: Scrolling to end');
      scrollController.animateTo(
        scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    } else {
      log.warning('PortalController: Cannot scroll - no clients attached');
    }
  }

  void dispose() {
    scrollController.dispose();
  }

  /// Add a list of sense messages and tether them
  Future<void> addSenses(List<Sense> senses) async {
    log.info('PortalController: Adding ${senses.length} senses');
    // Add origin to each sense
    await chain.addSenses(
      senses.map((s) => s..origin = Sense_Origin.ORIGIN_USER).toList(),
    );

    // Schedule scrollToEnd after the frame is rendered to ensure UI is updated
    WidgetsBinding.instance.addPostFrameCallback((_) => scrollToEnd());
  }
}
