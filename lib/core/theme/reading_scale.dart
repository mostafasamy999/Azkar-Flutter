enum ReadingScale {
  sm,
  md,
  lg;

  /// Maps legacy stored integer (1=Small, 2=Median, 3=Large) to [ReadingScale].
  static ReadingScale fromLegacyInt(int? value) {
    return switch (value) {
      1 => ReadingScale.sm,
      2 => ReadingScale.md,
      3 => ReadingScale.lg,
      _ => ReadingScale.md,
    };
  }

  /// Stores using the same integer encoding as legacy FontSize for backward compatibility.
  int toLegacyInt() {
    return switch (this) {
      ReadingScale.sm => 1,
      ReadingScale.md => 2,
      ReadingScale.lg => 3,
    };
  }
}
