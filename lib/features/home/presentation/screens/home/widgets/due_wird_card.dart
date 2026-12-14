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
import 'package:sahih_azkar/features/ziker/domain/entities/Ziker.dart';
import 'package:sahih_azkar/features/ziker/presentation/bloc/progress/ziker_progress_state.dart';

class DueWirdCard extends StatelessWidget {
  const DueWirdCard({
    super.key,
    required this.ziker,
    required this.completedCount,
    required this.progressState,
    required this.onOpenAll,
    required this.onQuickCount,
  });

  final Ziker ziker;
  final int completedCount;
  final ZikerProgressState progressState;
  final VoidCallback onOpenAll;
  final void Function(int hadithIndex, int repeatTarget) onQuickCount;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final s = S.of(context);
    final total = ziker.arr.length;

    var activeIndex = 0;
    for (var i = 0; i < total; i++) {
      if (progressState.countFor(ziker.id, i) < ziker.arr[i].no_repeat) {
        activeIndex = i;
        break;
      }
    }

    final hadith = ziker.arr[activeIndex];
    final currentCount = progressState.countFor(ziker.id, activeIndex);
    final isDone = currentCount >= hadith.no_repeat;
    final previewText = (hadith.hasTitle ? hadith.content : hadith.matn)
        .removeNumberInParentheses()
        .trim();

    return AppCard(
      padding: const EdgeInsetsDirectional.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppChip(
                      label: s.dueWirdTag,
                      variant: AppChipVariant.gold,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      ziker.name.removeNumberInParentheses().trim(),
                      style: context.text.titleLarge?.copyWith(
                        color: colors.text,
                      ),
                    ),
                  ],
                ),
              ),
              TextButton(
                onPressed: onOpenAll,
                child: Text(
                  '${s.openAll} ($completedCount/$total)'.replaceArabicNumbers(),
                  style: context.text.labelLarge?.copyWith(
                    color: colors.accent,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          AppSoftCard(
            radius: AppRadius.md,
            padding: const EdgeInsetsDirectional.all(AppSpacing.md),
            onTap: () => onQuickCount(activeIndex, hadith.no_repeat),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ReadingText(
                  text: previewText,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSpacing.md),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        isDone
                            ? s.wirdCompleted
                            : s.tapToCountQuick(
                                hadith.no_repeat.replaceArabicString(),
                              ),
                        style: context.text.bodySmall?.copyWith(
                          color: isDone ? colors.gold : colors.muted,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    AppChip(
                      label: '$currentCount / ${hadith.no_repeat}'
                          .replaceArabicNumbers(),
                      variant: isDone
                          ? AppChipVariant.gold
                          : AppChipVariant.accent,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
