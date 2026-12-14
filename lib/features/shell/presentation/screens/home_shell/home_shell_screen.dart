import 'package:flutter/material.dart';

import 'package:sahih_azkar/core/feature_flags.dart';
import 'package:sahih_azkar/core/theme/context_ext.dart';
import 'package:sahih_azkar/features/home/presentation/screens/home/home_screen.dart';
import 'package:sahih_azkar/features/prayer_times/presentation/screens/prayer/prayer_screen.dart';
import 'package:sahih_azkar/features/tasbeeh/presentation/screens/mesbaha/mesbaha_screen.dart';
import 'package:sahih_azkar/features/ziker/presentation/screens/library/library_screen.dart';
import 'widgets/app_bottom_nav.dart';

class HomeShellScreen extends StatefulWidget {
  const HomeShellScreen({super.key});

  @override
  State<HomeShellScreen> createState() => _HomeShellScreenState();
}

class _HomeShellScreenState extends State<HomeShellScreen> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      HomeScreen(onSwitchToPrayerTab: () => setState(() => _index = 3)),
      const LibraryScreen(),
      const MesbahaScreen(),
      const PrayerScreen(),
      if (FeatureFlags.calendarEnabled) const SizedBox.shrink(),
    ];

    return Scaffold(
      backgroundColor: context.colors.bg,
      body: SafeArea(
        child: IndexedStack(
          index: _index.clamp(0, pages.length - 1),
          children: pages,
        ),
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _index,
        onTap: (next) => setState(() => _index = next),
      ),
    );
  }
}
