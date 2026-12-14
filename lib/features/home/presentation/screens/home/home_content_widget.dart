import 'package:flutter/material.dart';

import 'package:sahih_azkar/core/theme/app_spacing.dart';
import 'package:sahih_azkar/core/ui/app_icon_button.dart';
import 'package:sahih_azkar/core/ui/app_top_bar.dart';
import 'package:sahih_azkar/core/ui/loading_view.dart';
import 'package:sahih_azkar/core/ui/section_header.dart';
import 'package:sahih_azkar/core/utils/Utils.dart';
import 'package:sahih_azkar/generated/l10n.dart';
import 'package:sahih_azkar/features/prayer_times/presentation/bloc/PrayerTimesScreenCubit.dart';
import 'package:sahih_azkar/features/quran/presentation/bloc/quran_progress_state.dart';
import 'package:sahih_azkar/features/ziker/domain/entities/Ziker.dart';
import 'package:sahih_azkar/features/ziker/presentation/bloc/azkar/azkar/AzkarBloc.dart';
import 'package:sahih_azkar/features/ziker/presentation/bloc/progress/ziker_progress_cubit.dart';
import 'package:sahih_azkar/features/ziker/presentation/bloc/progress/ziker_progress_state.dart';
import 'package:sahih_azkar/features/home/domain/services/due_wird_resolver.dart';
import 'widgets/due_wird_card.dart';
import 'widgets/home_quick_access_grid.dart';
import 'widgets/next_prayer_hero_card.dart';
import 'widgets/quran_resume_card.dart';

class HomeContentWidget extends StatelessWidget {
  const HomeContentWidget({
    super.key,
    required this.now,
    required this.azkarState,
    required this.prayerState,
    required this.progressState,
    required this.progressCubit,
    required this.quranState,
    required this.onSearchTap,
    required this.onSettingsTap,
    required this.onPrayerTap,
    required this.onOpenWird,
    required this.onQuickCount,
    required this.onQuranResumeTap,
    required this.onQuranIndexTap,
    required this.onJourneyTap,
    required this.onWillTap,
    required this.onAboutTap,
  });

  final DateTime now;
  final AzkarState azkarState;
  final PrayerTimesScreenState prayerState;
  final ZikerProgressState progressState;
  final ZikerProgressCubit progressCubit;
  final QuranProgressState quranState;
  final VoidCallback onSearchTap;
  final VoidCallback onSettingsTap;
  final VoidCallback onPrayerTap;
  final ValueChanged<Ziker> onOpenWird;
  final void Function(Ziker ziker, int hadithIndex, int repeatTarget)
      onQuickCount;
  final VoidCallback onQuranResumeTap;
  final VoidCallback onQuranIndexTap;
  final VoidCallback onJourneyTap;
  final VoidCallback onWillTap;
  final VoidCallback onAboutTap;

  static const _resolver = DueWirdResolver();

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final dueZiker = _findDueZiker();

    return Column(
      children: [
        AppTopBar(
          title: s.appTitle,
          subtitle: _formatArabicGregorianDate(now),
          actions: [
            AppIconButton(
              icon: Icons.search_rounded,
              semanticsLabel: s.searchTooltip,
              onPressed: onSearchTap,
            ),
            const SizedBox(width: AppSpacing.xs),
            AppIconButton(
              icon: Icons.notifications_none_rounded,
              semanticsLabel: s.settingsTooltip,
              onPressed: onSettingsTap,
            ),
          ],
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsetsDirectional.fromSTEB(
              AppSpacing.lg,
              AppSpacing.sm,
              AppSpacing.lg,
              AppSpacing.xxl,
            ),
            children: [
              NextPrayerHeroCard(
                prayerState: prayerState,
                now: now,
                onTap: onPrayerTap,
              ),
              const SizedBox(height: AppSpacing.lg),
              if (dueZiker != null)
                DueWirdCard(
                  ziker: dueZiker,
                  completedCount: progressCubit.completedFor(dueZiker),
                  progressState: progressState,
                  onOpenAll: () => onOpenWird(dueZiker),
                  onQuickCount: (idx, target) =>
                      onQuickCount(dueZiker, idx, target),
                )
              else if (azkarState is LoadingAzkarState)
                const LoadingView(),
              const SizedBox(height: AppSpacing.lg),
              QuranResumeCard(
                quranState: quranState,
                onResumeTap: onQuranResumeTap,
                onIndexTap: onQuranIndexTap,
              ),
              const SizedBox(height: AppSpacing.xl),
              SectionHeader(title: s.quickAccessSection),
              const SizedBox(height: AppSpacing.sm),
              HomeQuickAccessGrid(
                onQuranTap: onQuranIndexTap,
                onJourneyTap: onJourneyTap,
                onWillTap: onWillTap,
                onAboutTap: onAboutTap,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Ziker? _findDueZiker() {
    final state = azkarState;
    if (state is! LoadedAzkarState || state.azkarWithoutPray.isEmpty) {
      return null;
    }
    final prayerTimes =
        prayerState is PrayerTimesScreenLoaded
            ? (prayerState as PrayerTimesScreenLoaded).times
            : null;
    final dueId = _resolver.resolve(now: now, prayerTimes: prayerTimes);
    for (final z in state.azkarWithoutPray) {
      if (z.id == dueId) return z;
    }
    return state.azkarWithoutPray.first;
  }

  String _formatArabicGregorianDate(DateTime dt) {
    const weekdays = [
      'الاثنين',
      'الثلاثاء',
      'الأربعاء',
      'الخميس',
      'الجمعة',
      'السبت',
      'الأحد',
    ];
    const months = [
      'يناير',
      'فبراير',
      'مارس',
      'أبريل',
      'مايو',
      'يونيو',
      'يوليو',
      'أغسطس',
      'سبتمبر',
      'أكتوبر',
      'نوفمبر',
      'ديسمبر',
    ];
    final weekday = weekdays[(dt.weekday - 1).clamp(0, 6)];
    final month = months[(dt.month - 1).clamp(0, 11)];
    return '$weekday • ${dt.day} $month ${dt.year}'.replaceArabicNumbers();
  }
}
