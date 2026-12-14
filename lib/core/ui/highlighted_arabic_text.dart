import 'package:flutter/material.dart';

import '../theme/context_ext.dart';

class HighlightedArabicText extends StatelessWidget {
  const HighlightedArabicText({
    super.key,
    required this.text,
    required this.matchStart,
    required this.matchEnd,
    this.maxLines = 3,
    this.style,
  });

  final String text;
  final int matchStart;
  final int matchEnd;
  final int maxLines;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final baseStyle = style ?? context.text.bodyMedium?.copyWith(color: colors.text);

    final snippet = _buildWindowedSnippet();
    final localStart = snippet.localStart.clamp(0, snippet.text.length);
    final localEnd = snippet.localEnd.clamp(localStart, snippet.text.length);

    return Text.rich(
      TextSpan(
        style: baseStyle,
        children: [
          if (localStart > 0) TextSpan(text: snippet.text.substring(0, localStart)),
          TextSpan(
            text: snippet.text.substring(localStart, localEnd),
            style: baseStyle?.copyWith(
              backgroundColor: colors.highlight,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (localEnd < snippet.text.length)
            TextSpan(text: snippet.text.substring(localEnd)),
        ],
      ),
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
    );
  }

  ({String text, int localStart, int localEnd}) _buildWindowedSnippet() {
    const beforeWindow = 40;
    const afterWindow = 100;

    final start = (matchStart - beforeWindow).clamp(0, text.length);
    final end = (matchEnd + afterWindow).clamp(0, text.length);

    final prefix = start > 0 ? '…' : '';
    final suffix = end < text.length ? '…' : '';
    final slice = text.substring(start, end).replaceAll('\n', ' ');

    return (
      text: '$prefix$slice$suffix',
      localStart: (matchStart - start) + prefix.length,
      localEnd: (matchEnd - start) + prefix.length,
    );
  }
}
