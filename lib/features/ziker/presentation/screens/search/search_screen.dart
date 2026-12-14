import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:sahih_azkar/core/routes/app_routes.dart';
import 'package:sahih_azkar/core/routes/route_args.dart';
import 'package:sahih_azkar/core/theme/context_ext.dart';
import 'package:sahih_azkar/injection_container.dart' as di;
import 'package:sahih_azkar/features/ziker/presentation/bloc/azkar/azkar/AzkarBloc.dart';
import 'package:sahih_azkar/features/ziker/presentation/bloc/search/SearchCubit.dart';
import 'package:sahih_azkar/features/ziker/presentation/bloc/search/SearchState.dart';
import 'search_content_widget.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key, this.initialScope = 0});

  final int initialScope;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late final TextEditingController _controller;
  late final SearchCubit _cubit;
  late int _scope;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _scope = widget.initialScope;
    _cubit = di.sl<SearchCubit>();
    _buildIndexFromAzkarBloc();
  }

  void _buildIndexFromAzkarBloc() {
    final azkarState = context.read<AzkarBloc>().state;
    if (azkarState is LoadedAzkarState) {
      _cubit.buildIndex({
        1: azkarState.azkarWithoutPray,
        2: azkarState.pryaAzkar,
        3: azkarState.haijAzkar,
        4: azkarState.omraAzkar,
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _cubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: Scaffold(
        backgroundColor: context.colors.bg,
        body: SafeArea(
          child: BlocBuilder<SearchCubit, SearchState>(
            builder: (context, state) {
              return SearchContentWidget(
                controller: _controller,
                state: state,
                selectedScope: _scope,
                onQueryChanged: (q) {
                  setState(() {});
                  _cubit.onQueryChanged(q);
                },
                onClear: () {
                  _controller.clear();
                  setState(() {});
                  _cubit.clear();
                },
                onScopeChanged: (scope) => setState(() => _scope = scope),
                onResultTap: (result) {
                  FocusScope.of(context).unfocus();
                  Navigator.pushNamed(
                    context,
                    AppRoutes.zikerDetail,
                    arguments: ZikerDetailArgs(
                      ziker: result.ziker,
                      categoryType: result.type,
                      initialPage: result.hadithIndex,
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
