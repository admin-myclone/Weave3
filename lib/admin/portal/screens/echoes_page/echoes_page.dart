import 'dart:async';
import 'dart:convert';

import 'package:block_chain/core/chain.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pretty_logger/pretty_logger.dart';
import 'package:sense/sensors.dart';
import 'package:weave3/admin/portal/screens/echoes_page/sample_groups.dart';
import 'package:weave3/admin/portal/screens/echoes_page/sense_echo_card.dart';
import 'package:weave3/admin/portal/screens/echoes_page/sense_selection_pane.dart';
import 'package:weave_proto/tether/v1/positions.pb.dart';
import 'package:weave_proto/tether/v1/schema.pb.dart';

class SenseStateController extends StateNotifier<AsyncValue<List<Sense>>> {
  final Ref ref;
  String? _lastPath;

  SenseStateController(this.ref) : super(const AsyncValue.data([])) {
    // Listen to selectedPathProvider for changes
    ref.listen<String?>(selectedPathProvider, (prev, next) {
      if (next != _lastPath) {
        _lastPath = next;
        _fetchSenseForPath(next);
      }
    }, fireImmediately: true);
  }

  /// Add a sense to the list
  void addSense(Sense sense) {
    sense.origin = Sense_Origin.ORIGIN_SYSTEM;

    // Get current list and add the new sense
    final currentList = state.valueOrNull ?? [];
    final updatedList = List<Sense>.from(currentList)..add(sense);

    // Update the state
    state = AsyncValue.data(updatedList);
  }

  /// Clear all senses from the list
  void clear() {
    state = const AsyncValue.data([]);
  }

  Future<void> _fetchSenseForPath(String? selectedPath) async {
    if (selectedPath == null) {
      return;
    }

    // Set to loading state if list is empty
    if ((state.valueOrNull ?? []).isEmpty) {
      state = const AsyncValue.loading();
    }

    final blockList = Chain.instance.indexer.pathToBlockList(selectedPath);
    if (blockList != null && blockList.isNotEmpty) {
      final block = blockList.first.$1;
      final blob = Chain.instance.getBlob(block.peher);
      final senseExt = blob.senses[blockList.first.$2.first];
      final sense = await Chain.instance.fs.unwrap(senseExt);

      // Add the sense to the list
      addSense(sense);
    }
  }
}

final senseStateProvider =
    StateNotifierProvider<SenseStateController, AsyncValue<List<Sense>>>(
  (ref) => SenseStateController(ref),
);

/// A screen that displays a sandbox for testing and development.
class EchoesPage extends ConsumerWidget {
  const EchoesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sensesAsync = ref.watch(senseStateProvider);
    return sensesAsync.when(
      data: (senses) {
        if (senses.isEmpty) {
          return const _SampleGroupsList();
        }
        return PageView.builder(
          itemCount: senses.length,
          itemBuilder: (context, index) {
            return SenseEchoCard(
              selectedSense: senses[index],
              index: index,
              count: senses.length,
            );
          },
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, stack) => ErrorWidget(err),
    );
  }
}

// Displays selectable sample position groups.
class _SampleGroupsList extends ConsumerWidget {
  const _SampleGroupsList();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sampleGroups = createSampleGroups();
    return ListView.builder(
      itemCount: sampleGroups.length + 1,
      itemBuilder: (context, i) {
        String name;
        Positions positions;
        if (i == sampleGroups.length) {
          name = 'Paste Positions';
          positions = Positions();
        } else {
          (name, positions) = sampleGroups[i];
        }
        return ListTile(
          title: Text(name),
          subtitle: Text('Positions: ${positions.positions.length}'),
          onTap: () async {
            if (i == sampleGroups.length) {
              final positionsJson =
                  await Clipboard.getData(Clipboard.kTextPlain);
              if (positionsJson == null || positionsJson.text == null) {
                log.warning('No text in clipboard');
                return;
              }
              positions.mergeFromProto3Json(json.decode(positionsJson.text!));
            }
            final sense = await PositionSensor.instance
                .positionsToSense(positions, showS2Cells: false);
            ref.read(senseStateProvider.notifier).addSense(sense);
          },
        );
      },
    );
  }
}
