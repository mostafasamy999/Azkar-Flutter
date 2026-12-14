import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:sahih_azkar/core/routes/app_routes.dart';
import 'package:sahih_azkar/core/routes/route_args.dart';
import 'package:sahih_azkar/core/theme/context_ext.dart';
import 'package:sahih_azkar/features/ziker/presentation/bloc/azkar/azkar/AzkarBloc.dart';
import 'journey_content_widget.dart';

class JourneyScreen extends StatefulWidget {
  const JourneyScreen({super.key});

  @override
  State<JourneyScreen> createState() => _JourneyScreenState();
}

class _JourneyScreenState extends State<JourneyScreen> {
  int _selectedType = 3;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.bg,
      body: SafeArea(
        child: BlocBuilder<AzkarBloc, AzkarState>(
          builder: (context, azkarState) {
            return JourneyContentWidget(
              azkarState: azkarState,
              selectedType: _selectedType,
              onTypeChanged: (t) => setState(() => _selectedType = t),
              onStepTap: (ziker) {
                Navigator.pushNamed(
                  context,
                  AppRoutes.zikerDetail,
                  arguments: ZikerDetailArgs(
                    ziker: ziker,
                    categoryType: _selectedType,
                  ),
                );
              },
              onRetry: () =>
                  context.read<AzkarBloc>().add(GetAllAzkarTitlesEvent()),
            );
          },
        ),
      ),
    );
  }
}
