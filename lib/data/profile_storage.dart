import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../model/user_profile.dart';

//тонкая обёртка над shared_preferences, по сути localStorage
class ProfileStorage {
  static const _authKey = 'is_authorized';
  static const _profileKey = 'user_profile';

  //если есть ключ - авторизован
  Future<bool> loadAuthorized() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_authKey) ?? false;
  }

  //запись ключа после авторизации
  Future<void> saveAuthorized(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_authKey, value);
  }

  //подгрузка профиля по ключу
  Future<UserProfile> loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_profileKey);
    if (raw == null) return UserProfile.empty();

    final json = jsonDecode(raw) as JsonMap;
    return UserProfile.fromJson(json);
  }

  //храним профиль одной жсон-строкой
  Future<void> saveProfile(UserProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_profileKey, jsonEncode(profile.toJson()));
  }

  //сбросить всё при выходе
  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_authKey);
    await prefs.remove(_profileKey);
  }
}
