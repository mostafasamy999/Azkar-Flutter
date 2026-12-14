import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class ZikerProgressLocalDataSource {
  ZikerProgressLocalDataSource({required this.prefs});

  final SharedPreferences prefs;

  static const _dayKey = 'ziker_progress_day_v1';
  static const _countsKey = 'ziker_progress_counts_v1';

  String? loadDayKey() => prefs.getString(_dayKey);

  Map<String, int> loadCounts() {
    final raw = prefs.getString(_countsKey);
    if (raw == null || raw.isEmpty) return const {};
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return decoded.map((k, v) => MapEntry(k, (v as num).toInt()));
    } catch (_) {
      return const {};
    }
  }

  Future<void> save(String dayKey, Map<String, int> counts) async {
    await prefs.setString(_dayKey, dayKey);
    await prefs.setString(_countsKey, jsonEncode(counts));
  }
}
