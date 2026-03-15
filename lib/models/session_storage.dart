import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'game_session.dart';

const _kSessionKey = 'active_session';

Future<void> saveSession(GameSession session) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString(_kSessionKey, jsonEncode(session.toJson()));
}

Future<GameSession?> loadSession() async {
  final prefs = await SharedPreferences.getInstance();
  final raw = prefs.getString(_kSessionKey);
  if (raw == null) return null;
  try {
    return GameSession.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  } catch (_) {
    await clearSession();
    return null;
  }
}

Future<void> clearSession() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.remove(_kSessionKey);
}
