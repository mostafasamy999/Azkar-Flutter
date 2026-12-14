import 'package:flutter/material.dart';

import 'package:sahih_azkar/core/theme/app_radius.dart';
import 'package:sahih_azkar/core/theme/app_spacing.dart';
import 'package:sahih_azkar/core/theme/app_theme.dart';
import 'package:sahih_azkar/core/theme/context_ext.dart';
import 'package:sahih_azkar/core/ui/app_card.dart';
import 'package:sahih_azkar/core/utils/Utils.dart';
import 'package:sahih_azkar/generated/l10n.dart';
import 'package:sahih_azkar/features/prayer_times/presentation/bloc/PrayerTimesScreenCubit.dart';

class NextPrayerHeroCard extends StatelessWidget {
  const NextPrayerHeroCard({
    super.key,
    required this.prayerState,
    required this.now,
    required this.onTap,
  });

  final PrayerTimesScreenState prayerState;
  final DateTime now;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final s = S.of(context);

    return AppCard(
      onTap: onTap,
      backgroundColor: colors.accent,
      borderColor: colors.accent,
      radius: AppRadius.xl,
      padding: const EdgeInsetsDirectional.all(AppSpacing.xl),
      child: switch (prayerState) {
        PrayerTimesScreenLoaded(:final times) => _buildLoaded(
            context,
            s,
            colors.accentFg,
            times,
          ),
        PrayerTimesScreenLoading() => Row(
            children: [
              SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: colors.accentFg,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  s.prayerLoading,
                  style: context.text.bodyMedium?.copyWith(
                    color: colors.accentFg,
                  ),
                ),
              ),
            ],
          ),
        PrayerTimesScreenError() => Row(
            children: [
              Icon(Icons.mosque_rounded, color: colors.accentFg, size: 24),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  s.prayerTapToLoad,
                  style: context.text.bodyMedium?.copyWith(
                    color: colors.accentFg,
                  ),
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: colors.accentFg),
            ],
          ),
      },
    );
  }

  Widget _buildLoaded(
    BuildContext context,
    S s,
    Color fg,
    dynamic times,
  ) {
    final next = times.nextPrayer(now);
    final diff = next.time.difference(now);
    final totalMin = diff.isNegative ? 0 : diff.inMinutes;
    final hours = totalMin ~/ 60;
    final mins = totalMin % 60;
    final remaining = '-$hoursس $minsد'.replaceArabicNumbers();
    final adhanTime = _format12Hour(next.time);
    final place = (times.placeName as String?)?.isNotEmpty == true
        ? times.placeName as String
        : s.prayerLocationFallback;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                '$place • ${s.nextPrayerLabel}',
                style: context.text.titleSmall?.copyWith(
                  color: fg.withValues(alpha: 0.85),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Text(
              s.remainingLabel,
              style: context.text.titleSmall?.copyWith(
                color: fg.withValues(alpha: 0.85),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    next.nameAr,
                    style: AppTheme.getTextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                      color: fg,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    s.adhanAt(adhanTime),
                    style: context.text.bodySmall?.copyWith(
                      color: fg.withValues(alpha: 0.9),
                    ),
                  ),
                ],
              ),
            ),
            Text(
              remaining,
              style: AppTheme.getTextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: fg,
              ),
            ),
          ],
        ),
      ],
    );
  }

  String _format12Hour(DateTime dt) {
    final period = dt.hour >= 12 ? 'PM' : 'AM';
    final h = dt.hour % 12 == 0 ? 12 : dt.hour % 12;
    final m = dt.minute.toString().padLeft(2, '0');
    return '$h:$m $period'.replaceArabicNumbers();
  }
}
