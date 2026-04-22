import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class LocalStorageService {
  LocalStorageService(this._box);

  final Box<dynamic> _box;

  static const String _favoritesKey = 'favorites';
  static const String _historyKey = 'history';
  static const String _completedKey = 'completed';
  static const String _notesKey = 'notes';
  static const String _themeModeKey = 'theme_mode';
  static const String _reduceMotionKey = 'reduce_motion';
  static const String _onboardingSeenKey = 'onboarding_seen';

  Set<String> loadFavorites() {
    final List<dynamic>? raw = _box.get(_favoritesKey) as List<dynamic>?;
    return raw == null ? <String>{} : raw.cast<String>().toSet();
  }

  List<String> loadHistory() {
    final List<dynamic>? raw = _box.get(_historyKey) as List<dynamic>?;
    return raw == null ? <String>[] : raw.cast<String>();
  }

  Set<String> loadCompleted() {
    final List<dynamic>? raw = _box.get(_completedKey) as List<dynamic>?;
    return raw == null ? <String>{} : raw.cast<String>().toSet();
  }

  Map<String, String> loadNotes() {
    final Map<dynamic, dynamic>? raw =
        _box.get(_notesKey) as Map<dynamic, dynamic>?;
    if (raw == null) {
      return <String, String>{};
    }
    return raw.map((key, value) => MapEntry(key.toString(), value.toString()));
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

  bool loadReduceMotion() {
    return (_box.get(_reduceMotionKey) as bool?) ?? false;
  }

  Future<void> saveFavorites(Set<String> ids) async {
    await _box.put(_favoritesKey, ids.toList());
  }

  Future<void> saveHistory(List<String> ids) async {
    await _box.put(_historyKey, ids);
  }

  Future<void> saveCompleted(Set<String> ids) async {
    await _box.put(_completedKey, ids.toList());
  }

  Future<void> saveNotes(Map<String, String> notes) async {
    await _box.put(_notesKey, notes);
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

  Future<void> saveReduceMotion(bool enabled) async {
    await _box.put(_reduceMotionKey, enabled);
  }
}
