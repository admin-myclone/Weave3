import 'package:flutter/material.dart';

/// A footer widget that displays content with a subtle background.
class Footer extends StatelessWidget {
  final Widget child;

  const Footer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(12)),
      ),
      child: child,
    );
  }
}
