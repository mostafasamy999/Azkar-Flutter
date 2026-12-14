import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class QuranProgressLocalDataSource {
  QuranProgressLocalDataSource({required this.prefs});

  final SharedPreferences prefs;

  static const _lastReadKey = 'quran_last_read_v1';
  static const _bookmarkPageKey = 'quran_bookmarked_page_v1';

  Map<String, dynamic>? loadLastRead() {
    final raw = prefs.getString(_lastReadKey);
    if (raw == null || raw.isEmpty) return null;
    try {
      return jsonDecode(raw) as Map<String, dynamic>;
    } catch (_) {
      return null;
    }
  }

  Future<void> saveLastRead(Map<String, dynamic> data) async {
    await prefs.setString(_lastReadKey, jsonEncode(data));
  }

  int? loadBookmarkedPage() => prefs.getInt(_bookmarkPageKey);

  Future<void> saveBookmarkedPage(int? pageNumber) async {
    if (pageNumber == null) {
      await prefs.remove(_bookmarkPageKey);
    } else {
      await prefs.setInt(_bookmarkPageKey, pageNumber);
    }
  }
}
