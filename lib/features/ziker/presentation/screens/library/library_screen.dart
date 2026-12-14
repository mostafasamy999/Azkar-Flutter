import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:sahih_azkar/core/routes/app_routes.dart';
import 'package:sahih_azkar/core/routes/route_args.dart';
import 'package:sahih_azkar/features/ziker/presentation/bloc/azkar/azkar/AzkarBloc.dart';
import 'package:sahih_azkar/features/ziker/presentation/bloc/progress/ziker_progress_cubit.dart';
import 'package:sahih_azkar/features/ziker/presentation/bloc/progress/ziker_progress_state.dart';
import 'library_content_widget.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  int _selectedCategory = 1;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AzkarBloc, AzkarState>(
      builder: (context, azkarState) {
        return BlocBuilder<ZikerProgressCubit, ZikerProgressState>(
          builder: (context, _) {
            return LibraryContentWidget(
              azkarState: azkarState,
              selectedCategory: _selectedCategory,
              progressCubit: context.read<ZikerProgressCubit>(),
              onCategoryChanged: (cat) => setState(() => _selectedCategory = cat),
              onZikerTap: (ziker) {
                Navigator.pushNamed(
                  context,
                  AppRoutes.zikerDetail,
                  arguments: ZikerDetailArgs(
                    ziker: ziker,
                    categoryType: _selectedCategory,
                  ),
                );
              },
              onSearchTap: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.search,
                  arguments: SearchArgs(initialScope: _selectedCategory),
                );
              },
              onRetry: () =>
                  context.read<AzkarBloc>().add(GetAllAzkarTitlesEvent()),
            );
          },
        );
      },
    );
  }
}
