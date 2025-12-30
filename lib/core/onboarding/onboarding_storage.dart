import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'onboarding_profile.dart';

/// Persistencia mínima.
/// Único responsable de leer/escribir onboarding.
class OnboardingStorage {
  static const _key = 'elena_onboarding_profile';

  static Future<void> save(OnboardingProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = jsonEncode(profile.toJson());
    await prefs.setString(_key, jsonString);
  }

  static Future<OnboardingProfile?> load() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_key);

    if (jsonString == null) return null;

    final Map<String, dynamic> json = jsonDecode(jsonString);
    return OnboardingProfileMapper.fromJson(json);
  }

  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
