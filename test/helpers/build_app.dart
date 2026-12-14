import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahih_azkar/core/theme/app_theme.dart';
import 'package:sahih_azkar/generated/l10n.dart';

Widget buildApp({
  required Widget child,
  List<BlocProvider> providers = const [],
  ThemeMode themeMode = ThemeMode.light,
}) {
  final app = MaterialApp(
    locale: const Locale('ar'),
    supportedLocales: S.supportedLocales,
    localizationsDelegates: S.localizationsDelegates,
    theme: AppTheme.light,
    darkTheme: AppTheme.dark,
    themeMode: themeMode,
    home: Scaffold(body: child),
  );

  if (providers.isEmpty) return app;
  return MultiBlocProvider(providers: providers, child: app);
}

Widget buildAppSimple({
  required Widget child,
  ThemeMode themeMode = ThemeMode.light,
}) {
  return buildApp(child: child, themeMode: themeMode);
}
