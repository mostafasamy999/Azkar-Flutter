import 'package:flutter/material.dart';
import 'package:quran/quran.dart' as quran;
import 'package:sahih_azkar/core/theme/context_ext.dart';
import 'package:sahih_azkar/core/ui/error_view.dart';
import 'package:sahih_azkar/generated/l10n.dart';

class MushafPageView extends StatelessWidget {
  const MushafPageView({
    super.key,
    required this.pageNumber,
    this.onTapPage,
  });

  final int pageNumber;
  final VoidCallback? onTapPage;

  /// Warm classic Mushaf parchment (#F5ECD7) matching printed Madani Mushaf paper.
  static const Color _lightPaperColor = Color(0xFFF5ECD7);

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
    final colors = context.colors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final spineOnLeft = pageNumber.isOdd;

    final image = Image.asset(
      assetPathForPage(pageNumber),
      fit: BoxFit.contain,
      width: double.infinity,
      height: double.infinity,
      filterQuality: FilterQuality.high,
      gaplessPlayback: true,
      color: isDark ? null : _lightPaperColor,
      colorBlendMode: isDark ? null : BlendMode.multiply,
      errorBuilder: (context, _, _) => ErrorView(
        message: S.of(context).errorGeneric,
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
                    horizontal: 4,
                    vertical: 4,
                  ),
                  child: Center(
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
            // Softer open-book spine shadow on the inner binding edge.
            Positioned(
              top: 0,
              bottom: 0,
              left: spineOnLeft ? 0 : null,
              right: spineOnLeft ? null : 0,
              width: 36,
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
                      stops: const [0.0, 0.35, 1.0],
                      colors: [
                        Colors.black.withValues(alpha: isDark ? 0.38 : 0.18),
                        Colors.black.withValues(alpha: isDark ? 0.14 : 0.06),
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
