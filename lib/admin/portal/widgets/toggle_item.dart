import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';

class ToggleItem extends StatelessWidget {
  final bool isOn;
  final void Function(bool isOn) onToggle;
  final Widget child;

  const ToggleItem({
    super.key,
    required this.isOn,
    required this.onToggle,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onToggle(!isOn),
      child: DottedBorder(
        borderType: BorderType.RRect,
        radius: const Radius.circular(8.0),
        color: theme.colorScheme.outlineVariant,
        dashPattern: isOn ? const [1, 0] : const [4, 4],
        padding: const EdgeInsets.all(4.0),
        child: AspectRatio(
          aspectRatio: 1,
          child: Container(
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainer.withAlpha(128),
              borderRadius: BorderRadius.circular(6.0),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6.0),
              child: Padding(
                padding: const EdgeInsets.all(4.0),
                child: child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
