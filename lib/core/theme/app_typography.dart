import 'package:flutter/material.dart';

import 'reading_scale.dart';

/// Typography definitions for Sahih Azkar.
/// UI uses Cairo; reading and Quran use Amiri with Scheherazade fallback for Islamic ligatures.
class AppTypography {
  const AppTypography._();

  static const String uiFont = 'Cairo';
  static const String readingFont = 'amiri';
  static const String quranFont = 'UthmanicHafs';
  static const List<String> readingFallback = ['scheherazade'];
  static const List<String> quranFallback = ['amiri', 'scheherazade'];

  static TextTheme buildUiTextTheme(Color textColor, Color mutedColor) {
    return TextTheme(
      headlineMedium: TextStyle(
        fontFamily: uiFont,
        fontSize: 22,
        fontWeight: FontWeight.w700,
        color: textColor,
        height: 1.35,
      ),
      titleLarge: TextStyle(
        fontFamily: uiFont,
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: textColor,
        height: 1.4,
      ),
      titleMedium: TextStyle(
        fontFamily: uiFont,
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: textColor,
        height: 1.4,
      ),
      titleSmall: TextStyle(
        fontFamily: uiFont,
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: mutedColor,
        height: 1.4,
      ),
      bodyLarge: TextStyle(
        fontFamily: uiFont,
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: textColor,
        height: 1.5,
      ),
      bodyMedium: TextStyle(
        fontFamily: uiFont,
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: textColor,
        height: 1.5,
      ),
      bodySmall: TextStyle(
        fontFamily: uiFont,
        fontSize: 13,
        fontWeight: FontWeight.w400,
        color: mutedColor,
        height: 1.45,
      ),
      labelLarge: TextStyle(
        fontFamily: uiFont,
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: textColor,
      ),
      labelSmall: TextStyle(
        fontFamily: uiFont,
        fontSize: 11,
        fontWeight: FontWeight.w600,
        color: mutedColor,
      ),
    );
  }

  static TextStyle reading(
    ReadingScale scale, {
    Color? color,
    FontWeight fontWeight = FontWeight.w400,
  }) {
    final size = switch (scale) {
      ReadingScale.sm => 16.0,
      ReadingScale.md => 19.0,
      ReadingScale.lg => 23.0,
    };
    return TextStyle(
      fontFamily: readingFont,
      fontFamilyFallback: readingFallback,
      fontSize: size,
      fontWeight: fontWeight,
      height: 2.15,
      color: color,
    );
  }

  static TextStyle quran(
    ReadingScale scale, {
    Color? color,
  }) {
    final size = switch (scale) {
      ReadingScale.sm => 18.0,
      ReadingScale.md => 22.0,
      ReadingScale.lg => 26.0,
    };
    return TextStyle(
      fontFamily: quranFont,
      fontFamilyFallback: quranFallback,
      fontSize: size,
      height: 2.35,
      color: color,
    );
  }
}
