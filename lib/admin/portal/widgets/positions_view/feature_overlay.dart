import 'package:flutter/material.dart';

import 'package:weave_proto/tether/v1/positions.pb.dart' as tether;

/// Widget to display the feature overlay with information
class FeatureOverlay extends StatefulWidget {
  /// Geo features data to display
  final List<Map<String, dynamic>> features;

  /// Position data associated with the map
  final tether.Positions positions;

  const FeatureOverlay({
    super.key,
    required this.features,
    required this.positions,
  });

  @override
  State<FeatureOverlay> createState() => _FeatureOverlayState();
}

class _FeatureOverlayState extends State<FeatureOverlay> {
  @override
  void initState() {
    super.initState();
  }

  /// Format duration as minutes and seconds (like 5m30s)
  String _formatDuration(int seconds) {
    if (seconds < 60) return '${seconds}s';

    final min = seconds ~/ 60;
    final sec = seconds % 60;
    return '$min${sec > 0 ? "m${sec}s" : "m"}';
  }

  @override
  Widget build(BuildContext context) {
    // Calculate duration in seconds
    final firstPosition = widget.positions.positions.first;
    final lastPosition = widget.positions.positions.last;
    final durationSeconds =
        (lastPosition.timestamp.seconds - firstPosition.timestamp.seconds)
            .toInt();

    // Format duration for display
    final durationText = _formatDuration(durationSeconds);

    return Container(
      color: Colors.black.withAlpha(128),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RichText(
            text: TextSpan(
              style: const TextStyle(color: Colors.white, fontSize: 13),
              children: [
                TextSpan(text: 'Pos: ${widget.positions.positions.length}   '),
                TextSpan(text: 'Dur: $durationText   '),
                TextSpan(text: 'Feat: ${widget.features.length}'),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              itemCount: widget.features.length,
              itemBuilder: (context, index) {
                final feature = widget.features[index];
                final name = feature['name'] as String? ?? 'Unnamed';
                final types = feature['types'] as List? ?? [];
                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.black.withAlpha(180),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (types.isNotEmpty)
                        Text(
                          'Types: ${types.join(', ')}',
                          style: const TextStyle(
                            color: Colors.white70,
                          ),
                        ),
                      Text(
                        'Index: $index',
                        style: const TextStyle(
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
