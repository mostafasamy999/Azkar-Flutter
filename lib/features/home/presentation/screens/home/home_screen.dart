import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:sahih_azkar/core/routes/app_routes.dart';
import 'package:sahih_azkar/core/routes/route_args.dart';
import 'package:sahih_azkar/core/utils/counter_feedback_helper.dart';
import 'package:sahih_azkar/features/prayer_times/presentation/bloc/PrayerTimesScreenCubit.dart';
import 'package:sahih_azkar/features/quran/presentation/bloc/quran_progress_cubit.dart';
import 'package:sahih_azkar/features/quran/presentation/bloc/quran_progress_state.dart';
import 'package:sahih_azkar/features/settings/presentation/widgets/settings_sheet/settings_sheet.dart';
import 'package:sahih_azkar/features/ziker/domain/entities/Setting.dart';
import 'package:sahih_azkar/features/ziker/domain/entities/Ziker.dart';
import 'package:sahih_azkar/features/ziker/presentation/bloc/azkar/azkar/AzkarBloc.dart';
import 'package:sahih_azkar/features/ziker/presentation/bloc/azkar/setting/SettingBloc.dart';
import 'package:sahih_azkar/features/ziker/presentation/bloc/progress/ziker_progress_cubit.dart';
import 'package:sahih_azkar/features/ziker/presentation/bloc/progress/ziker_progress_state.dart';
import 'home_content_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.onSwitchToPrayerTab,
  });

  final VoidCallback onSwitchToPrayerTab;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final CounterFeedbackHelper _feedback;
  Timer? _minuteTimer;
  DateTime _now = DateTime.now();

  @override
  void initState() {
    super.initState();
    _feedback = CounterFeedbackHelper();
    _minuteTimer = Timer.periodic(const Duration(minutes: 1), (_) {
      if (mounted) setState(() => _now = DateTime.now());
    });
  }

  @override
  void dispose() {
    _minuteTimer?.cancel();
    _feedback.dispose();
    super.dispose();
  }

  Future<void> _handleQuickCount(
    Ziker ziker,
    int hadithIndex,
    int repeatTarget,
  ) async {
    final settingState = context.read<SettingBloc>().state;
    final setting =
        settingState is LoadedSettingState ? settingState.setting : Setting.defaults();
    final completed = await context.read<ZikerProgressCubit>().increment(
          zikerId: ziker.id,
          hadithIndex: hadithIndex,
          repeatTarget: repeatTarget,
        );
    await _feedback.onStep(setting, completed: completed);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AzkarBloc, AzkarState>(
      builder: (context, azkarState) {
        return BlocBuilder<PrayerTimesScreenCubit, PrayerTimesScreenState>(
          builder: (context, prayerState) {
            return BlocBuilder<ZikerProgressCubit, ZikerProgressState>(
              builder: (context, progressState) {
                return BlocBuilder<QuranProgressCubit, QuranProgressState>(
                  builder: (context, quranState) {
                    return HomeContentWidget(
                      now: _now,
                      azkarState: azkarState,
                      prayerState: prayerState,
                      progressState: progressState,
                      progressCubit: context.read<ZikerProgressCubit>(),
                      quranState: quranState,
                      onSearchTap: () =>
                          Navigator.pushNamed(context, AppRoutes.search),
                      onSettingsTap: () => SettingsSheet.show(context),
                      onPrayerTap: widget.onSwitchToPrayerTab,
                      onOpenWird: (ziker) {
                        Navigator.pushNamed(
                          context,
                          AppRoutes.zikerDetail,
                          arguments:
                              ZikerDetailArgs(ziker: ziker, categoryType: 1),
                        );
                      },
                      onQuickCount: _handleQuickCount,
                      onQuranResumeTap: () {
                        final page = quranState.lastRead?.pageNumber ?? 1;
                        Navigator.pushNamed(
                          context,
                          AppRoutes.quranReader,
                          arguments: QuranReaderArgs(initialPage: page),
                        );
                      },
                      onQuranIndexTap: () =>
                          Navigator.pushNamed(context, AppRoutes.quranIndex),
                      onJourneyTap: () =>
                          Navigator.pushNamed(context, AppRoutes.journey),
                      onWillTap: () =>
                          Navigator.pushNamed(context, AppRoutes.will),
                      onAboutTap: () =>
                          Navigator.pushNamed(context, AppRoutes.about),
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }
}
