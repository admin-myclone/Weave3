import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pretty_logger/pretty_logger.dart';
import 'package:weave3/admin/portal/screens/geo_features_page/providers.dart';
import 'package:weave_proto/tether/v1/geo.pb.dart';

/// A widget that displays a list of GeoFeatures for a selected tile.
class FeaturesList extends ConsumerWidget {
  final int tileId;

  const FeaturesList({super.key, required this.tileId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final featuresAsync = ref.watch(tileFeaturesProvider(tileId));

    return Container(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.grey[300]!)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: featuresAsync.when(
              data: (features) {
                if (features.features.isEmpty) {
                  return const Center(
                    child: Text('No features found for this tile'),
                  );
                }

                return ListView.builder(
                  itemCount: features.features.length,
                  itemBuilder: (context, index) {
                    final feature = features.features[index];
                    final isSelected =
                        ref.watch(selectedFeatureProvider).contains(feature);

                    return ListTile(
                      title: Text(feature.name),
                      subtitle: Text(
                        'Types: ${feature.types.join(", ")}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      leading: Checkbox(
                        value: isSelected,
                        activeColor: Colors.indigo,
                        onChanged: (_) {
                          final currentSelectedFeatures =
                              ref.read(selectedFeatureProvider);
                          final newSelectedFeatures =
                              Set<GeoFeature>.from(currentSelectedFeatures);
                          if (newSelectedFeatures.contains(feature)) {
                            newSelectedFeatures.remove(feature);
                          } else {
                            log.info(feature);
                            newSelectedFeatures.add(feature);
                          }
                          ref.read(selectedFeatureProvider.notifier).state =
                              newSelectedFeatures;
                        },
                      ),
                      // No trailing icon needed
                      onTap: () {
                        final currentSelectedFeatures =
                            ref.read(selectedFeatureProvider);
                        final newSelectedFeatures =
                            Set<GeoFeature>.from(currentSelectedFeatures);
                        if (newSelectedFeatures.contains(feature)) {
                          newSelectedFeatures.remove(feature);
                        } else {
                          log.info(feature);
                          newSelectedFeatures.add(feature);
                        }
                        ref.read(selectedFeatureProvider.notifier).state =
                            newSelectedFeatures;
                      },
                      selected: isSelected,
                      selectedTileColor: Colors.indigo.withValues(alpha: 0.1),
                    );
                  },
                );
              },
              loading: () => const Center(
                child: CircularProgressIndicator(),
              ),
              error: (error, stackTrace) => Center(
                child: Text('Error loading features: $error'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
