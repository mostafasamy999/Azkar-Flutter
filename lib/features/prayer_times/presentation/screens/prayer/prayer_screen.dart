import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:sahih_azkar/features/prayer_times/presentation/bloc/PrayerTimesScreenCubit.dart';
import 'prayer_content_widget.dart';

class PrayerScreen extends StatefulWidget {
  const PrayerScreen({super.key});

  @override
  State<PrayerScreen> createState() => _PrayerScreenState();
}

class _PrayerScreenState extends State<PrayerScreen> {
  Timer? _minuteTimer;
  DateTime _now = DateTime.now();

  @override
  void initState() {
    super.initState();
    _minuteTimer = Timer.periodic(const Duration(minutes: 1), (_) {
      if (mounted) setState(() => _now = DateTime.now());
    });
  }

  @override
  void dispose() {
    _minuteTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PrayerTimesScreenCubit, PrayerTimesScreenState>(
      builder: (context, state) {
        return PrayerContentWidget(
          state: state,
          now: _now,
          onRefresh: () => context.read<PrayerTimesScreenCubit>().load(),
        );
      },
    );
  }
}
