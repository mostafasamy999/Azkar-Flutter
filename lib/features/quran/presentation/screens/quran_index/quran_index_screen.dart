import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahih_azkar/core/routes/app_routes.dart';
import 'package:sahih_azkar/core/routes/route_args.dart';
import 'package:sahih_azkar/core/theme/context_ext.dart';
import 'package:sahih_azkar/features/quran/presentation/bloc/quran_progress_cubit.dart';
import 'package:sahih_azkar/features/quran/presentation/bloc/quran_progress_state.dart';

import 'quran_index_content_widget.dart';

class QuranIndexScreen extends StatefulWidget {
  const QuranIndexScreen({super.key});

  @override
  State<QuranIndexScreen> createState() => _QuranIndexScreenState();
}

class _QuranIndexScreenState extends State<QuranIndexScreen> {
  final TextEditingController _searchController = TextEditingController();
  int _selectedTab = 0;
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.bg,
      body: SafeArea(
        child: BlocBuilder<QuranProgressCubit, QuranProgressState>(
          builder: (context, progressState) {
            return QuranIndexContentWidget(
              progressState: progressState,
              selectedTab: _selectedTab,
              searchController: _searchController,
              query: _query,
              onTabChanged: (tab) => setState(() => _selectedTab = tab),
              onQueryChanged: (q) => setState(() => _query = q),
              onOpenPage: (page) {
                Navigator.pushNamed(
                  context,
                  AppRoutes.quranReader,
                  arguments: QuranReaderArgs(initialPage: page),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
