import 'package:flutter/material.dart';

import 'package:sahih_azkar/core/theme/app_spacing.dart';
import 'package:sahih_azkar/core/ui/app_icon_button.dart';
import 'package:sahih_azkar/core/ui/app_segmented_tabs.dart';
import 'package:sahih_azkar/core/ui/app_top_bar.dart';
import 'package:sahih_azkar/core/ui/empty_view.dart';
import 'package:sahih_azkar/core/ui/error_view.dart';
import 'package:sahih_azkar/core/ui/loading_view.dart';
import 'package:sahih_azkar/generated/l10n.dart';
import 'package:sahih_azkar/features/ziker/domain/entities/Ziker.dart';
import 'package:sahih_azkar/features/ziker/presentation/bloc/azkar/azkar/AzkarBloc.dart';
import 'package:sahih_azkar/features/ziker/presentation/bloc/progress/ziker_progress_cubit.dart';
import 'widgets/library_ziker_card.dart';

class LibraryContentWidget extends StatelessWidget {
  const LibraryContentWidget({
    super.key,
    required this.azkarState,
    required this.selectedCategory,
    required this.progressCubit,
    required this.onCategoryChanged,
    required this.onZikerTap,
    required this.onSearchTap,
    required this.onRetry,
  });

  final AzkarState azkarState;
  final int selectedCategory;
  final ZikerProgressCubit progressCubit;
  final ValueChanged<int> onCategoryChanged;
  final ValueChanged<Ziker> onZikerTap;
  final VoidCallback onSearchTap;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Column(
      children: [
        AppTopBar(
          title: s.navLibrary,
          actions: [
            AppIconButton(
              icon: Icons.search_rounded,
              semanticsLabel: s.searchTooltip,
              onPressed: onSearchTap,
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.sm,
          ),
          child: AppSegmentedTabs<int>(
            items: const [1, 2, 3, 4],
            selected: selectedCategory,
            labelBuilder: (id) => switch (id) {
              1 => s.catDailyAzkar,
              2 => s.catSalawat,
              3 => s.catHajj,
              _ => s.catOmra,
            },
            onChanged: onCategoryChanged,
          ),
        ),
        Expanded(child: _buildList(context, s)),
      ],
    );
  }

  Widget _buildList(BuildContext context, S s) {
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

    final items = switch (selectedCategory) {
      1 => state.azkarWithoutPray,
      2 => state.pryaAzkar,
      3 => state.haijAzkar,
      _ => state.omraAzkar,
    };

    if (items.isEmpty) {
      return EmptyView(title: s.emptyGeneric);
    }

    return ListView.separated(
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.lg,
        AppSpacing.sm,
        AppSpacing.lg,
        AppSpacing.xxl,
      ),
      itemCount: items.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md),
      itemBuilder: (_, index) {
        final ziker = items[index];
        return LibraryZikerCard(
          ziker: ziker,
          completedCount: progressCubit.completedFor(ziker),
          onTap: () => onZikerTap(ziker),
        );
      },
    );
  }
}
