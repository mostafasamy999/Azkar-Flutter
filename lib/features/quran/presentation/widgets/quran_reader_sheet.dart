import 'package:flutter/material.dart';
import 'package:quran/quran.dart' as quran;
import 'package:sahih_azkar/core/theme/app_spacing.dart';
import 'package:sahih_azkar/core/theme/context_ext.dart';
import 'package:sahih_azkar/core/ui/app_bottom_sheet.dart';
import 'package:sahih_azkar/core/ui/app_soft_card.dart';
import 'package:sahih_azkar/core/ui/reading_text.dart';
import 'package:sahih_azkar/core/utils/Utils.dart';
import 'package:sahih_azkar/features/ziker/domain/entities/Hadith.dart';
import 'package:sahih_azkar/generated/l10n.dart';

class QuranReaderSheet extends StatelessWidget {
  const QuranReaderSheet({
    super.key,
    required this.references,
  });

  final List<QuranReference> references;

  static Future<void> show(
    BuildContext context,
    List<QuranReference> references,
  ) {
    return AppBottomSheet.show<void>(
      context: context,
      title: S.of(context).quranSheetTitle,
      child: QuranReaderSheet(references: references),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return ListView.separated(
      shrinkWrap: true,
      padding: const EdgeInsetsDirectional.all(AppSpacing.lg),
      itemCount: references.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md),
      itemBuilder: (context, index) {
        final ref = references[index];
        final surahName = quran.getSurahNameArabic(ref.surahNumber);
        final buffer = StringBuffer();
        for (var ayah = ref.startAyah; ayah <= ref.endAyah; ayah++) {
          buffer.write(quran.getVerse(ref.surahNumber, ayah));
          buffer.write(' ﴿${ayah.toString().replaceArabicNumbers()}﴾ ');
        }

        return AppSoftCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                S.of(context).surahPrefix(surahName),
                style: context.text.titleMedium?.copyWith(color: colors.accent),
              ),
              const SizedBox(height: AppSpacing.sm),
              ReadingText(
                text: buffer.toString().trim(),
                isQuran: true,
                textAlign: TextAlign.justify,
              ),
            ],
          ),
        );
      },
    );
  }
}
