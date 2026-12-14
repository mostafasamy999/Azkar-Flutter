import 'package:flutter/material.dart';

import 'package:sahih_azkar/core/theme/app_spacing.dart';
import 'package:sahih_azkar/core/theme/context_ext.dart';
import 'package:sahih_azkar/core/ui/app_chip.dart';
import 'package:sahih_azkar/core/ui/app_icon_button.dart';
import 'package:sahih_azkar/core/ui/app_segmented_tabs.dart';
import 'package:sahih_azkar/core/ui/app_soft_card.dart';
import 'package:sahih_azkar/core/ui/app_top_bar.dart';
import 'package:sahih_azkar/core/ui/counter_button.dart';
import 'package:sahih_azkar/core/utils/Utils.dart';
import 'package:sahih_azkar/generated/l10n.dart';
import 'package:sahih_azkar/features/tasbeeh/presentation/bloc/tasbeeh_state.dart';
import 'widgets/mesbaha_blind_overlay.dart';

class MesbahaContentWidget extends StatelessWidget {
  const MesbahaContentWidget({
    super.key,
    required this.state,
    required this.onTapCount,
    required this.onSelectPhrase,
    required this.onSelectTarget,
    required this.onReset,
    required this.onToggleBlindMode,
  });

  final TasbeehState state;
  final VoidCallback onTapCount;
  final ValueChanged<int> onSelectPhrase;
  final ValueChanged<int> onSelectTarget;
  final VoidCallback onReset;
  final VoidCallback onToggleBlindMode;

  List<String> _phrases(S s) => [
        s.mesbahaPhraseSubhanAllah,
        s.mesbahaPhraseAlhamdulillah,
        s.mesbahaPhraseAllahuAkbar,
        s.mesbahaPhraseLaIlahaIllaAllah,
      ];

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final colors = context.colors;
    final phrases = _phrases(s);
    final currentPhrase = phrases[state.phraseIndex.clamp(0, phrases.length - 1)];

    if (state.blindMode) {
      return MesbahaBlindOverlay(
        count: state.count,
        target: state.target,
        phrase: currentPhrase,
        onTapAnywhere: onTapCount,
        onExit: onToggleBlindMode,
      );
    }

    return Column(
      children: [
        AppTopBar(
          title: s.mesbahaTitle,
          actions: [
            AppIconButton(
              icon: Icons.visibility_off_rounded,
              semanticsLabel: s.mesbahaBlindMode,
              onPressed: onToggleBlindMode,
            ),
            const SizedBox(width: AppSpacing.xs),
            AppIconButton(
              icon: Icons.refresh_rounded,
              semanticsLabel: s.mesbahaResetConfirm,
              onPressed: onReset,
            ),
          ],
        ),
        SizedBox(
          height: 44,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: AppSpacing.lg,
            ),
            itemCount: phrases.length,
            separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.sm),
            itemBuilder: (_, idx) => AppChip(
              label: phrases[idx],
              selected: state.phraseIndex == idx,
              onTap: () => onSelectPhrase(idx),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            AppSpacing.lg,
            AppSpacing.md,
            AppSpacing.lg,
            0,
          ),
          child: AppSegmentedTabs<int>(
            items: const [33, 99, 100, 0],
            selected: state.target,
            labelBuilder: (t) =>
                t == 0 ? s.mesbahaTargetOpen : t.toString().replaceArabicNumbers(),
            onChanged: onSelectTarget,
          ),
        ),
        Expanded(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onTapCount,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsetsDirectional.symmetric(
                    horizontal: AppSpacing.xl,
                  ),
                  child: Text(
                    currentPhrase,
                    style: context.text.headlineMedium?.copyWith(
                      color: colors.text,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
                CounterButton(
                  current: state.count,
                  target: state.target,
                  onTap: onTapCount,
                  size: 168,
                ),
                const SizedBox(height: AppSpacing.xxl),
                Padding(
                  padding: const EdgeInsetsDirectional.symmetric(
                    horizontal: AppSpacing.lg,
                  ),
                  child: AppSoftCard(
                    padding: const EdgeInsetsDirectional.symmetric(
                      horizontal: AppSpacing.lg,
                      vertical: AppSpacing.md,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text(
                          s.mesbahaRoundLabel(
                            state.rounds.toString().replaceArabicNumbers(),
                          ),
                          style: context.text.bodyMedium?.copyWith(
                            color: colors.accent,
                          ),
                        ),
                        Text(
                          s.mesbahaTotalToday(
                            state.totalToday.toString().replaceArabicNumbers(),
                          ),
                          style: context.text.bodyMedium?.copyWith(
                            color: colors.muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
