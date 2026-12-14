import 'package:flutter/material.dart';

import 'package:sahih_azkar/core/theme/app_spacing.dart';
import 'package:sahih_azkar/core/theme/context_ext.dart';
import 'package:sahih_azkar/core/ui/app_chip.dart';
import 'package:sahih_azkar/core/ui/app_top_bar.dart';
import 'package:sahih_azkar/core/ui/empty_view.dart';
import 'package:sahih_azkar/core/ui/section_header.dart';
import 'package:sahih_azkar/core/utils/Utils.dart';
import 'package:sahih_azkar/generated/l10n.dart';
import 'package:sahih_azkar/features/ziker/presentation/bloc/search/SearchState.dart';
import 'widgets/search_result_card.dart';

class SearchContentWidget extends StatelessWidget {
  const SearchContentWidget({
    super.key,
    required this.controller,
    required this.state,
    required this.selectedScope,
    required this.onQueryChanged,
    required this.onClear,
    required this.onScopeChanged,
    required this.onResultTap,
  });

  final TextEditingController controller;
  final SearchState state;
  final int selectedScope;
  final ValueChanged<String> onQueryChanged;
  final VoidCallback onClear;
  final ValueChanged<int> onScopeChanged;
  final ValueChanged<SearchResult> onResultTap;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final colors = context.colors;

    return Column(
      children: [
        AppTopBar(title: s.searchTooltip, showBack: true),
        Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.lg,
          ),
          child: TextField(
            controller: controller,
            autofocus: true,
            onChanged: onQueryChanged,
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: s.searchHint,
              prefixIcon: Icon(Icons.search_rounded, color: colors.muted),
              suffixIcon: controller.text.isNotEmpty
                  ? IconButton(
                      tooltip: s.clearSearchTooltip,
                      icon: Icon(Icons.close_rounded, color: colors.muted),
                      onPressed: onClear,
                    )
                  : null,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        SizedBox(
          height: 40,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: AppSpacing.lg,
            ),
            children: [
              _scopeChip(0, s.searchScopeAll),
              const SizedBox(width: AppSpacing.sm),
              _scopeChip(1, s.catDailyAzkar),
              const SizedBox(width: AppSpacing.sm),
              _scopeChip(2, s.catSalawat),
              const SizedBox(width: AppSpacing.sm),
              _scopeChip(3, s.catHajj),
              const SizedBox(width: AppSpacing.sm),
              _scopeChip(4, s.catOmra),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Expanded(child: _buildBody(context, s)),
      ],
    );
  }

  Widget _scopeChip(int scope, String label) {
    return AppChip(
      label: label,
      selected: selectedScope == scope,
      onTap: () => onScopeChanged(scope),
    );
  }

  Widget _buildBody(BuildContext context, S s) {
    final current = state;
    if (current is SearchInitial) {
      return EmptyView(
        icon: Icons.search_rounded,
        title: s.searchInitialTitle,
        subtitle: s.searchInitialSubtitle,
      );
    }
    if (current is SearchQueryTooShortState) {
      return EmptyView(
        icon: Icons.short_text_rounded,
        title: s.searchTooShort,
      );
    }
    if (current is SearchEmptyState) {
      return EmptyView(
        icon: Icons.search_off_rounded,
        title: s.searchNoResults(current.query),
      );
    }
    if (current is! SearchLoadedState) {
      return const SizedBox.shrink();
    }

    final filtered = selectedScope == 0
        ? current.results
        : current.results.where((r) => r.type == selectedScope).toList();

    if (filtered.isEmpty) {
      return EmptyView(
        icon: Icons.search_off_rounded,
        title: s.searchNoResults(current.query),
      );
    }

    return ListView.separated(
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.lg,
        AppSpacing.xs,
        AppSpacing.lg,
        AppSpacing.xxl,
      ),
      itemCount: filtered.length + 1,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
      itemBuilder: (_, index) {
        if (index == 0) {
          return SectionHeader(
            title: s.searchTooltip,
            countLabel: filtered.length.toString().replaceArabicNumbers(),
          );
        }
        final result = filtered[index - 1];
        return SearchResultCard(
          result: result,
          onTap: () => onResultTap(result),
        );
      },
    );
  }
}
