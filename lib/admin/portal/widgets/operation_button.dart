import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weave3/admin/portal/widgets/operation_progress_indicator.dart';

/// A button that handles operation state management for asynchronous operations
class OperationButton extends ConsumerWidget {
  /// A unique operation prefix - will be combined with timestamp for operation ID
  final String operationPrefix;

  /// The icon to display on the button
  final IconData icon;

  /// Optional tooltip text
  final String? tooltip;

  /// The operation to perform when pressed
  final VoidCallback onPressed;

  /// Optional callback when the operation fails
  final void Function(Object error)? onError;

  const OperationButton({
    super.key,
    required this.operationPrefix,
    required this.icon,
    required this.onPressed,
    this.tooltip,
    this.onError,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      child: Icon(icon),
      onTap: () async {
        // Generate a unique operation ID using the prefix and current timestamp
        final operationId =
            '$operationPrefix-${DateTime.now().millisecondsSinceEpoch}';

        try {
          // Start the operation with a unique ID
          ref
              .read(activeOperationsProvider.notifier)
              .startOperation(operationId);

          // Execute the operation
          onPressed();
        } catch (e) {
          onError?.call(e);
        } finally {
          // Complete the operation when done
          ref
              .read(activeOperationsProvider.notifier)
              .completeOperation(operationId);
        }
      },
    );
  }
}
