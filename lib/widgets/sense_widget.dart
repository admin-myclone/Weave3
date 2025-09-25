import 'dart:convert';

import 'package:block_chain/core/block_ext.dart';
import 'package:block_chain/core/chain.dart';
import 'package:block_chain/core/sense_ext.dart';
import 'package:common/stable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:pretty_logger/pretty_logger.dart';
import 'package:weave3/admin/portal/widgets/content_manager.dart';
import 'package:weave3/widgets/footer.dart';

/// A widget that displays a sense with its data content.
/// Now accepts a sensePath instead of a sense directly.
class SenseWidget extends ConsumerStatefulWidget {
  final String sensePath;

  const SenseWidget({super.key, required this.sensePath});

  @override
  ConsumerState<SenseWidget> createState() => _SenseWidgetState();
}

class _SenseWidgetState extends ConsumerState<SenseWidget> {
  // Current block index for debug swiper
  int _currentBlockIndex = 0;

  @override
  void initState() {
    super.initState();
  }

  // _getBlocksForPath has been inlined

  // _getSenseFromBlock has been removed - we now directly access senses by index

  /// Get the first sense for this path
  SenseExt _getFirstSense(List<(BlockExt, List<int>)> blocks) {
    assert(blocks.isNotEmpty,
        'Blocks should not be empty for path ${widget.sensePath}');

    final firstBlock = blocks.first;
    assert(firstBlock.$2.isNotEmpty,
        'Sense indices should not be empty for block ${firstBlock.$1.index}');

    // Get the block and sense index
    final block = firstBlock.$1;
    final senseIndex = firstBlock.$2.first;

    // Get the blob and find the sense by index
    final blob = Chain.instance.getBlob(block.peher);

    // Assert that the sense index is valid
    assert(senseIndex < blob.senses.length,
        'Sense index $senseIndex out of bounds for blob with ${blob.senses.length} senses');

    // The sense index in the block is the same as in the blob
    return blob.senses[senseIndex];
  }

  @override
  Widget build(BuildContext context) {
    // Get the blocks for this path
    final blocks = Chain.instance.indexer.pathToBlockList(widget.sensePath);
    assert(blocks != null && blocks.isNotEmpty,
        'Blocks should not be empty for path ${widget.sensePath}');

    // Get the first sense for this path
    final sense = _getFirstSense(blocks!);

    log.finer('Building sense widget for ${sense.path}');

    final dateFormat = DateFormat('dd MMM yyyy HH:mm:ss');
    return Card(
      // Use constraints instead of fixed height
      child: IntrinsicHeight(
        // Allow the widget to size to its content, with a maximum height
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 256),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  // Use ContentManager to get the appropriate widget
                  child: ContentManager.instance.getDataWidgets(sense)[0],
                ),
              ),
              Footer(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Stamp and date combined
                    RichText(
                      text: TextSpan(
                        children: [
                          // Stamp
                          sense.stamp(),
                          // Spacer
                          const WidgetSpan(child: SizedBox(width: 4)),
                          // Date
                          TextSpan(
                            text: dateFormat.format(sense.updatedAt),
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                        ],
                      ),
                    ),
                    // Debug icon on the right
                    _buildDebugIcon(blocks),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Builds the debug icon widget
  Widget _buildDebugIcon(List<(BlockExt, List<int>)> blocks) {
    return RichText(
      text: TextSpan(
        children: [
          WidgetSpan(
            child: GestureDetector(
              onTap: () => _showDebugDialog(blocks),
              child: const Icon(
                Icons.bug_report,
                size: 16,
                color: Colors.grey,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Shows a dialog with debug information about all versions of the sense
  void _showDebugDialog(List<(BlockExt, List<int>)> blocks) {
    assert(blocks.isNotEmpty,
        'Blocks should not be empty for path ${widget.sensePath}');

    // Prepare debug panes for each block
    final debugPanes = <Widget>[];

    // Process each block and create debug panes
    for (var blockIndex = 0; blockIndex < blocks.length; blockIndex++) {
      final blockTuple = blocks[blockIndex];
      final block = blockTuple.$1;
      final senseIndices = blockTuple.$2;

      assert(senseIndices.isNotEmpty,
          'Sense indices should not be empty for block ${block.index}');

      // Get the blob
      final blob = Chain.instance.getBlob(block.peher);

      // Process each sense index in this block
      for (final senseIndex in senseIndices) {
        // Assert that the sense index is valid
        assert(senseIndex < blob.senses.length,
            'Sense index $senseIndex out of bounds for blob with ${blob.senses.length} senses');

        // Get the sense
        final sense = blob.senses[senseIndex];

        // Get stable JSON representation of the SenseExt protobuf
        final stableJson = Stable.json(sense.naked);

        // Format the JSON with indentation for better readability
        final jsonMap = json.decode(stableJson) as Map<String, dynamic>;

        // Remove the 'data' key since it's already rendered in the widget
        jsonMap.remove('data');

        final prettyJson = const JsonEncoder.withIndent('  ').convert(jsonMap);

        // Create a debug pane for this sense
        debugPanes.add(
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              Text('Block ${block.index} : ${block.hash}'),
              Text('Sense Index: $senseIndex'),
              const Divider(),
              // Sense JSON
              Expanded(
                child: SingleChildScrollView(
                  child: SelectableText(prettyJson),
                ),
              ),
            ],
          ),
        );
      }
    }

    // Show dialog with swipable panes
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: SizedBox(
          width: double.maxFinite,
          height: 500, // Fixed height for better swipe experience
          child: PageView.builder(
            itemCount: debugPanes.length,
            controller: PageController(
                initialPage:
                    _currentBlockIndex.clamp(0, debugPanes.length - 1)),
            onPageChanged: (index) {
              setState(() {
                _currentBlockIndex = index;
              });
            },
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: debugPanes[index],
              );
            },
          ),
        ),
        actions: [
          Row(
            children: [
              Text(
                '${_currentBlockIndex + 1}/${debugPanes.length}',
                style: const TextStyle(color: Colors.grey),
              ),
              const Spacer(),
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Close'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
