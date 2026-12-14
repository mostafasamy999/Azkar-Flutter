import 'package:flutter/material.dart';
import 'package:quran/quran.dart' as quran;
import 'package:sahih_azkar/core/theme/app_spacing.dart';
import 'package:sahih_azkar/core/theme/context_ext.dart';
import 'package:sahih_azkar/core/ui/app_card.dart';
import 'package:sahih_azkar/core/ui/app_chip.dart';
import 'package:sahih_azkar/core/ui/app_segmented_tabs.dart';
import 'package:sahih_azkar/core/ui/app_top_bar.dart';
import 'package:sahih_azkar/core/ui/empty_view.dart';
import 'package:sahih_azkar/core/utils/ArabicNormalizer.dart';
import 'package:sahih_azkar/core/utils/Utils.dart';
import 'package:sahih_azkar/features/quran/presentation/bloc/quran_progress_state.dart';
import 'package:sahih_azkar/generated/l10n.dart';

import 'widgets/juz_list_tile.dart';
import 'widgets/surah_list_tile.dart';

class QuranIndexContentWidget extends StatelessWidget {
  const QuranIndexContentWidget({
    super.key,
    required this.progressState,
    required this.selectedTab,
    required this.searchController,
    required this.query,
    required this.onTabChanged,
    required this.onQueryChanged,
    required this.onOpenPage,
  });

  final QuranProgressState progressState;

  /// 0 = Surahs, 1 = Juz.
  final int selectedTab;
  final TextEditingController searchController;
  final String query;
  final ValueChanged<int> onTabChanged;
  final ValueChanged<String> onQueryChanged;
  final ValueChanged<int> onOpenPage;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final colors = context.colors;
    final lastRead = progressState.lastRead;

    return Column(
      children: [
        AppTopBar(
          title: s.quranTitle,
          subtitle: s.quranSubtitle,
          showBack: true,
        ),
        if (lastRead != null)
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              AppSpacing.lg,
              AppSpacing.xs,
              AppSpacing.lg,
              AppSpacing.sm,
            ),
            child: AppCard(
              onTap: () => onOpenPage(lastRead.pageNumber),
              backgroundColor: colors.accentSoft,
              borderColor: colors.accent,
              padding: const EdgeInsetsDirectional.all(AppSpacing.md),
              child: Row(
                children: [
                  Icon(Icons.bookmark_rounded, color: colors.accent, size: 22),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.quranResumeTitle,
                          style: context.text.titleSmall?.copyWith(
                            color: colors.accent,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          '${s.surahPrefix(lastRead.surahNameAr)} • ${s.quranPageLabel(lastRead.pageNumber.toString().replaceArabicNumbers())}',
                          style: context.text.titleMedium?.copyWith(
                            color: colors.text,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (progressState.bookmarkedPage != null)
                    AppChip(
                      label: s.quranPageLabel(
                        progressState.bookmarkedPage!
                            .toString()
                            .replaceArabicNumbers(),
                      ),
                      variant: AppChipVariant.gold,
                      icon: Icons.star_rounded,
                      onTap: () => onOpenPage(progressState.bookmarkedPage!),
                    ),
                ],
              ),
            ),
          ),
        Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.xs,
          ),
          child: AppSegmentedTabs<int>(
            items: const [0, 1],
            selected: selectedTab,
            labelBuilder: (idx) => idx == 0 ? s.quranSurahsTab : s.quranJuzTab,
            onChanged: onTabChanged,
          ),
        ),
        if (selectedTab == 0)
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              AppSpacing.lg,
              AppSpacing.sm,
              AppSpacing.lg,
              AppSpacing.xs,
            ),
            child: TextField(
              controller: searchController,
              onChanged: onQueryChanged,
              decoration: InputDecoration(
                hintText: s.quranSearchSurahHint,
                prefixIcon: Icon(Icons.search_rounded, color: colors.muted),
              ),
            ),
          ),
        Expanded(
          child: selectedTab == 0
              ? _buildSurahList(s)
              : ListView.separated(
                  padding: const EdgeInsetsDirectional.fromSTEB(
                    AppSpacing.lg,
                    AppSpacing.sm,
                    AppSpacing.lg,
                    AppSpacing.xxl,
                  ),
                  itemCount: quran.totalJuzCount,
                  separatorBuilder: (_, _) =>
                      const SizedBox(height: AppSpacing.sm),
                  itemBuilder: (_, index) => JuzListTile(
                    juzNumber: index + 1,
                    onTap: onOpenPage,
                  ),
                ),
        ),
      ],
    );
  }

  Widget _buildSurahList(S s) {
    final normQuery = ArabicNormalizer.normalize(query);
    final surahs = <int>[];
    for (var i = 1; i <= quran.totalSurahCount; i++) {
      if (normQuery.isEmpty) {
        surahs.add(i);
      } else {
        final normName = ArabicNormalizer.normalize(quran.getSurahNameArabic(i));
        if (normName.contains(normQuery) || i.toString() == normQuery) {
          surahs.add(i);
        }
      }
    }

    if (surahs.isEmpty) {
      return EmptyView(
        icon: Icons.search_off_rounded,
        title: s.searchNoResults(query.trim()),
      );
    }

    return ListView.separated(
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.lg,
        AppSpacing.sm,
        AppSpacing.lg,
        AppSpacing.xxl,
      ),
      itemCount: surahs.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
      itemBuilder: (_, index) {
        final surahNum = surahs[index];
        return SurahListTile(
          surahNumber: surahNum,
          onTap: () => onOpenPage(quran.getPageNumber(surahNum, 1)),
        );
      },
    );
  }
}
