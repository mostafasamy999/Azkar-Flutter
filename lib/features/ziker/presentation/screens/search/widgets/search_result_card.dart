import 'package:flutter/material.dart';

import 'package:sahih_azkar/core/theme/app_spacing.dart';
import 'package:sahih_azkar/core/theme/context_ext.dart';
import 'package:sahih_azkar/core/ui/app_card.dart';
import 'package:sahih_azkar/core/ui/app_chip.dart';
import 'package:sahih_azkar/core/ui/highlighted_arabic_text.dart';
import 'package:sahih_azkar/core/utils/Utils.dart';
import 'package:sahih_azkar/generated/l10n.dart';
import 'package:sahih_azkar/features/ziker/presentation/bloc/search/SearchState.dart';

class SearchResultCard extends StatelessWidget {
  const SearchResultCard({
    super.key,
    required this.result,
    required this.onTap,
  });

  final SearchResult result;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final s = S.of(context);
    final fieldLabel = switch (result.field) {
      SearchMatchField.zikerTitle => s.searchFieldZikerTitle,
      SearchMatchField.hadithTitle => s.searchFieldHadithTitle,
      SearchMatchField.hadithContent => s.searchFieldHadithContent,
    };
    final chipVariant = switch (result.field) {
      SearchMatchField.zikerTitle => AppChipVariant.accent,
      SearchMatchField.hadithTitle => AppChipVariant.gold,
      SearchMatchField.hadithContent => AppChipVariant.neutral,
    };

    return AppCard(
      onTap: onTap,
      padding: const EdgeInsetsDirectional.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              AppChip(label: fieldLabel, variant: chipVariant),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  getTitle(result.type),
                  style: context.text.titleSmall?.copyWith(color: colors.muted),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          if (result.field != SearchMatchField.zikerTitle) ...[
            Text(
              result.ziker.name.removeNumberInParentheses().trim(),
              style: context.text.titleSmall?.copyWith(
                color: colors.accent,
                fontWeight: FontWeight.w700,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: AppSpacing.xs),
          ],
          HighlightedArabicText(
            text: result.text,
            matchStart: result.matchStart,
            matchEnd: result.matchEnd,
          ),
        ],
      ),
    );
  }
}
