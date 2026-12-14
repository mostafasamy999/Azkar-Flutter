import 'package:flutter/material.dart';
import 'package:sahih_azkar/core/theme/app_radius.dart';
import 'package:sahih_azkar/core/theme/app_spacing.dart';
import 'package:sahih_azkar/core/theme/context_ext.dart';
import 'package:sahih_azkar/core/ui/app_card.dart';
import 'package:sahih_azkar/core/ui/app_chip.dart';
import 'package:sahih_azkar/core/ui/app_icon_button.dart';
import 'package:sahih_azkar/core/utils/Utils.dart';
import 'package:sahih_azkar/features/quran/presentation/bloc/quran_progress_state.dart';
import 'package:sahih_azkar/generated/l10n.dart';

class QuranResumeCard extends StatelessWidget {
  const QuranResumeCard({
    super.key,
    required this.quranState,
    required this.onResumeTap,
    required this.onIndexTap,
  });

  final QuranProgressState quranState;
  final VoidCallback onResumeTap;
  final VoidCallback onIndexTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final s = S.of(context);
    final lastRead = quranState.lastRead;

    return AppCard(
      onTap: onResumeTap,
      backgroundColor: lastRead != null ? colors.goldSoft : colors.surface,
      borderColor: lastRead != null ? colors.gold : colors.border,
      padding: const EdgeInsetsDirectional.all(AppSpacing.lg),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: lastRead != null ? colors.gold : colors.accentSoft,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Icon(
              lastRead != null
                  ? Icons.bookmark_added_rounded
                  : Icons.menu_book_rounded,
              color: lastRead != null ? colors.accentFg : colors.accent,
              size: 24,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (lastRead != null) ...[
                  AppChip(
                    label: s.quranResumeTag,
                    variant: AppChipVariant.accent,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    '${s.quranResumeTitle} • ${s.surahPrefix(lastRead.surahNameAr)}',
                    style: context.text.titleMedium?.copyWith(
                      color: colors.text,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${s.quranPageLabel(lastRead.pageNumber.toString().replaceArabicNumbers())} • ${s.quranJuzLabel(lastRead.juzNumber.toString().replaceArabicNumbers())}',
                    style: context.text.bodySmall?.copyWith(
                      color: colors.muted,
                    ),
                  ),
                ] else ...[
                  Text(
                    s.quranStartTitle,
                    style: context.text.titleMedium?.copyWith(
                      color: colors.text,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    s.quranStartSubtitle,
                    style: context.text.bodySmall?.copyWith(
                      color: colors.muted,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          AppIconButton(
            icon: Icons.format_list_numbered_rtl_rounded,
            semanticsLabel: s.quranIndexTooltip,
            onPressed: onIndexTap,
          ),
        ],
      ),
    );
  }
}
