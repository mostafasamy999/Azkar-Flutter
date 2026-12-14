import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../features/ziker/presentation/bloc/azkar/setting/SettingBloc.dart';
import 'app_colors.dart';
import 'reading_scale.dart';

extension ThemeContextExt on BuildContext {
  AppColors get colors =>
      Theme.of(this).extension<AppColors>() ?? AppColors.light;

  TextTheme get text => Theme.of(this).textTheme;

  ReadingScale get readingScale {
    final bloc = read<SettingBloc?>();
    if (bloc == null) return ReadingScale.md;
    final state = bloc.state;
    if (state is LoadedSettingState) {
      return state.setting.readingScale;
    }
    return ReadingScale.md;
  }
}
