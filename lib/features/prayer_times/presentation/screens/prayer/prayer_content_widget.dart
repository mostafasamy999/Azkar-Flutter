import 'package:flutter/material.dart';

import 'package:sahih_azkar/core/feature_flags.dart';
import 'package:sahih_azkar/core/theme/app_spacing.dart';
import 'package:sahih_azkar/core/theme/context_ext.dart';
import 'package:sahih_azkar/core/ui/app_icon_button.dart';
import 'package:sahih_azkar/core/ui/app_top_bar.dart';
import 'package:sahih_azkar/core/ui/error_view.dart';
import 'package:sahih_azkar/core/ui/loading_view.dart';
import 'package:sahih_azkar/core/ui/offline_banner.dart';
import 'package:sahih_azkar/generated/l10n.dart';
import 'package:sahih_azkar/features/home/presentation/screens/home/widgets/next_prayer_hero_card.dart';
import 'package:sahih_azkar/features/prayer_times/presentation/bloc/PrayerTimesScreenCubit.dart';
import 'widgets/prayer_slot_tile.dart';

class PrayerContentWidget extends StatelessWidget {
  const PrayerContentWidget({
    super.key,
    required this.state,
    required this.now,
    required this.onRefresh,
  });

  final PrayerTimesScreenState state;
  final DateTime now;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Column(
      children: [
        AppTopBar(
          title: s.prayerScreenTitle,
          actions: [
            AppIconButton(
              icon: Icons.refresh_rounded,
              semanticsLabel: s.prayerRefreshTooltip,
              onPressed: onRefresh,
            ),
          ],
        ),
        Expanded(child: _buildBody(context, s)),
      ],
    );
  }

  Widget _buildBody(BuildContext context, S s) {
    return switch (state) {
      PrayerTimesScreenLoading() => LoadingView(message: s.prayerLoading),
      PrayerTimesScreenError(:final message) => ErrorView(
          message: message,
          onRetry: onRefresh,
        ),
      PrayerTimesScreenLoaded(:final times) => _buildLoaded(context, s, times),
    };
  }

  Widget _buildLoaded(BuildContext context, S s, dynamic times) {
    final nextSlot = times.nextPrayer(now);
    final colors = context.colors;

    return ListView(
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.lg,
        AppSpacing.sm,
        AppSpacing.lg,
        AppSpacing.xxl,
      ),
      children: [
        if (times.fromCache as bool) ...[
          OfflineBanner(message: s.prayerOfflineCacheNote),
          const SizedBox(height: AppSpacing.md),
        ],
        NextPrayerHeroCard(
          prayerState: state,
          now: now,
          onTap: onRefresh,
        ),
        // Reserved slot for spec 004 Prayer Times Reliability panel.
        if (FeatureFlags.prayerReliabilityEnabled) const SizedBox.shrink(),
        const SizedBox(height: AppSpacing.lg),
        ...times.slots.map<Widget>(
          (slot) => Padding(
            padding: const EdgeInsetsDirectional.only(bottom: AppSpacing.sm),
            child: PrayerSlotTile(
              slot: slot,
              isNext: slot.key == nextSlot.key,
            ),
          ),
        ),
        if ((times.methodName as String).isNotEmpty) ...[
          const SizedBox(height: AppSpacing.sm),
          Text(
            s.prayerMethodLabel(times.methodName as String),
            style: context.text.bodySmall?.copyWith(color: colors.muted),
            textAlign: TextAlign.center,
          ),
        ],
      ],
    );
  }
}
