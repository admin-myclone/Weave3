import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// Top-level helper function to truncate strings
String truncateString(String text, int frontChars, int backChars) {
  if (text.length <= frontChars + backChars + 3) {
    return text;
  }
  return '${text.substring(0, frontChars)}...${text.substring(text.length - backChars)}';
}

/// A widget that displays a truncated text with a tooltip and copy functionality.
class TruncatedText extends StatelessWidget {
  final String fullText;
  final String tooltipPrefix;
  final int frontChars;
  final int backChars;

  const TruncatedText({
    super.key,
    required this.fullText,
    required this.tooltipPrefix,
    this.frontChars = 8,
    this.backChars = 7,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onLongPress: () {
        Clipboard.setData(ClipboardData(text: fullText));
        HapticFeedback.mediumImpact();
      },
      child: Tooltip(
        message: 'Copied $tooltipPrefix',
        child: Text(
          truncateString(fullText, frontChars, backChars),
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
        ),
      ),
    );
  }
}
