import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quran/quran.dart' as quran;
import 'package:sahih_azkar/core/routes/app_routes.dart';
import 'package:sahih_azkar/core/theme/context_ext.dart';
import 'package:sahih_azkar/features/quran/presentation/bloc/quran_progress_cubit.dart';
import 'package:sahih_azkar/features/quran/presentation/bloc/quran_progress_state.dart';
import 'package:sahih_azkar/features/ziker/presentation/bloc/azkar/setting/SettingBloc.dart';

import 'quran_reader_content_widget.dart';
import 'widgets/mushaf_page_view.dart';

class QuranReaderScreen extends StatefulWidget {
  const QuranReaderScreen({
    super.key,
    required this.initialPage,
  });

  final int initialPage;

  @override
  State<QuranReaderScreen> createState() => _QuranReaderScreenState();
}

class _QuranReaderScreenState extends State<QuranReaderScreen> {
  late final PageController _pageController;
  late int _currentPage;
  bool _showChrome = false;
  bool _useTextMode = false;

  @override
  void initState() {
    super.initState();
    _currentPage = widget.initialPage.clamp(1, quran.totalPagesCount);
    _pageController = PageController(initialPage: _currentPage - 1);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<QuranProgressCubit>().recordPage(_currentPage);
        _precacheAdjacent(_currentPage);
      }
    });
  }

  void _precacheAdjacent(int page) {
    for (final neighbor in [page - 1, page + 1]) {
      if (neighbor >= 1 && neighbor <= quran.totalPagesCount) {
        precacheImage(
          AssetImage(MushafPageView.assetPathForPage(neighbor)),
          context,
        );
      }
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.bg,
      body: SafeArea(
        bottom: false,
        child: BlocBuilder<SettingBloc, SettingState>(
          builder: (context, _) {
            return BlocBuilder<QuranProgressCubit, QuranProgressState>(
              builder: (context, progressState) {
                return QuranReaderContentWidget(
                  pageController: _pageController,
                  currentPage: _currentPage,
                  isBookmarked: progressState.bookmarkedPage == _currentPage,
                  showChrome: _showChrome,
                  useTextMode: _useTextMode,
                  onToggleChrome: () =>
                      setState(() => _showChrome = !_showChrome),
                  onToggleMode: () =>
                      setState(() => _useTextMode = !_useTextMode),
                  onPageChanged: (page) {
                    setState(() => _currentPage = page);
                    context.read<QuranProgressCubit>().recordPage(page);
                    _precacheAdjacent(page);
                  },
                  onToggleBookmark: () => context
                      .read<QuranProgressCubit>()
                      .toggleBookmark(_currentPage),
                  onOpenIndex: () => Navigator.pushReplacementNamed(
                    context,
                    AppRoutes.quranIndex,
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
