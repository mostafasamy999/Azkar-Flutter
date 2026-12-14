import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/routes/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/notification_helper.dart';
import 'features/prayer_times/presentation/bloc/PrayerTimesScreenCubit.dart';
import 'features/quran/presentation/bloc/quran_progress_cubit.dart';
import 'features/tasbeeh/presentation/bloc/tasbeeh_cubit.dart';
import 'features/ziker/presentation/bloc/azkar/azkar/AzkarBloc.dart';
import 'features/ziker/presentation/bloc/azkar/setting/SettingBloc.dart';
import 'features/ziker/presentation/bloc/progress/ziker_progress_cubit.dart';
import 'generated/l10n.dart';
import 'injection_container.dart' as di;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  NotificationHelper.init();
  await di.init();
  runApp(const SahihAzkarApp());
}

class SahihAzkarApp extends StatelessWidget {
  const SahihAzkarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => di.sl<AzkarBloc>()..add(GetAllAzkarTitlesEvent()),
        ),
        BlocProvider(
          create: (_) => di.sl<SettingBloc>()..add(GetOldSettingEvent()),
        ),
        BlocProvider(
          create: (_) => di.sl<ZikerProgressCubit>()..load(),
        ),
        BlocProvider(
          create: (_) => di.sl<TasbeehCubit>()..load(),
        ),
        BlocProvider(
          create: (_) => di.sl<QuranProgressCubit>()..load(),
        ),
        BlocProvider(
          create: (_) => di.sl<PrayerTimesScreenCubit>()..load(),
        ),
      ],
      child: BlocBuilder<SettingBloc, SettingState>(
        builder: (context, settingState) {
          final themeMode = settingState is LoadedSettingState
              ? settingState.setting.themeMode
              : ThemeMode.system;

          return MaterialApp(
            debugShowCheckedModeBanner: false,
            locale: const Locale('ar'),
            supportedLocales: S.supportedLocales,
            localizationsDelegates: S.localizationsDelegates,
            onGenerateTitle: (context) => S.of(context).appTitle,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: themeMode,
            initialRoute: AppRoutes.splash,
            onGenerateRoute: AppRoutes.onGenerateRoute,
          );
        },
      ),
    );
  }
}
