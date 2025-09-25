import 'package:block_chain/core/sense_ext.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// A widget that displays the footer for a sense.
class SenseFooter extends StatelessWidget {
  static final DateFormat dateFormat = DateFormat('dd MMM yyyy HH:mm:ss');
  final SenseExt sense;

  // Constructor
  const SenseFooter({super.key, required this.sense});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        // Use a proper list-if for conditional children
        children: [
          sense.stamp(),
          const WidgetSpan(child: SizedBox(width: 4)),
          TextSpan(
            text: dateFormat.format(sense.updatedAt),
            style: Theme.of(context).textTheme.labelSmall,
          ),
        ],
      ),
    );
  }
}
