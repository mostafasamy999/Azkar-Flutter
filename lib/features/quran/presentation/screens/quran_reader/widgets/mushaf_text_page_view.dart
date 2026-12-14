import 'package:flutter/material.dart';
import 'package:quran/quran.dart' as quran;
import 'package:sahih_azkar/core/theme/app_radius.dart';
import 'package:sahih_azkar/core/theme/app_spacing.dart';
import 'package:sahih_azkar/core/theme/app_typography.dart';
import 'package:sahih_azkar/core/theme/context_ext.dart';
import 'package:sahih_azkar/generated/l10n.dart';

/// Full-bleed open-book Mushaf page theme in KFGQPC Uthmanic Hafs script:
/// warm cream paper, subtle book-spine shadow on the binding edge, edge-to-edge
/// calligraphy, and Lafz al-Jalalah (الله) highlighted in crimson red.
class MushafTextPageView extends StatelessWidget {
  const MushafTextPageView({
    super.key,
    required this.pageNumber,
    this.onTapPage,
  });

  final int pageNumber;
  final VoidCallback? onTapPage;

  static const Color _paperLight = Color(0xFFFBF5E4);
  static const Color _inkLight = Color(0xFF1A1712);
  static const Color _allahRedLight = Color(0xFFC62828);
  static const Color _allahRedDark = Color(0xFFEF5350);
  static const Color _goldFrameLight = Color(0xFF8C7335);
  static const Color _goldFillLight = Color(0xFFF3E8C8);

  /// Matches Lafz al-Jalalah (الله / ٱللَّه / لِلَّهِ / بِٱللَّهِ / وَٱللَّهُ / تَٱللَّهِ / اللَّهُمَّ).
  static final RegExp _allahRegex = RegExp(
    r'(?:^|(?<=\s))[\u0648\u0641\u0628\u0644\u062A\u0623\u0633]?[\u064B-\u065F\u0670\u06D6-\u06ED]*'
    r'[\u0627\u0671\u0644][\u064B-\u065F\u0670\u06D6-\u06ED]*'
    r'\u0644[\u064B-\u065F\u0670\u06D6-\u06ED]*'
    r'\u0644?[\u064B-\u065F\u0670\u06D6-\u06ED]*'
    r'\u0647[\u064B-\u065F\u0670\u06D6-\u06ED]*'
    r'(?:\u0645[\u064B-\u065F\u0670\u06D6-\u06ED]*)?(?=\s|$)',
  );

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final paperColor = isDark ? colors.surface : _paperLight;
    final inkColor = isDark ? colors.text : _inkLight;
    final allahColor = isDark ? _allahRedDark : _allahRedLight;
    final goldBorder = isDark ? colors.gold : _goldFrameLight;
    final goldFill = isDark ? colors.goldSoft : _goldFillLight;

    final baseStyle = AppTypography.quran(
      context.readingScale,
      color: inkColor,
    ).copyWith(fontSize: _fontSizeForScale(context), height: 2.05);
    final allahStyle = baseStyle.copyWith(color: allahColor);

    final sections = quran.getPageData(pageNumber);
    // Odd Mushaf pages sit on the right of a spread (spine on left);
    // even pages sit on the left (spine on right).
    final spineOnLeft = pageNumber.isOdd;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTapPage,
      child: ColoredBox(
        color: paperColor,
        child: Stack(
          children: [
            Positioned.fill(
              child: SingleChildScrollView(
                padding: const EdgeInsetsDirectional.fromSTEB(
                  AppSpacing.md,
                  AppSpacing.md,
                  AppSpacing.md,
                  AppSpacing.xl,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: sections.map((raw) {
                    final map = raw as Map;
                    final surah = (map['surah'] as num).toInt();
                    final start = (map['start'] as num).toInt();
                    final end = (map['end'] as num).toInt();
                    final isSurahStart = start == 1;
                    final showBasmala = isSurahStart && surah != 1 && surah != 9;

                    final buffer = StringBuffer();
                    for (var ayah = start; ayah <= end; ayah++) {
                      buffer.write(quran.getVerse(surah, ayah));
                      buffer.write(' ${quran.getVerseEndSymbol(ayah)} ');
                    }

                    return Padding(
                      padding: const EdgeInsetsDirectional.only(
                        bottom: AppSpacing.sm,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (isSurahStart) ...[
                            Container(
                              padding: const EdgeInsetsDirectional.symmetric(
                                horizontal: AppSpacing.md,
                                vertical: AppSpacing.sm,
                              ),
                              decoration: BoxDecoration(
                                color: goldFill,
                                borderRadius: BorderRadius.circular(
                                  AppRadius.sm,
                                ),
                                border: Border.all(
                                  color: goldBorder,
                                  width: 1.5,
                                ),
                              ),
                              child: Text(
                                s.surahPrefix(quran.getSurahNameArabic(surah)),
                                textAlign: TextAlign.center,
                                style: context.text.titleLarge?.copyWith(
                                  color: inkColor,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            const SizedBox(height: AppSpacing.sm),
                          ],
                          if (showBasmala) ...[
                            Text.rich(
                              TextSpan(
                                children: _buildHighlightedSpans(
                                  quran.basmala,
                                  baseStyle,
                                  allahStyle,
                                ),
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: AppSpacing.xs),
                          ],
                          Text.rich(
                            TextSpan(
                              children: _buildHighlightedSpans(
                                buffer.toString().trim(),
                                baseStyle,
                                allahStyle,
                              ),
                            ),
                            textAlign: TextAlign.justify,
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
            // Subtle open-book spine shadow on the inner binding edge.
            Positioned(
              top: 0,
              bottom: 0,
              left: spineOnLeft ? 0 : null,
              right: spineOnLeft ? null : 0,
              width: 22,
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: spineOnLeft
                          ? Alignment.centerLeft
                          : Alignment.centerRight,
                      end: spineOnLeft
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      colors: [
                        Colors.black.withValues(alpha: isDark ? 0.35 : 0.14),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  double _fontSizeForScale(BuildContext context) {
    return switch (context.readingScale) {
      _ when context.readingScale.index == 0 => 21.0,
      _ when context.readingScale.index == 2 => 28.0,
      _ => 24.5,
    };
  }

  static List<TextSpan> _buildHighlightedSpans(
    String text,
    TextStyle baseStyle,
    TextStyle allahStyle,
  ) {
    final spans = <TextSpan>[];
    var cursor = 0;
    for (final match in _allahRegex.allMatches(text)) {
      if (match.start > cursor) {
        spans.add(
          TextSpan(
            text: text.substring(cursor, match.start),
            style: baseStyle,
          ),
        );
      }
      spans.add(
        TextSpan(
          text: text.substring(match.start, match.end),
          style: allahStyle,
        ),
      );
      cursor = match.end;
    }
    if (cursor < text.length) {
      spans.add(TextSpan(text: text.substring(cursor), style: baseStyle));
    }
    return spans;
  }
}
