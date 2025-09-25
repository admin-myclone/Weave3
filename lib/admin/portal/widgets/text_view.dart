import 'package:flutter/material.dart';

/// A widget that displays text content.
class TextView extends StatelessWidget {
  const TextView({
    super.key,
    required this.data,
  });

  final String data;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: Text(
        data,
        style: const TextStyle(fontFamily: 'monospace'),
        overflow: TextOverflow.ellipsis, // Prevent long text overflow
        maxLines: 5, // Limit visible lines initially
      ),
    );
  }
}
