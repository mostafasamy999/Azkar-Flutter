import 'package:flutter/material.dart';

import 'package:sahih_azkar/core/theme/app_spacing.dart';
import 'package:sahih_azkar/core/theme/app_theme.dart';
import 'package:sahih_azkar/core/theme/context_ext.dart';
import 'package:sahih_azkar/core/utils/Utils.dart';
import 'package:sahih_azkar/generated/l10n.dart';

class MesbahaBlindOverlay extends StatelessWidget {
  const MesbahaBlindOverlay({
    super.key,
    required this.count,
    required this.target,
    required this.phrase,
    required this.onTapAnywhere,
    required this.onExit,
  });

  final int count;
  final int target;
  final String phrase;
  final VoidCallback onTapAnywhere;
  final VoidCallback onExit;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final colors = context.colors;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTapAnywhere,
      child: Container(
        color: colors.bg.withValues(alpha: 0.96),
        padding: const EdgeInsetsDirectional.all(AppSpacing.xxl),
        child: Column(
          children: [
            Align(
              alignment: AlignmentDirectional.topEnd,
              child: TextButton.icon(
                onPressed: onExit,
                icon: Icon(Icons.visibility_rounded, color: colors.muted),
                label: Text(
                  s.mesbahaExitBlindMode,
                  style: context.text.labelLarge?.copyWith(color: colors.muted),
                ),
              ),
            ),
            const Spacer(),
            Text(
              phrase,
              style: context.text.titleLarge?.copyWith(color: colors.muted),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              count.toString().replaceArabicNumbers(),
              style: AppTheme.getTextStyle(
                fontSize: 64,
                fontWeight: FontWeight.w700,
                color: colors.accent,
              ),
            ),
            if (target > 0)
              Text(
                '/ $target'.replaceArabicNumbers(),
                style: context.text.titleMedium?.copyWith(color: colors.muted),
              ),
            const Spacer(),
            Text(
              s.mesbahaBlindModeHint,
              style: context.text.bodySmall?.copyWith(color: colors.muted),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
