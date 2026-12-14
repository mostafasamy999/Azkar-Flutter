import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sahih_azkar/core/theme/app_colors.dart';
import 'package:sahih_azkar/core/theme/app_typography.dart';
import 'package:sahih_azkar/core/theme/reading_scale.dart';
import 'package:sahih_azkar/features/ziker/data/models/SettingModel.dart';

void main() {
  test('Paradigm A light and dark color tokens match spec', () {
    expect(AppColors.light.bg, const Color(0xFFFAF6EE));
    expect(AppColors.light.accent, const Color(0xFF0F5132));
    expect(AppColors.dark.bg, const Color(0xFF0D1419));
    expect(AppColors.dark.accent, const Color(0xFF10B981));
  });

  test('Reading and Quran typography scales match spec', () {
    expect(AppTypography.reading(ReadingScale.sm).fontSize, 16);
    expect(AppTypography.reading(ReadingScale.md).fontSize, 19);
    expect(AppTypography.reading(ReadingScale.lg).fontSize, 23);
    expect(AppTypography.quran(ReadingScale.sm).fontSize, 18);
    expect(AppTypography.quran(ReadingScale.md).fontSize, 22);
    expect(AppTypography.quran(ReadingScale.lg).fontSize, 26);
  });

  test('Legacy FontSize int (1=Small, 2=Median, 3=Large) migrates to ReadingScale', () {
    final model = SettingResponse.fromJson(const {'fontSize': 2, 'noisy': true});
    expect(model.readingScale, ReadingScale.md);
    expect(model.themeMode, ThemeMode.system);
    expect(model.toJson()['fontSize'], 2);
  });
}
