import 'package:flutter/material.dart';

import '../theme/app_typography.dart';
import '../theme/context_ext.dart';
import '../theme/reading_scale.dart';
import '../utils/Utils.dart';
import 'footnote_chip.dart';

class ReadingText extends StatelessWidget {
  const ReadingText({
    super.key,
    required this.text,
    this.scale,
    this.isQuran = false,
    this.color,
    this.textAlign = TextAlign.start,
    this.maxLines,
    this.overflow,
    this.onFootnoteTap,
  });

  final String text;
  final ReadingScale? scale;
  final bool isQuran;
  final Color? color;
  final TextAlign textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final ValueChanged<String>? onFootnoteTap;

  static final RegExp _footnoteRegex = RegExp(r'\((\d+)\)');

  @override
  Widget build(BuildContext context) {
    final resolvedScale = scale ?? context.readingScale;
    final resolvedColor = color ?? context.colors.text;
    final style = isQuran
        ? AppTypography.quran(resolvedScale, color: resolvedColor)
        : AppTypography.reading(resolvedScale, color: resolvedColor);

    final matches = _footnoteRegex.allMatches(text);
    if (matches.isEmpty) {
      return Text(
        text.replaceArabicNumbers(),
        style: style,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
      );
    }

    final spans = <InlineSpan>[];
    var cursor = 0;

    for (final match in matches) {
      if (match.start > cursor) {
        spans.add(
          TextSpan(
            text: text.substring(cursor, match.start).replaceArabicNumbers(),
            style: style,
          ),
        );
      }
      final numStr = match.group(1) ?? '';
      spans.add(
        WidgetSpan(
          alignment: PlaceholderAlignment.middle,
          child: Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 2),
            child: FootnoteChip(
              number: numStr,
              onTap: onFootnoteTap == null ? null : () => onFootnoteTap!(numStr),
            ),
          ),
        ),
      );
      cursor = match.end;
    }

    if (cursor < text.length) {
      spans.add(
        TextSpan(
          text: text.substring(cursor).replaceArabicNumbers(),
          style: style,
        ),
      );
    }

    return Text.rich(
      TextSpan(children: spans),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow ?? TextOverflow.clip,
    );
  }
}
