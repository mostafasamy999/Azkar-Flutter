import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class TasbeehLocalDataSource {
  TasbeehLocalDataSource({required this.prefs});

  final SharedPreferences prefs;

  static const _key = 'tasbeeh_state_v1';

  Map<String, dynamic>? load() {
    final raw = prefs.getString(_key);
    if (raw == null || raw.isEmpty) return null;
    try {
      return jsonDecode(raw) as Map<String, dynamic>;
    } catch (_) {
      return null;
    }
  }

  Future<void> save(Map<String, dynamic> data) async {
    await prefs.setString(_key, jsonEncode(data));
  }
}
