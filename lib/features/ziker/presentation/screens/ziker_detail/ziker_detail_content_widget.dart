import 'package:flutter/material.dart';

import 'package:sahih_azkar/core/theme/app_spacing.dart';
import 'package:sahih_azkar/core/theme/context_ext.dart';
import 'package:sahih_azkar/core/ui/app_icon_button.dart';
import 'package:sahih_azkar/core/ui/app_top_bar.dart';
import 'package:sahih_azkar/core/ui/counter_button.dart';
import 'package:sahih_azkar/core/ui/linear_progress.dart';
import 'package:sahih_azkar/core/utils/Utils.dart';
import 'package:sahih_azkar/generated/l10n.dart';
import 'package:sahih_azkar/features/ziker/domain/entities/Hadith.dart';
import 'package:sahih_azkar/features/ziker/domain/entities/Ziker.dart';
import 'package:sahih_azkar/features/ziker/presentation/bloc/progress/ziker_progress_state.dart';
import 'widgets/ziker_hadith_page.dart';

class ZikerDetailContentWidget extends StatelessWidget {
  const ZikerDetailContentWidget({
    super.key,
    required this.ziker,
    required this.pageController,
    required this.currentPage,
    required this.progressState,
    required this.onPageChanged,
    required this.onCountTap,
    required this.onResetTap,
    required this.onShareTap,
    required this.onCopyTap,
    required this.onFootnoteTap,
    required this.onOpenQuran,
  });

  final Ziker ziker;
  final PageController pageController;
  final int currentPage;
  final ZikerProgressState progressState;
  final ValueChanged<int> onPageChanged;
  final VoidCallback onCountTap;
  final VoidCallback onResetTap;
  final VoidCallback onShareTap;
  final VoidCallback onCopyTap;
  final ValueChanged<String> onFootnoteTap;
  final ValueChanged<List<QuranReference>> onOpenQuran;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final colors = context.colors;
    final total = ziker.arr.length;
    final safeIndex = currentPage.clamp(0, total - 1);
    final currentHadith = ziker.arr[safeIndex];
    final currentCount = progressState.countFor(ziker.id, safeIndex);
    final cleanTitle = ziker.name.removeNumberInParentheses().trim();

    return Column(
      children: [
        AppTopBar(
          title: cleanTitle,
          subtitle: '${safeIndex + 1} / $total'.replaceArabicNumbers(),
          showBack: true,
          actions: [
            AppIconButton(
              icon: Icons.copy_rounded,
              semanticsLabel: s.copyTooltip,
              onPressed: onCopyTap,
            ),
            const SizedBox(width: AppSpacing.xs),
            AppIconButton(
              icon: Icons.share_rounded,
              semanticsLabel: s.shareTooltip,
              onPressed: onShareTap,
            ),
            if (ziker.hasCounter) ...[
              const SizedBox(width: AppSpacing.xs),
              AppIconButton(
                icon: Icons.refresh_rounded,
                semanticsLabel: s.resetCounterTooltip,
                onPressed: onResetTap,
              ),
            ],
          ],
        ),
        Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.xs,
          ),
          child: LinearProgress(
            value: total == 0 ? 0 : (safeIndex + 1) / total,
          ),
        ),
        Expanded(
          child: PageView.builder(
            controller: pageController,
            itemCount: total,
            onPageChanged: onPageChanged,
            itemBuilder: (context, index) {
              final hadith = ziker.arr[index];
              return ZikerHadithPage(
                hadith: hadith,
                hasCounter: ziker.hasCounter,
                onTapText: onCountTap,
                onFootnoteTap: onFootnoteTap,
                onOpenQuran: () {
                  final refs = hadith.quranReferences;
                  if (refs != null && refs.isNotEmpty) {
                    onOpenQuran(refs);
                  }
                },
              );
            },
          ),
        ),
        if (ziker.hasCounter)
          Container(
            padding: const EdgeInsetsDirectional.fromSTEB(
              AppSpacing.lg,
              AppSpacing.md,
              AppSpacing.lg,
              AppSpacing.lg,
            ),
            decoration: BoxDecoration(
              color: colors.navBg,
              border: Border(top: BorderSide(color: colors.border)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CounterButton(
                  current: currentCount,
                  target: currentHadith.no_repeat,
                  onTap: onCountTap,
                  size: 100,
                ),
              ],
            ),
          ),
      ],
    );
  }
}
