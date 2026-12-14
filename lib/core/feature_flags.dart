class FeatureFlags {
  const FeatureFlags._();

  /// Owned by spec 005 (Hijri & Milady Calendar).
  static const bool calendarEnabled = false;

  /// Owned by spec 002 (Books Module) & 003 (Search Books).
  static const bool booksEnabled = false;

  /// Owned by spec 004 (Prayer Times Reliability).
  static const bool prayerReliabilityEnabled = false;
}
