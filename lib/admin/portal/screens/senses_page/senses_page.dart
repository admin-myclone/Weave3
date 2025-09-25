import 'package:block_chain/core/chain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pretty_logger/pretty_logger.dart';
import 'package:weave3/admin/portal/portal_controller.dart';
import 'package:weave3/admin/portal/screens/senses_page/sense_detail_view.dart';
import 'package:weave3/admin/portal/widgets/sense_list/sense_list_item.dart';
import 'package:weave3/admin/portal/widgets/sense_list/sense_list_view.dart';
import 'package:weave3/admin/portal/widgets/sense_provider.dart';
import 'package:weave_proto/tether/v1/schema.pbenum.dart';

/// A screen that displays all senses in chronological order.
final selectedPathProvider = StateProvider<String?>((ref) => null);

/// Provider for the current sense type filter
final senseTypeFilterProvider = StateProvider<Set<Sense_Type>>(
  (ref) => {
    Sense_Type.TYPE_IMAGE,
    Sense_Type.TYPE_TEXT,
    Sense_Type.TYPE_HEALTH,
    Sense_Type.TYPE_POSITIONS,
  },
);

/// A screen that displays all senses in chronological order.
class SensesPage extends ConsumerStatefulWidget {
  const SensesPage({super.key, required this.portalController});

  final PortalController portalController;

  @override
  ConsumerState<SensesPage> createState() => _SensesPageState();
}

class _SensesPageState extends ConsumerState<SensesPage> {
  @override
  void initState() {
    super.initState();
    // Scroll to end after the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        log.finest('SensesScreen: Initial build post-frame callback');

        // Ensure we have access to the indexer and check item count
        final indexer = Chain.instance.indexer;
        final itemCount = indexer.numGenesisPaths;

        // Select the last item if available
        if (itemCount > 0) {
          final lastPath = indexer.genesisPathAtIndex(itemCount - 1);
          log.finest('SensesScreen: Selecting last path: $lastPath');
          ref.read(selectedPathProvider.notifier).state = lastPath;
        } else {
          log.finest('SensesScreen: No items to select.');
        }
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    log.info('Building SensesScreen');
    final indexer = Chain.instance.indexer;
    final itemCount = indexer.numGenesisPaths;
    if (itemCount == 0) {
      log.warning('No senses found');
      return const Center(child: Text('No senses found in the chain.'));
    }

    // Get the current filter set
    final selectedFilter = ref.watch(senseTypeFilterProvider);

    return Column(
      children: [
        Expanded(
          child: Row(
            children: [
              // Left Pane: List of Senses (Wrap SenseListView with Expanded)
              Expanded(
                flex: 2, // Keep the width ratio
                // Pass only the scrollController
                child: FilteredSenseListView(
                  scrollController: widget.portalController.scrollController,
                  onTap: (sensePath) {
                    ref.read(selectedPathProvider.notifier).state = sensePath;
                  },
                  selectionProvider: selectedPathProvider,
                  filterSet: selectedFilter,
                ),
              ),
              // Right Pane: Details of Selected Sense (60% width)
              Consumer(
                builder: (context, ref, child) {
                  final selectedPath = ref.watch(selectedPathProvider);
                  return Expanded(
                    flex: 5,
                    child: selectedPath == null
                        ? const Center(
                            child: Text('Select a sense from the left'))
                        : SenseDetailView(
                            key: ValueKey(selectedPath),
                            sensePath: selectedPath,
                          ),
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// A filtered version of SenseListView that can filter by sense type
class FilteredSenseListView extends ConsumerWidget {
  const FilteredSenseListView({
    super.key,
    this.scrollController,
    this.onTap,
    required this.selectionProvider,
    required this.filterSet,
  });

  final ScrollController? scrollController;
  final ValueChanged<String>? onTap;
  final StateProvider<String?> selectionProvider;
  final Set<Sense_Type> filterSet;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final indexer = Chain.instance.indexer;
    final itemCount = indexer.numGenesisPaths;

    // If filter set includes all three types, show all using regular list
    if (filterSet.length >= 3) {
      return SenseListView(
        scrollController: scrollController,
        onTap: onTap,
        selectionProvider: selectionProvider,
      );
    }

    // Return ListView with on-the-fly filtering
    return ListView.builder(
      controller: scrollController,
      padding: const EdgeInsets.all(4.0),
      itemCount: itemCount,
      itemBuilder: (context, index) {
        // Get the sense path for the current index (newest first)
        final sensePath = indexer.genesisPathAtIndex(itemCount - index - 1);

        // Use AsyncValueWidget to handle the loading state of each sense
        return Consumer(
          builder: (context, ref, child) {
            final asyncSense = ref.watch(senseProvider(sensePath));

            return asyncSense.when(
              data: (sense) {
                // Skip item if type not in filterSet
                if (sense == null || !filterSet.contains(sense.type)) {
                  return const SizedBox.shrink(); // Hide non-matching items
                }

                // Show matching items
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
              loading: () => const SizedBox.shrink(),
              error: (_, __) => const SizedBox.shrink(),
            );
          },
        );
      },
    );
  }
}
