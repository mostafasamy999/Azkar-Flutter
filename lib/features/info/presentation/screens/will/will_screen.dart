import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:sahih_azkar/core/theme/context_ext.dart';
import 'package:sahih_azkar/features/ziker/presentation/bloc/azkar/setting/SettingBloc.dart';
import 'will_content_widget.dart';

class WillScreen extends StatelessWidget {
  const WillScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.bg,
      body: SafeArea(
        child: BlocBuilder<SettingBloc, SettingState>(
          builder: (_, _) => const WillContentWidget(),
        ),
      ),
    );
  }
}
