import 'dart:async';
import 'dart:convert';
import 'package:block_chain/core/sense_ext.dart';
import 'package:common/stable.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:position_manager/position_manager.dart';
import 'package:pretty_logger/pretty_logger.dart';
import 'package:sense/sensors.dart';
import 'package:tether_service/tether_service.dart';
import 'package:weave3/admin/portal/screens/echoes_page/echoes_page.dart';
import 'package:weave3/admin/portal/screens/echoes_page/sense_selection_pane.dart';
import 'package:weave3/admin/portal/widgets/image_view.dart';
import 'package:weave3/admin/portal/widgets/operation_button.dart';
import 'package:weave3/admin/portal/widgets/positions_view/positions_view.dart';
import 'package:weave3/admin/portal/widgets/sense_footer.dart';
import 'package:weave3/admin/portal/widgets/text_view.dart';
import 'package:weave3/admin/portal/widgets/truncated_text.dart';
import 'package:weave3/widgets/footer.dart';
import 'package:weave_proto/google/protobuf/struct.pb.dart';
import 'package:weave_proto/tether/v1/positions.pb.dart';
import 'package:weave_proto/tether/v1/schema.pb.dart';

/// Card that displays the details of a sense
class SenseEchoCard extends ConsumerStatefulWidget {
  final Sense selectedSense;
  final int index;
  final int count;

  const SenseEchoCard({
    super.key,
    required this.selectedSense,
    required this.index,
    required this.count,
  });

  @override
  ConsumerState<SenseEchoCard> createState() => _SenseEchoCardState();
}

class _SenseEchoCardState extends ConsumerState<SenseEchoCard> {
  final _grouper = PositionGrouper();
  StreamSubscription<PositionsExt>? _groupSubscription;

  @override
  void initState() {
    super.initState();
    _setupGroupListener();
  }

  @override
  void dispose() {
    _groupSubscription?.cancel();
    super.dispose();
  }

  void _setupGroupListener() {
    _groupSubscription = _grouper.groupStream.listen((group) async {
      if (group.length > 0) {
        log.info('Group completed with ${group.length} positions');

        // Create a sense from the positions
        final sense = await PositionSensor.instance.positionsToSense(
          Positions(positions: group.positions),
          showS2Cells: false,
        );

        // Add the sense to the state controller
        final controller = ref.read(senseStateProvider.notifier);
        controller.addSense(sense);

        // Show feedback
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Created new sense from ${group.length} positions'),
            ),
          );
        }
      }
    });
  }

  void _addPositionsToGrouper() {
    final positions = widget.selectedSense.data.positions.positions;
    for (final p in positions) {
      _grouper.add(p);
    }

    // Show feedback
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added ${positions.length} positions to grouper'),
      ),
    );
  }

  /// Re-render the map image for the current sense
  Future<void> _rerenderMap() async {
    final selectedSense = widget.selectedSense;
    // Re-render the map image
    final (imageBytes, zoom) = await MapRenderer.renderPolylineMap(
      selectedSense.data.positions,
    );

    // Update the sense with the new image - no need to clone
    selectedSense.data.image = imageBytes.toList();
    selectedSense.metadata.fields['zoom'] = Value(numberValue: zoom.toDouble());

    // Update the provider with the updated sense
    final controller = ref.read(senseStateProvider.notifier);
    controller.clear();
    controller.addSense(selectedSense);
  }

  /// Echo the current sense
  Future<void> _echoSense() async {
    final selectedSense = widget.selectedSense;
    // Get echo response and update the provider with the echoed sense
    final response = await TetherService.instance.echo(
      senses: [selectedSense],
    );
    if (response.senses.isNotEmpty) {
      final sense = response.senses.first;
      sense.data = selectedSense.data;
      final controller = ref.read(senseStateProvider.notifier);
      controller.clear();
      controller.addSense(sense); // Add the new sense
    }
  }

  /// Get the metadata from the sense
  String _getMetadataJson(Sense sense) {
    try {
      if (sense.hasMetadata()) {
        // Use Stable.json to get a consistent JSON representation of the metadata
        final stableJson = Stable.json(sense.metadata);
        final jsonMap = json.decode(stableJson) as Map<String, dynamic>;

        // Pretty-print the KV map if it exists
        if (jsonMap.containsKey('kv')) {
          return const JsonEncoder.withIndent('  ').convert(jsonMap['kv']);
        }
      }
      return '{}'; // Empty JSON if no metadata
    } catch (e) {
      return 'Error generating metadata JSON: $e';
    }
  }

  @override
  Widget build(BuildContext context) {
    final selectedSense = widget.selectedSense;
    final index = widget.index;
    final count = widget.count;
    return Card(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const Icon(Icons.route_outlined, size: 16),
                const SizedBox(width: 4),
                TruncatedText(
                  fullText: selectedSense.path,
                  tooltipPrefix: 'Path',
                  frontChars: 16,
                  backChars: 16,
                ),
                const Spacer(),
                // Simple text for index and count
                Text('${index + 1}/$count'),
                const Spacer(),
                GestureDetector(
                  onTap: () {
                    ref.invalidate(selectedPathProvider);
                    ref.invalidate(senseStateProvider);
                  },
                  child: const Icon(Icons.close_fullscreen),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: AspectRatio(
              aspectRatio: 1,
              child: SingleChildScrollView(
                child: Builder(builder: (context) {
                  switch (selectedSense.type) {
                    case Sense_Type.TYPE_POSITIONS:
                      final imageBytes =
                          Uint8List.fromList(selectedSense.data.image);
                      // Extract features from PNG data instead of metadata
                      final features =
                          GeoFeaturesUtils.extractMetadataFromPng(imageBytes) ??
                              <Map<String, dynamic>>[];
                      return PositionsView(
                        image: MemoryImage(imageBytes),
                        positions: selectedSense.data.positions,
                        features: List<Map<String, dynamic>>.from(features),
                      );
                    case Sense_Type.TYPE_IMAGE:
                      return ImageView(
                        imageProvider: MemoryImage(
                          Uint8List.fromList(selectedSense.data.image),
                        ),
                      );
                    case Sense_Type.TYPE_TEXT:
                      return TextView(
                        data: selectedSense.data.text,
                      );
                    default:
                      return const Text('No view available');
                  }
                }),
              ),
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: SingleChildScrollView(
              child: SelectableText(
                _getMetadataJson(selectedSense),
                style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
              ),
            ),
          ),
          Footer(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SenseFooter(sense: SenseExt.naked(selectedSense)),
                const Spacer(),

                // Group positions button for Positions type
                if (selectedSense.type == Sense_Type.TYPE_POSITIONS)
                  OperationButton(
                    operationPrefix: 'group',
                    icon: Icons.auto_awesome,
                    tooltip: 'Group positions',
                    onPressed: () => _addPositionsToGrouper(),
                    onError: (e) => log.warning('Group creation failed: $e'),
                  ),
                const SizedBox(width: 16),
                // Re-render map button for Positions type
                if (selectedSense.type == Sense_Type.TYPE_POSITIONS)
                  OperationButton(
                    operationPrefix: 'rerender',
                    icon: Icons.map,
                    tooltip: 'Re-render map',
                    onPressed: () => _rerenderMap(),
                    onError: (e) => log.warning('Map re-render failed: $e'),
                  ),
                const SizedBox(width: 16),
                OperationButton(
                  operationPrefix: 'echo',
                  icon: Icons.refresh,
                  tooltip: 'Echo',
                  onPressed: () => _echoSense(),
                  onError: (e) => log.warning('Echo failed: $e'),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
