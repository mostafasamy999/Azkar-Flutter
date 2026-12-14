import 'package:flutter/material.dart';

import 'package:sahih_azkar/core/theme/app_spacing.dart';
import 'package:sahih_azkar/core/theme/context_ext.dart';
import 'package:sahih_azkar/core/ui/app_card.dart';
import 'package:sahih_azkar/core/ui/app_soft_card.dart';
import 'package:sahih_azkar/core/ui/app_top_bar.dart';
import 'package:sahih_azkar/core/ui/reading_text.dart';
import 'package:sahih_azkar/generated/l10n.dart';
import 'package:sahih_azkar/features/info/data/will_texts.dart';

class WillContentWidget extends StatelessWidget {
  const WillContentWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final colors = context.colors;

    return Column(
      children: [
        AppTopBar(title: s.willHeader, showBack: true),
        Expanded(
          child: ListView(
            padding: const EdgeInsetsDirectional.fromSTEB(
              AppSpacing.lg,
              AppSpacing.sm,
              AppSpacing.lg,
              AppSpacing.xxxl,
            ),
            children: [
              AppSoftCard(
                child: ReadingText(
                  text: WillTexts.hadithIntro,
                  color: colors.accent,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const ReadingText(text: WillTexts.opening),
                    const SizedBox(height: AppSpacing.md),
                    ...WillTexts.bullets.map(
                      (item) => Padding(
                        padding: const EdgeInsetsDirectional.only(
                          bottom: AppSpacing.md,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '• ',
                              style: context.text.titleMedium?.copyWith(
                                color: colors.gold,
                              ),
                            ),
                            Expanded(child: ReadingText(text: item)),
                          ],
                        ),
                      ),
                    ),
                    Divider(color: colors.border),
                    const SizedBox(height: AppSpacing.md),
                    ...WillTexts.prohibitions.map(
                      (item) => Padding(
                        padding: const EdgeInsetsDirectional.only(
                          bottom: AppSpacing.md,
                        ),
                        child: ReadingText(text: item),
                      ),
                    ),
                    Divider(color: colors.border),
                    const SizedBox(height: AppSpacing.md),
                    ReadingText(
                      text: WillTexts.closingDua,
                      color: colors.accent,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
