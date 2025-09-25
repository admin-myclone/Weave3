import 'dart:async';
import 'package:flutter/material.dart';
import 'package:weave_annotations/weave_annotations.dart';

class TelemetryScreen extends StatefulWidget {
  const TelemetryScreen({super.key});

  static const routeName = '/telemetry';

  @override
  State<TelemetryScreen> createState() => _TelemetryScreenState();
}

class _TelemetryScreenState extends State<TelemetryScreen> {
  Timer? _refreshTimer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _refreshTimer?.cancel();
    // Refresh state every second to update telemetry readings
    _refreshTimer = Timer.periodic(
      const Duration(seconds: 1),
      (_) {
        if (mounted) {
          setState(() {});
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final tags = TelemetryData.getAllTags();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Telemetry'),
        actions: [
          // Manual refresh button
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh Data',
            onPressed: () => setState(() {}), // Trigger rebuild
          ),
          // Clear telemetry data button
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            tooltip: 'Clear Data',
            onPressed: () {
              TelemetryData.clear();
              setState(() {}); // Update view after clearing
            },
          ),
        ],
      ),
      body: tags.isEmpty
          ? const Center(
              child: Text('No telemetry data yet'),
            )
          : ListView.builder(
              itemCount: tags.length,
              itemBuilder: (context, index) {
                final tag = tags[index];
                final measurements = TelemetryData.getMeasurements(tag);
                if (measurements.isEmpty) {
                  // Should not happen if getAllTags returned this tag, but safety first
                  return ListTile(title: Text('$tag (No data)'));
                }
                final avgDuration = TelemetryData.getAverageDuration(tag);

                // Determine color based on comparison with average
                final lastDuration = measurements.last.elapsed;
                final color = lastDuration > avgDuration ? Colors.red : Colors.green;

                return ListTile(
                  title: Text(tag),
                  subtitle: Text(
                    'Count: ${measurements.length}, ' //
                    'Avg: ${avgDuration.inMilliseconds}ms',
                  ),
                  trailing: Text(
                    '${lastDuration.inMilliseconds}ms',
                    style: TextStyle(color: color, fontWeight: FontWeight.bold),
                  ),
                );
              },
            ),
    );
  }
}
