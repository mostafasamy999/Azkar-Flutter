import 'package:flutter/material.dart';

import '../../../../core/theme/reading_scale.dart';
import '../../domain/entities/Setting.dart';

class SettingResponse extends Setting {
  const SettingResponse({
    required super.readingScale,
    required super.themeMode,
    required super.noisy,
    required super.vibrate,
    required super.transfer,
    required super.walkUp,
    required super.isWalkUp,
    required super.sleep,
    required super.isSleep,
    required super.morning,
    required super.isMorning,
    required super.evening,
    required super.isEvening,
    required super.fager,
    required super.isFager,
    required super.duher,
    required super.isDuher,
    required super.aser,
    required super.isAser,
    required super.magrep,
    required super.isMagrep,
    required super.isha,
    required super.isIsha,
  });

  factory SettingResponse.fromEntity(Setting s) {
    return SettingResponse(
      readingScale: s.readingScale,
      themeMode: s.themeMode,
      noisy: s.noisy,
      vibrate: s.vibrate,
      transfer: s.transfer,
      walkUp: s.walkUp,
      isWalkUp: s.isWalkUp,
      sleep: s.sleep,
      isSleep: s.isSleep,
      morning: s.morning,
      isMorning: s.isMorning,
      evening: s.evening,
      isEvening: s.isEvening,
      fager: s.fager,
      isFager: s.isFager,
      duher: s.duher,
      isDuher: s.isDuher,
      aser: s.aser,
      isAser: s.isAser,
      magrep: s.magrep,
      isMagrep: s.isMagrep,
      isha: s.isha,
      isIsha: s.isIsha,
    );
  }

  factory SettingResponse.fromJson(Map<String, dynamic> json) {
    final defaults = Setting.defaults();
    return SettingResponse(
      readingScale: ReadingScale.fromLegacyInt(json['fontSize'] as int?),
      themeMode: _retrieveThemeMode(json['themeMode'] as String?),
      noisy: (json['noisy'] as bool?) ?? defaults.noisy,
      vibrate: (json['vibrate'] as bool?) ?? defaults.vibrate,
      transfer: (json['transfer'] as bool?) ?? defaults.transfer,
      walkUp: _retrieveTimeOfDay(json['walkUp'], defaults.walkUp),
      isWalkUp: (json['isWalkUp'] as bool?) ?? defaults.isWalkUp,
      sleep: _retrieveTimeOfDay(json['sleep'], defaults.sleep),
      isSleep: (json['isSleep'] as bool?) ?? defaults.isSleep,
      morning: _retrieveTimeOfDay(json['morning'], defaults.morning),
      isMorning: (json['isMorning'] as bool?) ?? defaults.isMorning,
      evening: _retrieveTimeOfDay(json['evening'], defaults.evening),
      isEvening: (json['isEvening'] as bool?) ?? defaults.isEvening,
      fager: _retrieveTimeOfDay(json['fager'], defaults.fager),
      isFager: (json['isFager'] as bool?) ?? defaults.isFager,
      duher: _retrieveTimeOfDay(json['duher'], defaults.duher),
      isDuher: (json['isDuher'] as bool?) ?? defaults.isDuher,
      aser: _retrieveTimeOfDay(json['aser'], defaults.aser),
      isAser: (json['isAser'] as bool?) ?? defaults.isAser,
      magrep: _retrieveTimeOfDay(json['magrep'], defaults.magrep),
      isMagrep: (json['isMagrep'] as bool?) ?? defaults.isMagrep,
      isha: _retrieveTimeOfDay(json['isha'], defaults.isha),
      isIsha: (json['isIsha'] as bool?) ?? defaults.isIsha,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fontSize': readingScale.toLegacyInt(),
      'themeMode': themeMode.name,
      'noisy': noisy,
      'vibrate': vibrate,
      'transfer': transfer,
      'walkUp': _storeTimeOfDay(walkUp),
      'isWalkUp': isWalkUp,
      'sleep': _storeTimeOfDay(sleep),
      'isSleep': isSleep,
      'morning': _storeTimeOfDay(morning),
      'isMorning': isMorning,
      'evening': _storeTimeOfDay(evening),
      'isEvening': isEvening,
      'fager': _storeTimeOfDay(fager),
      'isFager': isFager,
      'duher': _storeTimeOfDay(duher),
      'isDuher': isDuher,
      'aser': _storeTimeOfDay(aser),
      'isAser': isAser,
      'magrep': _storeTimeOfDay(magrep),
      'isMagrep': isMagrep,
      'isha': _storeTimeOfDay(isha),
      'isIsha': isIsha,
    };
  }

  static ThemeMode _retrieveThemeMode(String? name) {
    return switch (name) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  Map<String, int> _storeTimeOfDay(TimeOfDay time) {
    return {'hour': time.hour, 'minute': time.minute};
  }

  static TimeOfDay _retrieveTimeOfDay(dynamic raw, TimeOfDay fallback) {
    if (raw is Map<String, dynamic>) {
      final hour = raw['hour'];
      final minute = raw['minute'];
      if (hour is int && minute is int) {
        return TimeOfDay(hour: hour, minute: minute);
      }
    }
    return fallback;
  }
}
