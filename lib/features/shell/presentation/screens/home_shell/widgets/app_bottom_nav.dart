import 'package:flutter/material.dart';

import 'package:sahih_azkar/core/feature_flags.dart';
import 'package:sahih_azkar/core/theme/context_ext.dart';
import 'package:sahih_azkar/generated/l10n.dart';

class AppBottomNav extends StatelessWidget {
  const AppBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final colors = context.colors;

    final destinations = <NavigationDestination>[
      NavigationDestination(
        icon: const Icon(Icons.wb_sunny_outlined),
        selectedIcon: const Icon(Icons.wb_sunny_rounded),
        label: s.navToday,
      ),
      NavigationDestination(
        icon: const Icon(Icons.menu_book_outlined),
        selectedIcon: const Icon(Icons.menu_book_rounded),
        label: s.navLibrary,
      ),
      NavigationDestination(
        icon: const Icon(Icons.grain_outlined),
        selectedIcon: const Icon(Icons.grain_rounded),
        label: s.navMesbaha,
      ),
      NavigationDestination(
        icon: const Icon(Icons.mosque_outlined),
        selectedIcon: const Icon(Icons.mosque_rounded),
        label: s.navPrayer,
      ),
      if (FeatureFlags.calendarEnabled)
        NavigationDestination(
          icon: const Icon(Icons.calendar_month_outlined),
          selectedIcon: const Icon(Icons.calendar_month_rounded),
          label: s.navCalendar,
        ),
    ];

    return Container(
      decoration: BoxDecoration(
        color: colors.navBg,
        border: Border(top: BorderSide(color: colors.border)),
      ),
      child: NavigationBar(
        selectedIndex: currentIndex.clamp(0, destinations.length - 1),
        onDestinationSelected: onTap,
        backgroundColor: Colors.transparent,
        indicatorColor: colors.accentSoft,
        elevation: 0,
        destinations: destinations,
      ),
    );
  }
}
