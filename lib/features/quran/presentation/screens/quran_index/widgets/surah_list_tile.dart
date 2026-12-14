import 'package:flutter/material.dart';
import 'package:quran/quran.dart' as quran;
import 'package:sahih_azkar/core/theme/app_radius.dart';
import 'package:sahih_azkar/core/theme/app_spacing.dart';
import 'package:sahih_azkar/core/theme/context_ext.dart';
import 'package:sahih_azkar/core/ui/app_card.dart';
import 'package:sahih_azkar/core/ui/app_chip.dart';
import 'package:sahih_azkar/core/utils/Utils.dart';
import 'package:sahih_azkar/generated/l10n.dart';

class SurahListTile extends StatelessWidget {
  const SurahListTile({
    super.key,
    required this.surahNumber,
    required this.onTap,
  });

  final int surahNumber;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final s = S.of(context);
    final nameAr = quran.getSurahNameArabic(surahNumber);
    final verses = quran.getVerseCount(surahNumber);
    final startPage = quran.getPageNumber(surahNumber, 1);
    final isMakki = quran.getPlaceOfRevelation(surahNumber) == 'Makkah';

    return AppCard(
      onTap: onTap,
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
              color: colors.accentSoft,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Text(
              surahNumber.toString().replaceArabicNumbers(),
              style: context.text.labelLarge?.copyWith(color: colors.accent),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  s.surahPrefix(nameAr),
                  style: context.text.titleMedium?.copyWith(color: colors.text),
                ),
                const SizedBox(height: 2),
                Text(
                  '${isMakki ? s.quranMakkah : s.quranMadinah} • ${s.quranAyahsCount(verses.toString().replaceArabicNumbers())}',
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
