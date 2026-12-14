import 'package:flutter/material.dart';

import 'package:sahih_azkar/core/theme/app_spacing.dart';
import 'package:sahih_azkar/core/theme/context_ext.dart';
import 'package:sahih_azkar/core/ui/app_card.dart';
import 'package:sahih_azkar/core/ui/app_chip.dart';
import 'package:sahih_azkar/core/ui/progress_ring.dart';
import 'package:sahih_azkar/core/utils/Utils.dart';
import 'package:sahih_azkar/generated/l10n.dart';
import 'package:sahih_azkar/features/ziker/domain/entities/Ziker.dart';

class LibraryZikerCard extends StatelessWidget {
  const LibraryZikerCard({
    super.key,
    required this.ziker,
    required this.completedCount,
    required this.onTap,
  });

  final Ziker ziker;
  final int completedCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final s = S.of(context);
    final isImportant = ziker.isEmportant;
    final cleanName = ziker.name.removeNumberInParentheses().trim();
    final total = ziker.arr.length;

    return AppCard(
      onTap: onTap,
      backgroundColor: isImportant ? colors.goldSoft : colors.surface,
      borderColor: isImportant ? colors.gold : colors.border,
      padding: const EdgeInsetsDirectional.all(AppSpacing.lg),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (isImportant) ...[
                  AppChip(
                    label: s.importantRite,
                    variant: AppChipVariant.gold,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                ],
                Text(
                  cleanName,
                  style: context.text.titleMedium?.copyWith(color: colors.text),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  s.itemsCount(total.toString().replaceArabicNumbers()),
                  style: context.text.bodySmall?.copyWith(color: colors.muted),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          if (ziker.hasCounter)
            ProgressRing(completed: completedCount, total: total)
          else
            Icon(Icons.menu_book_rounded, color: colors.accent, size: 22),
        ],
      ),
    );
  }
}
