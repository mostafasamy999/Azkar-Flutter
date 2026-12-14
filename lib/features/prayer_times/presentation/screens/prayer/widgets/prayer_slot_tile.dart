import 'package:flutter/material.dart';

import 'package:sahih_azkar/core/theme/app_spacing.dart';
import 'package:sahih_azkar/core/theme/context_ext.dart';
import 'package:sahih_azkar/core/ui/app_card.dart';
import 'package:sahih_azkar/core/utils/Utils.dart';
import 'package:sahih_azkar/features/prayer_times/domain/entities/DailyPrayerTimes.dart';

class PrayerSlotTile extends StatelessWidget {
  const PrayerSlotTile({
    super.key,
    required this.slot,
    required this.isNext,
  });

  final PrayerSlot slot;
  final bool isNext;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final fg = isNext ? colors.accent : colors.text;

    return AppCard(
      backgroundColor: isNext ? colors.accentSoft : colors.surface,
      borderColor: isNext ? colors.accent : colors.border,
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      child: Row(
        children: [
          Icon(
            _iconForKey(slot.key),
            color: isNext ? colors.accent : colors.muted,
            size: 22,
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text(
              slot.nameAr,
              style: context.text.titleMedium?.copyWith(
                color: fg,
                fontWeight: isNext ? FontWeight.w700 : FontWeight.w600,
              ),
            ),
          ),
          Text(
            _format12Hour(slot.time),
            style: context.text.bodyLarge?.copyWith(
              color: fg,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  IconData _iconForKey(String key) {
    return switch (key) {
      'Fajr' => Icons.dark_mode_outlined,
      'Sunrise' => Icons.wb_twilight_rounded,
      'Dhuhr' => Icons.wb_sunny_rounded,
      'Asr' => Icons.sunny_snowing,
      'Maghrib' => Icons.nights_stay_outlined,
      _ => Icons.bedtime_rounded,
    };
  }

  String _format12Hour(DateTime dt) {
    final period = dt.hour >= 12 ? 'PM' : 'AM';
    final h = dt.hour % 12 == 0 ? 12 : dt.hour % 12;
    final m = dt.minute.toString().padLeft(2, '0');
    return '$h:$m $period'.replaceArabicNumbers();
  }
}
