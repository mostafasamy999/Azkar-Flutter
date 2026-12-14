import 'package:flutter/material.dart';
import 'package:quran/quran.dart' as quran;
import 'package:sahih_azkar/core/theme/app_radius.dart';
import 'package:sahih_azkar/core/theme/app_spacing.dart';
import 'package:sahih_azkar/core/theme/context_ext.dart';
import 'package:sahih_azkar/core/ui/app_card.dart';
import 'package:sahih_azkar/core/ui/app_chip.dart';
import 'package:sahih_azkar/core/utils/Utils.dart';
import 'package:sahih_azkar/generated/l10n.dart';

class JuzListTile extends StatelessWidget {
  const JuzListTile({
    super.key,
    required this.juzNumber,
    required this.onTap,
  });

  final int juzNumber;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final s = S.of(context);
    final surahMap = quran.getSurahAndVersesFromJuz(juzNumber);
    final firstEntry = surahMap.entries.first;
    final firstSurah = firstEntry.key;
    final firstVerse = firstEntry.value.first;
    final startPage = quran.getPageNumber(firstSurah, firstVerse);
    final firstSurahName = quran.getSurahNameArabic(firstSurah);

    return AppCard(
      onTap: () => onTap(startPage),
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.md,
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: colors.goldSoft,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Text(
              juzNumber.toString().replaceArabicNumbers(),
              style: context.text.labelLarge?.copyWith(color: colors.gold),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  s.quranJuzLabel(juzNumber.toString().replaceArabicNumbers()),
                  style: context.text.titleMedium?.copyWith(color: colors.text),
                ),
                const SizedBox(height: 2),
                Text(
                  s.surahPrefix(firstSurahName),
                  style: context.text.bodySmall?.copyWith(color: colors.muted),
                ),
              ],
            ),
          ),
          AppChip(
            label: s.quranPageLabel(startPage.toString().replaceArabicNumbers()),
            variant: AppChipVariant.neutral,
          ),
        ],
      ),
    );
  }
}
