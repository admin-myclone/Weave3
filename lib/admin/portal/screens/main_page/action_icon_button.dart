import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weave3/admin/portal/screens/main_page/main_page.dart';
import 'package:weave3/admin/portal/widgets/toggle_item.dart';

/// A reusable toggle button widget that can be used with icons or text
class ToggleButton extends StatelessWidget {
  /// Whether the button is currently toggled on
  final bool isOn;

  /// Callback when the button is toggled
  final Function(bool) onToggle;

  /// The content to display inside the button
  final Widget child;

  /// Creates a toggle button
  const ToggleButton({
    super.key,
    required this.isOn,
    required this.onToggle,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 36,
      height: 36,
      child: ToggleItem(
        isOn: isOn,
        onToggle: onToggle,
        child: child,
      ),
    );
  }
}

/// A widget that displays an icon button with toggle functionality.
/// A toggle button specifically for text labels
class ToggleTextButton extends StatefulWidget {
  /// The text to display
  final String text;

  /// The text style to use
  final TextStyle? style;

  /// Whether the button is toggled on
  final bool isOn;

  /// Callback when toggled
  final Function(bool) onToggle;

  /// Creates a toggle text button
  const ToggleTextButton({
    super.key,
    required this.text,
    this.style,
    required this.isOn,
    required this.onToggle,
  });

  @override
  State<ToggleTextButton> createState() => _ToggleTextButtonState();
}

class _ToggleTextButtonState extends State<ToggleTextButton> {
  bool _isOn = false;

  @override
  void initState() {
    super.initState();
    _isOn = widget.isOn;
  }

  @override
  Widget build(BuildContext context) {
    return ToggleButton(
      isOn: _isOn,
      onToggle: (isOn) {
        setState(() => _isOn = isOn);
        widget.onToggle(isOn);
      },
      child: Text(widget.text, style: widget.style),
    );
  }
}

class ActionIconButton extends ConsumerWidget {
  final IconData icon;
  final Color? color;
  final VoidCallback onPressed;
  final int targetIndex;

  const ActionIconButton({
    super.key,
    required this.icon,
    this.color,
    required this.onPressed,
    required this.targetIndex,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Derive selection state directly from the provider
    final isSelected = ref.watch(
      indexProvider.select((currentIndex) => currentIndex == targetIndex),
    );

    // Create the appropriate child widget based on icon
    return ToggleButton(
      isOn: isSelected,
      onToggle: (isOn) {
        ref.read(indexProvider.notifier).state = targetIndex;
        onPressed();
      },
      child: IconButton(
        padding: EdgeInsets.zero,
        iconSize: 20.0,
        icon: Icon(icon, color: color),
        onPressed: null, // Disable IconButton's own handler
      ),
    );
  }
}
