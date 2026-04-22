import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class LocalStorageService {
  LocalStorageService(this._box);

  final Box<dynamic> _box;

  static const String _favoritesKey = 'favorites';
  static const String _historyKey = 'history';
  static const String _themeModeKey = 'theme_mode';
  static const String _onboardingSeenKey = 'onboarding_seen';

  Set<String> loadFavorites() {
    final List<dynamic>? raw = _box.get(_favoritesKey) as List<dynamic>?;
    return raw == null ? <String>{} : raw.cast<String>().toSet();
  }

  List<String> loadHistory() {
    final List<dynamic>? raw = _box.get(_historyKey) as List<dynamic>?;
    return raw == null ? <String>[] : raw.cast<String>();
  }

  ThemeMode loadThemeMode() {
    final String? raw = _box.get(_themeModeKey) as String?;
    switch (raw) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  bool loadOnboardingSeen() {
    return (_box.get(_onboardingSeenKey) as bool?) ?? false;
  }

  Future<void> saveFavorites(Set<String> ids) async {
    await _box.put(_favoritesKey, ids.toList());
  }

  Future<void> saveHistory(List<String> ids) async {
    await _box.put(_historyKey, ids);
  }

  Future<void> saveThemeMode(ThemeMode mode) async {
    final String value = switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
    await _box.put(_themeModeKey, value);
  }

  Future<void> saveOnboardingSeen(bool seen) async {
    await _box.put(_onboardingSeenKey, seen);
  }
}
