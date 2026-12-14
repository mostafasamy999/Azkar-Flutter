import 'package:flutter/material.dart';

/// Semantic color tokens for Sahih Azkar (Paradigm A: Living Timeline).
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.bg,
    required this.surface,
    required this.surface2,
    required this.border,
    required this.text,
    required this.muted,
    required this.accent,
    required this.accentSoft,
    required this.accentFg,
    required this.gold,
    required this.goldSoft,
    required this.danger,
    required this.dangerSoft,
    required this.navBg,
    required this.highlight,
  });

  final Color bg;
  final Color surface;
  final Color surface2;
  final Color border;
  final Color text;
  final Color muted;
  final Color accent;
  final Color accentSoft;
  final Color accentFg;
  final Color gold;
  final Color goldSoft;
  final Color danger;
  final Color dangerSoft;
  final Color navBg;
  final Color highlight;

  static const AppColors light = AppColors(
    bg: Color(0xFFFAF6EE),
    surface: Color(0xFFFFFFFF),
    surface2: Color(0xFFF2EBDC),
    border: Color(0xFFE5DAC4),
    text: Color(0xFF1B2A22),
    muted: Color(0xFF5C6B62),
    accent: Color(0xFF0F5132),
    accentSoft: Color(0xFFE3F1E9),
    accentFg: Color(0xFFFFFFFF),
    gold: Color(0xFFB07D22),
    goldSoft: Color(0xFFFBF1DB),
    danger: Color(0xFFB42318),
    dangerSoft: Color(0xFFFEE4E2),
    navBg: Color(0xF0FFFCF5),
    highlight: Color(0x5CEAB308),
  );

  static const AppColors dark = AppColors(
    bg: Color(0xFF0D1419),
    surface: Color(0xFF152028),
    surface2: Color(0xFF1C2B36),
    border: Color(0xFF273A48),
    text: Color(0xFFF2EFE9),
    muted: Color(0xFF9DB0BD),
    accent: Color(0xFF10B981),
    accentSoft: Color(0x2910B981),
    accentFg: Color(0xFF052E16),
    gold: Color(0xFFD4A147),
    goldSoft: Color(0x29D4A147),
    danger: Color(0xFFFB7185),
    dangerSoft: Color(0x29FB7185),
    navBg: Color(0xF2111A21),
    highlight: Color(0x5CEAB308),
  );

  @override
  AppColors copyWith({
    Color? bg,
    Color? surface,
    Color? surface2,
    Color? border,
    Color? text,
    Color? muted,
    Color? accent,
    Color? accentSoft,
    Color? accentFg,
    Color? gold,
    Color? goldSoft,
    Color? danger,
    Color? dangerSoft,
    Color? navBg,
    Color? highlight,
  }) {
    return AppColors(
      bg: bg ?? this.bg,
      surface: surface ?? this.surface,
      surface2: surface2 ?? this.surface2,
      border: border ?? this.border,
      text: text ?? this.text,
      muted: muted ?? this.muted,
      accent: accent ?? this.accent,
      accentSoft: accentSoft ?? this.accentSoft,
      accentFg: accentFg ?? this.accentFg,
      gold: gold ?? this.gold,
      goldSoft: goldSoft ?? this.goldSoft,
      danger: danger ?? this.danger,
      dangerSoft: dangerSoft ?? this.dangerSoft,
      navBg: navBg ?? this.navBg,
      highlight: highlight ?? this.highlight,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      bg: Color.lerp(bg, other.bg, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surface2: Color.lerp(surface2, other.surface2, t)!,
      border: Color.lerp(border, other.border, t)!,
      text: Color.lerp(text, other.text, t)!,
      muted: Color.lerp(muted, other.muted, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      accentSoft: Color.lerp(accentSoft, other.accentSoft, t)!,
      accentFg: Color.lerp(accentFg, other.accentFg, t)!,
      gold: Color.lerp(gold, other.gold, t)!,
      goldSoft: Color.lerp(goldSoft, other.goldSoft, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      dangerSoft: Color.lerp(dangerSoft, other.dangerSoft, t)!,
      navBg: Color.lerp(navBg, other.navBg, t)!,
      highlight: Color.lerp(highlight, other.highlight, t)!,
    );
  }
}
