import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/reading_scale.dart';

class Setting extends Equatable {
  const Setting({
    required this.readingScale,
    required this.themeMode,
    required this.noisy,
    required this.vibrate,
    required this.transfer,
    required this.walkUp,
    required this.isWalkUp,
    required this.sleep,
    required this.isSleep,
    required this.morning,
    required this.isMorning,
    required this.evening,
    required this.isEvening,
    required this.fager,
    required this.isFager,
    required this.duher,
    required this.isDuher,
    required this.aser,
    required this.isAser,
    required this.magrep,
    required this.isMagrep,
    required this.isha,
    required this.isIsha,
  });

  factory Setting.defaults() {
    return const Setting(
      readingScale: ReadingScale.md,
      themeMode: ThemeMode.system,
      noisy: true,
      vibrate: true,
      transfer: true,
      walkUp: TimeOfDay(hour: 6, minute: 0),
      isWalkUp: false,
      sleep: TimeOfDay(hour: 22, minute: 0),
      isSleep: false,
      morning: TimeOfDay(hour: 6, minute: 30),
      isMorning: false,
      evening: TimeOfDay(hour: 17, minute: 0),
      isEvening: false,
      fager: TimeOfDay(hour: 5, minute: 0),
      isFager: false,
      duher: TimeOfDay(hour: 12, minute: 0),
      isDuher: false,
      aser: TimeOfDay(hour: 15, minute: 30),
      isAser: false,
      magrep: TimeOfDay(hour: 18, minute: 0),
      isMagrep: false,
      isha: TimeOfDay(hour: 19, minute: 30),
      isIsha: false,
    );
  }

  final ReadingScale readingScale;
  final ThemeMode themeMode;
  final bool noisy;
  final bool vibrate;
  final bool transfer;
  final TimeOfDay walkUp;
  final bool isWalkUp;
  final TimeOfDay sleep;
  final bool isSleep;
  final TimeOfDay morning;
  final bool isMorning;
  final TimeOfDay evening;
  final bool isEvening;
  final TimeOfDay fager;
  final bool isFager;
  final TimeOfDay duher;
  final bool isDuher;
  final TimeOfDay aser;
  final bool isAser;
  final TimeOfDay magrep;
  final bool isMagrep;
  final TimeOfDay isha;
  final bool isIsha;

  Setting copyWith({
    ReadingScale? readingScale,
    ThemeMode? themeMode,
    bool? noisy,
    bool? vibrate,
    bool? transfer,
    TimeOfDay? walkUp,
    bool? isWalkUp,
    TimeOfDay? sleep,
    bool? isSleep,
    TimeOfDay? morning,
    bool? isMorning,
    TimeOfDay? evening,
    bool? isEvening,
    TimeOfDay? fager,
    bool? isFager,
    TimeOfDay? duher,
    bool? isDuher,
    TimeOfDay? aser,
    bool? isAser,
    TimeOfDay? magrep,
    bool? isMagrep,
    TimeOfDay? isha,
    bool? isIsha,
  }) {
    return Setting(
      readingScale: readingScale ?? this.readingScale,
      themeMode: themeMode ?? this.themeMode,
      noisy: noisy ?? this.noisy,
      vibrate: vibrate ?? this.vibrate,
      transfer: transfer ?? this.transfer,
      walkUp: walkUp ?? this.walkUp,
      isWalkUp: isWalkUp ?? this.isWalkUp,
      sleep: sleep ?? this.sleep,
      isSleep: isSleep ?? this.isSleep,
      morning: morning ?? this.morning,
      isMorning: isMorning ?? this.isMorning,
      evening: evening ?? this.evening,
      isEvening: isEvening ?? this.isEvening,
      fager: fager ?? this.fager,
      isFager: isFager ?? this.isFager,
      duher: duher ?? this.duher,
      isDuher: isDuher ?? this.isDuher,
      aser: aser ?? this.aser,
      isAser: isAser ?? this.isAser,
      magrep: magrep ?? this.magrep,
      isMagrep: isMagrep ?? this.isMagrep,
      isha: isha ?? this.isha,
      isIsha: isIsha ?? this.isIsha,
    );
  }

  @override
  List<Object?> get props => [
        readingScale,
        themeMode,
        noisy,
        vibrate,
        transfer,
        walkUp,
        isWalkUp,
        sleep,
        isSleep,
        morning,
        isMorning,
        evening,
        isEvening,
        fager,
        isFager,
        duher,
        isDuher,
        aser,
        isAser,
        magrep,
        isMagrep,
        isha,
        isIsha,
      ];
}
