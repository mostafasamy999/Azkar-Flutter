import 'package:flutter/material.dart';
import 'package:quran/quran.dart' as quran;
import 'package:sahih_azkar/core/theme/context_ext.dart';

import 'mushaf_text_page_view.dart';

class MushafPageView extends StatelessWidget {
  const MushafPageView({
    super.key,
    required this.pageNumber,
    this.useTextMode = false,
    this.onTapPage,
  });

  final int pageNumber;
  final bool useTextMode;
  final VoidCallback? onTapPage;

  /// Warm classic Mushaf paper (#FBF5E4) matching physical Madani Mushaf pages.
  static const Color _lightPaperColor = Color(0xFFFBF5E4);

  /// Color inversion matrix for rendering dark-ink Mushaf pages in dark mode.
  static const ColorFilter _darkInvertFilter = ColorFilter.matrix(<double>[
    -0.90, 0, 0, 0, 242,
    0, -0.90, 0, 0, 239,
    0, 0, -0.90, 0, 233,
    0, 0, 0, 1, 0,
  ]);

  static String assetPathForPage(int pageNumber) {
    final padded = pageNumber
        .clamp(1, quran.totalPagesCount)
        .toString()
        .padLeft(3, '0');
    return 'assets/quran_pages/$padded.webp';
  }

  @override
  Widget build(BuildContext context) {
    if (useTextMode) {
      return MushafTextPageView(
        pageNumber: pageNumber,
        onTapPage: onTapPage,
      );
    }

    final colors = context.colors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final spineOnLeft = pageNumber.isOdd;

    final image = Image.asset(
      assetPathForPage(pageNumber),
      fit: BoxFit.fill,
      width: double.infinity,
      height: double.infinity,
      filterQuality: FilterQuality.high,
      gaplessPlayback: true,
      color: isDark ? null : _lightPaperColor,
      colorBlendMode: isDark ? null : BlendMode.multiply,
      errorBuilder: (context, _, _) => MushafTextPageView(
        pageNumber: pageNumber,
        onTapPage: onTapPage,
      ),
    );

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTapPage,
      child: ColoredBox(
        color: isDark ? colors.surface : _lightPaperColor,
        child: Stack(
          children: [
            Positioned.fill(
              child: InteractiveViewer(
                minScale: 1.0,
                maxScale: 3.0,
                child: Padding(
                  padding: const EdgeInsetsDirectional.symmetric(
                    horizontal: 6,
                    vertical: 4,
                  ),
                  child: SizedBox.expand(
                    child: isDark
                        ? ColorFiltered(
                            colorFilter: _darkInvertFilter,
                            child: image,
                          )
                        : image,
                  ),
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
                        Colors.black.withValues(alpha: isDark ? 0.35 : 0.16),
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
}
