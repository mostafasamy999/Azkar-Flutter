extension ArabicNumberReplacement on String {
  String replaceArabicNumbers() {
    return replaceAll('1', '١')
        .replaceAll('2', '٢')
        .replaceAll('3', '٣')
        .replaceAll('4', '٤')
        .replaceAll('5', '٥')
        .replaceAll('6', '٦')
        .replaceAll('7', '٧')
        .replaceAll('8', '٨')
        .replaceAll('9', '٩')
        .replaceAll('0', '٠')
        .replaceAll('AM', 'صباحاً')
        .replaceAll('PM', 'مساءً');
  }
}

extension ReplaceArabicString on int {
  String replaceArabicString() {
    return switch (this) {
      1 => 'مرة واحدة',
      2 => 'مرتان',
      3 => 'ثلاث مرات',
      7 => 'سبع مرات',
      10 => 'عشر مرات',
      33 => 'ثلاث وثلاثون مرة',
      34 => 'أربع وثلاثون مرة',
      100 => 'مئة مرة',
      _ => '${toString().replaceArabicNumbers()} مرة',
    };
  }
}

extension RemoveNumberInParentheses on String {
  String removeNumberInParentheses() {
    return replaceAll(RegExp(r'\(\d+\)'), '');
  }
}

String getTitle(int type) {
  return switch (type) {
    1 => 'الأذكار اليومية',
    2 => 'القراءة في الصلوات',
    3 => 'دليل الحج',
    _ => 'دليل العمرة',
  };
}
