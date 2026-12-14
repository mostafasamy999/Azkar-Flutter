import 'package:flutter/material.dart';

import 'package:sahih_azkar/core/theme/app_spacing.dart';
import 'package:sahih_azkar/core/ui/app_segmented_tabs.dart';
import 'package:sahih_azkar/core/ui/app_top_bar.dart';
import 'package:sahih_azkar/core/ui/empty_view.dart';
import 'package:sahih_azkar/core/ui/error_view.dart';
import 'package:sahih_azkar/core/ui/loading_view.dart';
import 'package:sahih_azkar/generated/l10n.dart';
import 'package:sahih_azkar/features/ziker/domain/entities/Ziker.dart';
import 'package:sahih_azkar/features/ziker/presentation/bloc/azkar/azkar/AzkarBloc.dart';
import 'widgets/journey_step_tile.dart';

class JourneyContentWidget extends StatelessWidget {
  const JourneyContentWidget({
    super.key,
    required this.azkarState,
    required this.selectedType,
    required this.onTypeChanged,
    required this.onStepTap,
    required this.onRetry,
  });

  final AzkarState azkarState;

  /// 3 = Hajj, 4 = Omra.
  final int selectedType;
  final ValueChanged<int> onTypeChanged;
  final ValueChanged<Ziker> onStepTap;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Column(
      children: [
        AppTopBar(title: s.journeyTitle, showBack: true),
        Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.sm,
          ),
          child: AppSegmentedTabs<int>(
            items: const [3, 4],
            selected: selectedType,
            labelBuilder: (id) => id == 3 ? s.journeyHajjTab : s.journeyOmraTab,
            onChanged: onTypeChanged,
          ),
        ),
        Expanded(child: _buildList(s)),
      ],
    );
  }

  Widget _buildList(S s) {
    final state = azkarState;
    if (state is LoadingAzkarState || state is AzkarInitial) {
      return const LoadingView();
    }
    if (state is ErrorAzkarState) {
      return ErrorView(message: state.message, onRetry: onRetry);
    }
    if (state is! LoadedAzkarState) {
      return EmptyView(title: s.emptyGeneric);
    }

    final items = selectedType == 3 ? state.haijAzkar : state.omraAzkar;
    if (items.isEmpty) {
      return EmptyView(title: s.emptyGeneric);
    }

    return ListView.builder(
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.lg,
        AppSpacing.sm,
        AppSpacing.lg,
        AppSpacing.xxl,
      ),
      itemCount: items.length,
      itemBuilder: (_, index) {
        final ziker = items[index];
        return JourneyStepTile(
          stepNumber: index + 1,
          ziker: ziker,
          isLast: index == items.length - 1,
          onTap: () => onStepTap(ziker),
        );
      },
    );
  }
}
