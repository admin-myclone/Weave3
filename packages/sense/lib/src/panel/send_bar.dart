import 'package:flutter/material.dart';

class SendBar extends StatelessWidget {
  final VoidCallback? onSend;
  final VoidCallback? onCancel;

  const SendBar({super.key, this.onSend, this.onCancel});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        FloatingActionButton.small(
          heroTag: 'send_button',
          onPressed: onSend,
          child: const Icon(Icons.send),
        ),
        const SizedBox(width: 8),
        FloatingActionButton.small(
          heroTag: 'cancel_button',
          onPressed: onCancel,
          child: const Icon(Icons.cancel),
        ),
      ],
    );
  }
}
