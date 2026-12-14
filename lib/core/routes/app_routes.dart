import 'package:flutter/material.dart';

import '../../features/info/presentation/screens/about/about_screen.dart';
import '../../features/info/presentation/screens/will/will_screen.dart';
import '../../features/quran/presentation/screens/quran_index/quran_index_screen.dart';
import '../../features/quran/presentation/screens/quran_reader/quran_reader_screen.dart';
import '../../features/shell/presentation/screens/home_shell/home_shell_screen.dart';
import '../../features/shell/presentation/screens/splash/splash_screen.dart';
import '../../features/ziker/presentation/screens/journey/journey_screen.dart';
import '../../features/ziker/presentation/screens/search/search_screen.dart';
import '../../features/ziker/presentation/screens/ziker_detail/ziker_detail_screen.dart';
import '../../generated/l10n.dart';
import '../ui/error_view.dart';
import 'route_args.dart';

class AppRoutes {
  const AppRoutes._();

  static const String splash = '/';
  static const String home = '/home';
  static const String zikerDetail = '/ziker-detail';
  static const String search = '/search';
  static const String journey = '/journey';
  static const String will = '/will';
  static const String about = '/about';
  static const String quranIndex = '/quran';
  static const String quranReader = '/quran-reader';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    return switch (settings.name) {
      splash => MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const SplashScreen(),
        ),
      home => MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const HomeShellScreen(),
        ),
      zikerDetail => _buildZikerDetail(settings),
      search => _buildSearch(settings),
      journey => MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const JourneyScreen(),
        ),
      will => MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const WillScreen(),
        ),
      about => MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const AboutScreen(),
        ),
      quranIndex => MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const QuranIndexScreen(),
        ),
      quranReader => _buildQuranReader(settings),
      _ => _unknownRoute(settings),
    };
  }

  static Route<dynamic> _buildQuranReader(RouteSettings settings) {
    final args = settings.arguments;
    final initialPage = args is QuranReaderArgs ? args.initialPage : 1;
    return MaterialPageRoute<void>(
      settings: settings,
      builder: (_) => QuranReaderScreen(initialPage: initialPage),
    );
  }

  static Route<dynamic> _buildZikerDetail(RouteSettings settings) {
    final args = settings.arguments;
    if (args is! ZikerDetailArgs) {
      return _unknownRoute(settings);
    }
    return MaterialPageRoute<void>(
      settings: settings,
      builder: (_) => ZikerDetailScreen(
        ziker: args.ziker,
        categoryType: args.categoryType,
        initialPage: args.initialPage,
      ),
    );
  }

  static Route<dynamic> _buildSearch(RouteSettings settings) {
    final args = settings.arguments;
    final initialScope = args is SearchArgs ? args.initialScope : 0;
    return MaterialPageRoute<void>(
      settings: settings,
      builder: (_) => SearchScreen(initialScope: initialScope),
    );
  }

  static Route<dynamic> _unknownRoute(RouteSettings settings) {
    return MaterialPageRoute<void>(
      settings: settings,
      builder: (context) => Scaffold(
        body: ErrorView(message: S.of(context).routeNotFound),
      ),
    );
  }
}
