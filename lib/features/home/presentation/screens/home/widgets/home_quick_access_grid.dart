import 'package:flutter/material.dart';

import 'package:sahih_azkar/core/feature_flags.dart';
import 'package:sahih_azkar/core/theme/app_spacing.dart';
import 'package:sahih_azkar/core/ui/quick_access_tile.dart';
import 'package:sahih_azkar/generated/l10n.dart';

class HomeQuickAccessGrid extends StatelessWidget {
  const HomeQuickAccessGrid({
    super.key,
    required this.onQuranTap,
    required this.onJourneyTap,
    required this.onWillTap,
    required this.onAboutTap,
  });

  final VoidCallback onQuranTap;
  final VoidCallback onJourneyTap;
  final VoidCallback onWillTap;
  final VoidCallback onAboutTap;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final tiles = <Widget>[
      QuickAccessTile(
        icon: Icons.auto_stories_rounded,
        title: s.quranTitle,
        subtitle: s.quranSubtitle,
        onTap: onQuranTap,
      ),
      QuickAccessTile(
        icon: Icons.explore_rounded,
        title: s.journeyTitle,
        subtitle: s.journeySubtitle,
        onTap: onJourneyTap,
      ),
      if (FeatureFlags.booksEnabled)
        QuickAccessTile(
          icon: Icons.library_books_rounded,
          title: s.booksTitle,
          subtitle: s.booksSubtitle,
          onTap: () {},
        ),
      QuickAccessTile(
        icon: Icons.description_rounded,
        title: s.willTitle,
        subtitle: s.willSubtitle,
        onTap: onWillTap,
      ),
      QuickAccessTile(
        icon: Icons.info_outline_rounded,
        title: s.aboutTitle,
        subtitle: s.aboutSubtitle,
        onTap: onAboutTap,
      ),
    ];

    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: AppSpacing.md,
      mainAxisSpacing: AppSpacing.md,
      childAspectRatio: 1.55,
      children: tiles,
    );
  }
}
