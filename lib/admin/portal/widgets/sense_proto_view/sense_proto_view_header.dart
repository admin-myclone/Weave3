import 'package:block_chain/core/sense_ext.dart';
import 'package:flutter/material.dart';
import 'package:weave3/admin/portal/widgets/truncated_text.dart';
import 'package:weave_proto/tether/v1/schema.pb.dart';

class SenseProtoViewHeader extends StatefulWidget {
  final int blockIndex;
  final int senseIndex;
  final SenseExt sense;

  const SenseProtoViewHeader({
    super.key,
    required this.blockIndex,
    required this.senseIndex,
    required this.sense,
  });

  @override
  State<SenseProtoViewHeader> createState() => SenseProtoViewHeaderState();
}

class SenseProtoViewHeaderState extends State<SenseProtoViewHeader> {
  // New helper function for short origin text
  String _getOriginShortText(Sense_Origin origin) {
    switch (origin) {
      case Sense_Origin.ORIGIN_USER:
        return 'USER';
      case Sense_Origin.ORIGIN_CLONE:
        return 'CLONE';
      case Sense_Origin.ORIGIN_SYSTEM:
        return 'SYSTEM';
      case Sense_Origin.ORIGIN_UNSPECIFIED:
      default:
        return 'N/A'; // Or perhaps 'UNSP'? Let's use N/A for clarity.
    }
  }

  @override
  Widget build(BuildContext context) {
    const iconSize = 16.0;

    final indexWidget = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.format_list_numbered, size: iconSize),
        const SizedBox(width: 4),
        Text('${widget.blockIndex}/${widget.senseIndex}'),
      ],
    );

    final hashWidget = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.tag, size: iconSize),
        const SizedBox(width: 4),
        Flexible(
          child: TruncatedText(
            fullText: widget.sense.hash,
            tooltipPrefix: 'Hash',
          ),
        ),
      ],
    );

    // Row 2 Widgets
    final originWidget = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.label_outline, size: iconSize),
        const SizedBox(width: 4),
        Text(_getOriginShortText(widget.sense.origin)),
      ],
    );

    final pathWidget = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.route_outlined, size: iconSize),
        const SizedBox(width: 4),
        Flexible(
          child: TruncatedText(
            fullText: widget.sense.path,
            tooltipPrefix: 'Path',
          ),
        ),
      ],
    );

    return DefaultTextStyle(
      style: Theme.of(context).textTheme.bodySmall!,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left Column (40%)
          Flexible(
            flex: 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                indexWidget,
                const SizedBox(height: 4),
                originWidget,
              ],
            ),
          ),
          const SizedBox(width: 8), // Spacing between columns
          // Right Column (60%)
          Flexible(
            flex: 6,
            child: Column(
              // Change alignment to stretch
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                pathWidget,
                const SizedBox(height: 4),
                hashWidget,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
