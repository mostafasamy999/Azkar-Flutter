import 'package:flutter/material.dart';

import 'package:sahih_azkar/core/theme/app_spacing.dart';
import 'package:sahih_azkar/core/theme/context_ext.dart';
import 'package:sahih_azkar/core/ui/app_card.dart';
import 'package:sahih_azkar/core/ui/app_chip.dart';
import 'package:sahih_azkar/core/utils/Utils.dart';
import 'package:sahih_azkar/generated/l10n.dart';
import 'package:sahih_azkar/features/ziker/domain/entities/Ziker.dart';

class JourneyStepTile extends StatelessWidget {
  const JourneyStepTile({
    super.key,
    required this.stepNumber,
    required this.ziker,
    required this.isLast,
    required this.onTap,
  });

  final int stepNumber;
  final Ziker ziker;
  final bool isLast;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final s = S.of(context);
    final isImportant = ziker.isEmportant;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            children: [
              Container(
                width: 30,
                height: 30,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isImportant ? colors.gold : colors.accentSoft,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  stepNumber.toString().replaceArabicNumbers(),
                  style: context.text.labelSmall?.copyWith(
                    color: isImportant ? colors.accentFg : colors.accent,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    color: colors.border,
                  ),
                ),
            ],
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Padding(
              padding: const EdgeInsetsDirectional.only(bottom: AppSpacing.md),
              child: AppCard(
                onTap: onTap,
                backgroundColor: isImportant ? colors.goldSoft : colors.surface,
                borderColor: isImportant ? colors.gold : colors.border,
                padding: const EdgeInsetsDirectional.all(AppSpacing.md),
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
                      ziker.name.removeNumberInParentheses().trim(),
                      style: context.text.titleMedium?.copyWith(
                        color: colors.text,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      s.itemsCount(
                        ziker.arr.length.toString().replaceArabicNumbers(),
                      ),
                      style: context.text.bodySmall?.copyWith(
                        color: colors.muted,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
