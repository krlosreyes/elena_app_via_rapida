import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'fasting_session.dart';

class FastingStorage {
  static const _key = 'elena_fasting_sessions';

  static Future<List<FastingSession>> loadSessions() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null) return [];

    final List decoded = jsonDecode(raw);
    return decoded.map((e) {
      return FastingSession(
        startedAt: DateTime.parse(e['startedAt']),
        endedAt: DateTime.parse(e['endedAt']),
      );
    }).toList();
  }

  static Future<void> saveSession(FastingSession session) async {
    if (!session.isValid) return;

    final prefs = await SharedPreferences.getInstance();
    final sessions = await loadSessions();

    sessions.add(session);

    final encoded = sessions
        .map(
          (s) => {
            'startedAt': s.startedAt.toIso8601String(),
            'endedAt': s.endedAt.toIso8601String(),
          },
        )
        .toList();

    await prefs.setString(_key, jsonEncode(encoded));
  }

  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
