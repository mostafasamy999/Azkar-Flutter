import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vibration/vibration.dart';

import 'package:sahih_azkar/features/tasbeeh/presentation/bloc/tasbeeh_cubit.dart';
import 'package:sahih_azkar/features/tasbeeh/presentation/bloc/tasbeeh_state.dart';
import 'mesbaha_content_widget.dart';

class MesbahaScreen extends StatelessWidget {
  const MesbahaScreen({super.key});

  Future<void> _handleTap(BuildContext context) async {
    final completedRound = await context.read<TasbeehCubit>().increment();
    try {
      if (completedRound) {
        final hasVibrator = await Vibration.hasVibrator();
        if (hasVibrator) {
          await Vibration.vibrate(pattern: [0, 80, 60, 120]);
        } else {
          await HapticFeedback.mediumImpact();
        }
      } else {
        await HapticFeedback.lightImpact();
      }
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TasbeehCubit, TasbeehState>(
      builder: (context, state) {
        final cubit = context.read<TasbeehCubit>();
        return MesbahaContentWidget(
          state: state,
          onTapCount: () => _handleTap(context),
          onSelectPhrase: cubit.selectPhrase,
          onSelectTarget: cubit.selectTarget,
          onReset: cubit.reset,
          onToggleBlindMode: cubit.toggleBlindMode,
        );
      },
    );
  }
}
