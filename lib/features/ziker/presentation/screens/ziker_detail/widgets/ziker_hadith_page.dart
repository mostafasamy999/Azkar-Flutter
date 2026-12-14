import 'package:flutter/material.dart';

import 'package:sahih_azkar/core/theme/app_radius.dart';
import 'package:sahih_azkar/core/theme/app_spacing.dart';
import 'package:sahih_azkar/core/theme/context_ext.dart';
import 'package:sahih_azkar/core/ui/app_card.dart';
import 'package:sahih_azkar/core/ui/app_chip.dart';
import 'package:sahih_azkar/core/ui/app_soft_card.dart';
import 'package:sahih_azkar/core/ui/reading_text.dart';
import 'package:sahih_azkar/core/utils/Utils.dart';
import 'package:sahih_azkar/generated/l10n.dart';
import 'package:sahih_azkar/features/ziker/domain/entities/Hadith.dart';

class ZikerHadithPage extends StatelessWidget {
  const ZikerHadithPage({
    super.key,
    required this.hadith,
    required this.hasCounter,
    required this.onTapText,
    required this.onFootnoteTap,
    required this.onOpenQuran,
  });

  final Hadith hadith;
  final bool hasCounter;
  final VoidCallback onTapText;
  final ValueChanged<String> onFootnoteTap;
  final VoidCallback onOpenQuran;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final s = S.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.lg,
        AppSpacing.sm,
        AppSpacing.lg,
        AppSpacing.xxl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppCard(
            onTap: hasCounter ? onTapText : null,
            padding: const EdgeInsetsDirectional.all(AppSpacing.xl),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (hadith.hasTitle && hadith.title.trim().isNotEmpty) ...[
                  Text(
                    hadith.title.removeNumberInParentheses().trim(),
                    style: context.text.titleMedium?.copyWith(
                      color: colors.accent,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
                ReadingText(
                  text: hadith.hasTitle ? hadith.content.trim() : hadith.matn.trim(),
                  onFootnoteTap: onFootnoteTap,
                ),
                if (hasCounter) ...[
                  const SizedBox(height: AppSpacing.md),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: AppChip(
                      label: hadith.no_repeat.replaceArabicString(),
                      variant: AppChipVariant.accent,
                    ),
                  ),
                ] else ...[
                  const SizedBox(height: AppSpacing.md),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: AppChip(
                      label: s.readerModeLabel,
                      variant: AppChipVariant.gold,
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (hadith.hasQuranReference) ...[
            const SizedBox(height: AppSpacing.md),
            FilledButton.tonalIcon(
              style: FilledButton.styleFrom(
                backgroundColor: colors.accentSoft,
                foregroundColor: colors.accent,
                minimumSize: const Size.fromHeight(48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
              ),
              onPressed: onOpenQuran,
              icon: const Icon(Icons.menu_book_rounded, size: 20),
              label: Text(s.readQuranAyahs),
            ),
          ],
          if (hadith.isnad.trim().isNotEmpty) ...[
            const SizedBox(height: AppSpacing.md),
            AppSoftCard(
              padding: const EdgeInsetsDirectional.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    s.isnadTitle,
                    style: context.text.labelLarge?.copyWith(
                      color: colors.gold,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    hadith.isnad.trim().replaceArabicNumbers(),
                    style: context.text.bodySmall?.copyWith(
                      color: colors.muted,
                      height: 1.7,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
