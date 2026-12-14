import 'package:flutter/material.dart';
import 'package:quran/quran.dart' as quran;
import 'package:sahih_azkar/core/theme/app_spacing.dart';
import 'package:sahih_azkar/core/theme/context_ext.dart';
import 'package:sahih_azkar/core/ui/app_icon_button.dart';
import 'package:sahih_azkar/core/ui/app_top_bar.dart';
import 'package:sahih_azkar/core/ui/linear_progress.dart';
import 'package:sahih_azkar/core/utils/Utils.dart';
import 'package:sahih_azkar/generated/l10n.dart';

import 'widgets/mushaf_page_view.dart';

class QuranReaderContentWidget extends StatelessWidget {
  const QuranReaderContentWidget({
    super.key,
    required this.pageController,
    required this.currentPage,
    required this.isBookmarked,
    required this.showChrome,
    required this.useTextMode,
    required this.onToggleChrome,
    required this.onToggleMode,
    required this.onPageChanged,
    required this.onToggleBookmark,
    required this.onOpenIndex,
  });

  final PageController pageController;
  final int currentPage;
  final bool isBookmarked;
  final bool showChrome;
  final bool useTextMode;
  final VoidCallback onToggleChrome;
  final VoidCallback onToggleMode;
  final ValueChanged<int> onPageChanged;
  final VoidCallback onToggleBookmark;
  final VoidCallback onOpenIndex;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final colors = context.colors;
    final headerInfo = _headerForPage(currentPage);

    return Stack(
      children: [
        Positioned.fill(
          child: PageView.builder(
            controller: pageController,
            itemCount: quran.totalPagesCount,
            onPageChanged: (index) => onPageChanged(index + 1),
            itemBuilder: (_, index) => MushafPageView(
              pageNumber: index + 1,
              useTextMode: useTextMode,
              onTapPage: onToggleChrome,
            ),
          ),
        ),
        AnimatedPositioned(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          top: showChrome ? 0 : -110,
          left: 0,
          right: 0,
          child: IgnorePointer(
            ignoring: !showChrome,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 180),
              opacity: showChrome ? 1 : 0,
              child: Container(
                decoration: BoxDecoration(
                  color: colors.navBg,
                  border: Border(bottom: BorderSide(color: colors.border)),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AppTopBar(
                      title: s.surahPrefix(headerInfo.surahName),
                      subtitle:
                          '${s.quranJuzLabel(headerInfo.juz.toString().replaceArabicNumbers())} • ${currentPage.toString().replaceArabicNumbers()} / ${quran.totalPagesCount.toString().replaceArabicNumbers()}',
                      showBack: true,
                      actions: [
                        AppIconButton(
                          icon: useTextMode
                              ? Icons.image_outlined
                              : Icons.text_fields_rounded,
                          iconColor: useTextMode ? colors.accent : colors.text,
                          backgroundColor:
                              useTextMode ? colors.accentSoft : colors.surface,
                          semanticsLabel: s.quranToggleModeTooltip,
                          onPressed: onToggleMode,
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        AppIconButton(
                          icon: isBookmarked
                              ? Icons.bookmark_rounded
                              : Icons.bookmark_border_rounded,
                          iconColor: isBookmarked ? colors.gold : colors.text,
                          backgroundColor:
                              isBookmarked ? colors.goldSoft : colors.surface,
                          semanticsLabel: s.quranBookmarkTooltip,
                          onPressed: onToggleBookmark,
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        AppIconButton(
                          icon: Icons.format_list_numbered_rtl_rounded,
                          semanticsLabel: s.quranIndexTooltip,
                          onPressed: onOpenIndex,
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsetsDirectional.fromSTEB(
                        AppSpacing.lg,
                        0,
                        AppSpacing.lg,
                        AppSpacing.sm,
                      ),
                      child: LinearProgress(
                        value: currentPage / quran.totalPagesCount,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        AnimatedPositioned(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          bottom: showChrome ? 0 : -64,
          left: 0,
          right: 0,
          child: IgnorePointer(
            ignoring: !showChrome,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 180),
              opacity: showChrome ? 1 : 0,
              child: Container(
                padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: AppSpacing.lg,
                  vertical: AppSpacing.sm,
                ),
                decoration: BoxDecoration(
                  color: colors.navBg,
                  border: Border(top: BorderSide(color: colors.border)),
                ),
                child: Text(
                  '${s.quranPageLabel(currentPage.toString().replaceArabicNumbers())} • ${s.quranJuzLabel(headerInfo.juz.toString().replaceArabicNumbers())}',
                  textAlign: TextAlign.center,
                  style: context.text.titleSmall?.copyWith(color: colors.muted),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  ({String surahName, int juz}) _headerForPage(int page) {
    final data = quran.getPageData(page);
    if (data.isEmpty) {
      return (surahName: quran.getSurahNameArabic(1), juz: 1);
    }
    final first = data.first as Map;
    final surah = (first['surah'] as num).toInt();
    final verse = (first['start'] as num).toInt();
    return (
      surahName: quran.getSurahNameArabic(surah),
      juz: quran.getJuzNumber(surah, verse),
    );
  }
}
