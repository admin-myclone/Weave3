import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';
import 'package:position_manager/position_manager.dart';
import 'package:pretty_logger/pretty_logger.dart';
import 'package:weave3/admin/portal/screens/echoes_page/echoes_page.dart';
import 'package:weave3/admin/portal/screens/echoes_page/sense_selection_pane.dart';
import 'package:weave3/admin/portal/screens/geo_features_page/providers.dart';
import 'package:weave3/admin/portal/screens/main_page/main_page.dart';
import 'package:weave3/admin/portal/screens/senses_page/sense_filter_pane.dart';

/// Custom FAB location to shift the endFloat position up
class EndFloatHigher extends FloatingActionButtonLocation {
  const EndFloatHigher();

  @override
  Offset getOffset(ScaffoldPrelayoutGeometry scaffoldGeometry) {
    // Calculate standard endFloat position
    final endFloatOffset =
        FloatingActionButtonLocation.endFloat.getOffset(scaffoldGeometry);

    // Apply vertical offset (negative value moves it up)
    const verticalShift = -30.0; // Adjust as needed
    return endFloatOffset.translate(0.0, verticalShift);
  }

  @override
  String toString() => 'FloatingActionButtonLocation.endFloatHigher';
}

/// A FAB whose icon changes based on the selected page index.
class DynamicFab extends ConsumerWidget {
  const DynamicFab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final index = ref.watch(indexProvider);
    final sensesAsync = ref.watch(senseStateProvider);

    // Determine icon based on index
    late final IconData? fabIcon;
    late final String? tooltip;
    switch (index) {
      case 0: // Senses
        fabIcon = Icons.filter_list;
        tooltip = 'Filter Senses';
        break;
      case 1: // Echoes
        final hasSense = sensesAsync.valueOrNull?.isNotEmpty ?? false;
        fabIcon = hasSense ? null : Icons.touch_app;
        tooltip = hasSense ? null : 'Pick Sense';
        break;
      case 2: // GeoFeatures
        fabIcon = Icons.my_location;
        tooltip = 'Center on Current Location';
        break;
      default:
        fabIcon = null;
        tooltip = null;
    }
    if (fabIcon == null) {
      return const SizedBox.shrink();
    }

    return FloatingActionButton(
      mini: true,
      onPressed: () {
        if (index == 0) {
          // Senses page: open filter pane
          showModalBottomSheet(
            context: context,
            builder: (_) => const SenseFilterPane(),
          );
        } else if (index == 1) {
          // Echoes page: pick sense if none selected
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (context) => const SenseSelectionPane(),
          );
        } else if (index == 2) {
          // Get current positions from the PositionManager
          final currentPositions = PositionManager.instance.positions;
          
          // Update the positions provider
          ref.read(positionsProvider.notifier).state = currentPositions;
          
          // If there are positions, center the map on the last one
          if (currentPositions.positions.isNotEmpty) {
            // Get the map controller from our provider (always available as a constant)
            final lastPos = currentPositions.positions.last;
            final mapController = ref.read(mapControllerProvider);
            
            // Pan to the last position's location
            mapController.move(
              LatLng(lastPos.latlng.latitude, lastPos.latlng.longitude),
              18.0, // Keep fixed zoom level
            );
            log.info('FAB: Centered map on last position: ${lastPos.latlng}');
          } else {
            log.info('FAB: No positions to center map on.');  
          }
        } else {
          // TODO: Implement context-specific FAB action for other indices (e.g., index 0)
          log.warning('FAB action not implemented for page $index');
        }
      },
      tooltip: tooltip,
      elevation: 2.0,
      child: Icon(fabIcon),
    );
  }
}
