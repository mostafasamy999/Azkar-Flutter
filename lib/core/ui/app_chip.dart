import 'package:flutter/material.dart';

import '../theme/app_radius.dart';
import '../theme/app_spacing.dart';
import '../theme/context_ext.dart';

enum AppChipVariant { accent, gold, danger, neutral }

class AppChip extends StatelessWidget {
  const AppChip({
    super.key,
    required this.label,
    this.variant = AppChipVariant.neutral,
    this.selected = false,
    this.icon,
    this.onTap,
  });

  final String label;
  final AppChipVariant variant;
  final bool selected;
  final IconData? icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final (bg, fg, border) = _resolveColors(colors);

    return Material(
      color: bg,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.pill),
        side: BorderSide(color: border),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 15, color: fg),
                const SizedBox(width: AppSpacing.xs),
              ],
              Text(
                label,
                style: context.text.labelSmall?.copyWith(
                  color: fg,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  (Color, Color, Color) _resolveColors(dynamic colors) {
    if (selected) {
      return (colors.accent, colors.accentFg, colors.accent);
    }
    return switch (variant) {
      AppChipVariant.accent => (
          colors.accentSoft,
          colors.accent,
          colors.accentSoft,
        ),
      AppChipVariant.gold => (colors.goldSoft, colors.gold, colors.goldSoft),
      AppChipVariant.danger => (
          colors.dangerSoft,
          colors.danger,
          colors.dangerSoft,
        ),
      AppChipVariant.neutral => (
          colors.surface2,
          colors.muted,
          colors.border,
        ),
    };
  }
}
