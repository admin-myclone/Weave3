import 'dart:convert';
import 'package:block_chain/core/block_ext.dart';
import 'package:block_chain/core/chain.dart';
import 'package:block_chain/core/sense_ext.dart';
import 'package:common/stable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weave3/admin/portal/widgets/sense_proto_view/sense_proto_view_header.dart';
import 'package:weave_proto/tether/v1/schema.pb.dart';

class SenseProtoView extends ConsumerStatefulWidget {
  const SenseProtoView({
    super.key,
    required this.block,
    required this.senseIndex,
  });

  final BlockExt block;
  final int senseIndex;

  @override
  ConsumerState<SenseProtoView> createState() => _SenseProtoViewState();
}

class _SenseProtoViewState extends ConsumerState<SenseProtoView> {
  String _prettyJson = '';
  late SenseExt _sense;

  @override
  void initState() {
    super.initState();
    // Fetch data and calculate JSON once on initialization
    _calculateJson();
  }

  void _calculateJson() {
    final block = widget.block;
    final senseIndex = widget.senseIndex;

    // Fetch the blob and specific sense
    final blob = Chain.instance.getBlob(block.peher);
    assert(senseIndex < blob.senses.length,
        'Sense index $senseIndex out of bounds for blob with ${blob.senses.length} senses');
    final sense = blob.senses[senseIndex];

    // Calculate prettyJson
    final stableJson = Stable.json(sense.naked.metadata);
    final jsonMap = json.decode(stableJson) as Map<String, dynamic>;
    if (sense.type == Sense_Type.TYPE_HEALTH) {
      jsonMap.remove('summary');
    }
    _prettyJson = const JsonEncoder.withIndent('  ').convert(jsonMap);
    _sense = sense; // Calculate and store sense stamp
  }

  Color _getDividerColor() {
    switch (_sense.echoStatus) {
      case Sense_EchoStatus.ECHO_STATUS_UNSPECIFIED:
        return Colors.grey;
      case Sense_EchoStatus.ECHO_STATUS_SUCCESS:
        return Colors.green;
      case Sense_EchoStatus.ECHO_STATUS_FAILURE:
        return Colors.red;
      default:
        return Colors.grey; // Default or unhandled status
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      // Allow this column to expand vertically to fill the PageView page
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SenseProtoViewHeader(
          blockIndex: widget.block.index,
          senseIndex: widget.senseIndex,
          sense: _sense,
        ),
        Divider(color: _getDividerColor()), // Apply dynamic color
        // Make JSON scrollable within its pane if needed
        Expanded(
          child: SingleChildScrollView(
            child: SelectableText(
              _prettyJson, // Use the state variable
              style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
            ),
          ),
        ),
      ],
    );
  }
}
