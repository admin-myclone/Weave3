import 'package:flutter/material.dart';
import 'package:leveled_logger/leveled_logger.dart';
import 'package:weave3/admin/portal/widgets/truncated_text.dart';
import 'package:weave_proto/google/protobuf/struct.pb.dart';
import 'package:weave_proto/tether/v1/health.pb.dart';

class HealthDataViewer extends StatelessWidget {
  const HealthDataViewer({
    super.key,
    required this.healthData,
    required this.struct,
  });

  static final log = Logger('HealthDataViewer');

  final HealthData healthData;
  final Struct struct;

  @override
  Widget build(BuildContext context) {
    // Try to get summary data
    final summary = struct.fields['summary']!.structValue;
    final startTime = struct.fields['start-time']?.stringValue;
    final endTime = struct.fields['end-time']?.stringValue;

    if (startTime == null || endTime == null) {
      return const Center(child: Text('No health summary data available'));
    }

    // Track available device names
    final deviceNames = summary.fields.keys.toList();
    if (deviceNames.isEmpty) {
      return const Center(child: Text('No health devices found'));
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: deviceNames.length,
      itemBuilder: (context, index) {
        final deviceName = deviceNames[index];
        final deviceData = summary.fields[deviceName]?.structValue;
        if (deviceData == null) return const SizedBox.shrink();
        return _buildDeviceCard(
          context,
          deviceName,
          deviceData,
        );
      },
    );
  }

  Widget _buildDeviceCard(
    BuildContext context,
    String deviceName,
    Struct deviceData,
  ) {
    final dataTypes = deviceData.fields.keys.toList();
    final header = Container(
      color: Theme.of(context).colorScheme.surfaceContainer.withAlpha(128),
      child: TruncatedText(
          fullText: deviceName,
          tooltipPrefix: 'Device',
          frontChars: 18,
          backChars: 12),
    );
    final children = dataTypes.map((dataType) {
      final dataPoints = deviceData.fields[dataType]?.listValue;
      if (dataPoints == null) return const SizedBox.shrink();
      return _buildDataTypeCard(context, dataType, dataPoints);
    }).toList();
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [header, ...children],
      ),
    );
  }

  Widget _buildDataTypeCard(
      BuildContext context, String dataType, ListValue dataPoints) {
    // Parse type and unit from combined string
    final parts = dataType.split('/');
    final type = parts.isNotEmpty ? parts[0] : 'Unknown';
    final unit = parts.length > 1 ? parts[1] : '';

    // Create data map indexed by time index (0-14)
    final dataMap = <int, double>{};

    // Extract data points
    for (final point in dataPoints.values) {
      final pointStruct = point.structValue;
      final index = (pointStruct.fields['i']?.numberValue ?? 0).toInt();
      final value = pointStruct.fields['value']?.numberValue;

      if (value != null && index >= 0 && index < 15) {
        dataMap[index] = value.toDouble();
      }
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            style: const TextStyle(
              fontSize: 9,
              color: Colors.black,
            ),
            children: [
              TextSpan(
                text: type,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 9,
                ),
              ),
              const TextSpan(text: ' | '),
              TextSpan(text: unit),
            ],
          ),
        ),
        if (dataMap.isNotEmpty) ...[
          // Make table horizontally scrollable but fixed height
          SizedBox(
            height: 60, // Fixed height to prevent overflow
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columnSpacing: 8, // Reduced spacing
                headingRowHeight: 28, // Smaller header height
                dataRowMinHeight: 32, // Smaller row height
                dataRowMaxHeight: 32,
                horizontalMargin: 10, // Reduced margin
                columns: List.generate(15, (index) {
                  return DataColumn(
                    label: Text(
                      index.toString(),
                      style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 9,
                          fontFamily: 'monospace'),
                    ),
                  );
                }),
                rows: [
                  DataRow(
                    cells: List.generate(15, (index) {
                      final value = dataMap[index];
                      return DataCell(
                        Text(
                          value != null ? value.toStringAsFixed(2) : '-',
                          style: TextStyle(
                            color: value != null
                                ? Colors.black
                                : Colors.grey.shade400,
                            fontSize: 9, // Smaller text
                            fontFamily: 'monospace',
                          ),
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ),
          ),
        ] else ...[
          const Center(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Text('No data points available'),
            ),
          )
        ]
      ],
    );
  }
}
