import 'package:block_chain/core/blob_ext.dart';
import 'package:block_chain/core/block_ext.dart';
import 'package:block_chain/core/chain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pretty_logger/pretty_logger.dart';
import 'package:weave3/admin/portal/widgets/content_manager.dart';
import 'package:weave3/admin/portal/widgets/sense_footer.dart';
import 'package:weave3/admin/portal/widgets/sense_proto_view/sense_proto_view.dart';
import 'package:weave3/widgets/footer.dart';

/// A widget that displays a sense with its data content.
/// Now accepts a sensePath instead of a sense directly.
class SenseDetailView extends ConsumerStatefulWidget {
  final String sensePath;

  const SenseDetailView({super.key, required this.sensePath});

  @override
  ConsumerState<SenseDetailView> createState() => _SenseDetailWidgetState();
}

class _SenseDetailWidgetState extends ConsumerState<SenseDetailView> {
  // State variables initialized in initState
  List<(BlockExt, List<int>)>? _blockList;
  List<(BlockExt, int)>? _debugPanes;
  int _pageIndex = 0;
  BlobExt? _currentBlob;

  @override
  void initState() {
    super.initState(); // Call super first
    _initializeData();
  }

  void _initializeData() {
    // Fetch block list
    _blockList = Chain.instance.indexer.pathToBlockList(widget.sensePath);
    assert(_blockList != null && _blockList!.isNotEmpty,
        'Blocks should not be empty for path ${widget.sensePath}');

    // Generate debug panes
    _debugPanes = <(BlockExt, int)>[];
    for (var blockIndex = 0; blockIndex < _blockList!.length; blockIndex++) {
      final blockTuple = _blockList![blockIndex];
      final block = blockTuple.$1;
      final indices = blockTuple.$2;
      assert(indices.isNotEmpty,
          'Sense indices should not be empty for block ${block.index}');
      for (final senseIndex in indices) {
        _debugPanes!.add((block, senseIndex));
      }
    }

    // Set initial page index (defaulting to 0 as per user change)
    _pageIndex = _debugPanes!.length - 1;

    // Fetch initial blob if panes exist
    if (_debugPanes != null && _debugPanes!.isNotEmpty) {
      final initialBlock = _debugPanes![_pageIndex].$1;
      _currentBlob = Chain.instance.getBlob(initialBlock.peher);
    }
  }

  void _updateCurrentBlob(int pageIndex) {
    if (_debugPanes != null &&
        pageIndex >= 0 &&
        pageIndex < _debugPanes!.length) {
      final currentBlock = _debugPanes![pageIndex].$1;
      setState(() {
        _currentBlob = Chain.instance.getBlob(currentBlock.peher);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Show loading indicator if data isn't ready
    if (_debugPanes == null) {
      return const Center(child: CircularProgressIndicator());
    }

    // Ensure panes are not empty (asserted in init, but good check)
    if (_debugPanes!.isEmpty) {
      return const Center(child: Text('No senses found for this path.'));
    }

    log.fine('Building sense detail view for ${widget.sensePath}');
    final sense = _currentBlob!.senses[_debugPanes![_pageIndex].$2];
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: AspectRatio(
              aspectRatio: 1.0, // 1:1 aspect ratio (square)
              child: SingleChildScrollView(
                child: Column(
                  children: ContentManager.instance.getDataWidgets(sense),
                ),
              ),
            ),
          ),
          const Divider(height: 1),
          // --- Expanded Proto Details Section ---
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                  8, 8, 8, 0), // Padding for proto details
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  // Expanded PageView takes remaining space in this section
                  Expanded(
                    child: PageView.builder(
                      // Use state variable for itemCount
                      itemCount: _debugPanes!.length,
                      controller: PageController(initialPage: _pageIndex),
                      onPageChanged: (index) {
                        setState(() => _pageIndex = index);
                        _updateCurrentBlob(index);
                      },
                      itemBuilder: (context, index) {
                        // Use state variable for data
                        return SenseProtoView(
                          key: ValueKey(index),
                          block: _debugPanes![index].$1,
                          senseIndex: _debugPanes![index].$2,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          // --- Footer ---
          Footer(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Stamp and date combined
                Builder(builder: (context) {
                  // Use Builder to get context for Theme
                  // Declare dateFormat closer to usage

                  // Ensure list is not empty before accessing elements
                  if (_debugPanes!.isEmpty) {
                    return const Text('N/A'); // Fallback for empty panes
                  }
                  // Get current sense data
                  final currentSenseIndex = _debugPanes![_pageIndex].$2;
                  // Access the correct Sense object from the state blob
                  if (_currentBlob == null ||
                      currentSenseIndex >= _currentBlob!.senses.length) {
                    return const Text('Error loading sense data');
                  }
                  final currentSense = _currentBlob!.senses[currentSenseIndex];
                  return SenseFooter(sense: currentSense);
                }),
                // Page Indicator
                if (_debugPanes!.isNotEmpty)
                  Center(
                    child: Text(
                      // Use state variable
                      '${_pageIndex + 1} / ${_debugPanes!.length}',
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
