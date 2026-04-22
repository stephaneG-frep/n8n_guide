import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/user_state.dart';
import '../storage/local_storage_service.dart';

final storageProvider = Provider<LocalStorageService>((_) {
  throw UnimplementedError('storageProvider must be overridden in main');
});

final userStateProvider = StateNotifierProvider<UserStateNotifier, UserState>((
  ref,
) {
  final storage = ref.watch(storageProvider);
  return UserStateNotifier(storage);
});

class UserStateNotifier extends StateNotifier<UserState> {
  UserStateNotifier(this._storage) : super(UserState.initial()) {
    _loadFromStorage();
  }

  final LocalStorageService _storage;

  void _loadFromStorage() {
    state = state.copyWith(
      favoriteLessonIds: _storage.loadFavorites(),
      historyLessonIds: _storage.loadHistory(),
      completedLessonIds: _storage.loadCompleted(),
      lessonNotes: _storage.loadNotes(),
      themeMode: _storage.loadThemeMode(),
      reduceMotion: _storage.loadReduceMotion(),
      onboardingSeen: _storage.loadOnboardingSeen(),
    );
  }

  Future<void> toggleFavorite(String lessonId) async {
    final Set<String> next = Set<String>.from(state.favoriteLessonIds);
    if (next.contains(lessonId)) {
      next.remove(lessonId);
    } else {
      next.add(lessonId);
    }
    state = state.copyWith(favoriteLessonIds: next);
    await _storage.saveFavorites(next);
  }

  Future<void> addToHistory(String lessonId) async {
    final List<String> next = List<String>.from(state.historyLessonIds)
      ..remove(lessonId)
      ..insert(0, lessonId);

    if (next.length > 25) {
      next.removeRange(25, next.length);
    }

    state = state.copyWith(historyLessonIds: next);
    await _storage.saveHistory(next);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    state = state.copyWith(themeMode: mode);
    await _storage.saveThemeMode(mode);
  }

  Future<void> toggleCompleted(String lessonId) async {
    final Set<String> next = Set<String>.from(state.completedLessonIds);
    if (next.contains(lessonId)) {
      next.remove(lessonId);
    } else {
      next.add(lessonId);
    }
    state = state.copyWith(completedLessonIds: next);
    await _storage.saveCompleted(next);
  }

  Future<void> upsertNote(String lessonId, String content) async {
    final Map<String, String> next = Map<String, String>.from(
      state.lessonNotes,
    );
    final trimmed = content.trim();
    if (trimmed.isEmpty) {
      next.remove(lessonId);
    } else {
      next[lessonId] = trimmed;
    }
    state = state.copyWith(lessonNotes: next);
    await _storage.saveNotes(next);
  }

  Future<void> setReduceMotion(bool enabled) async {
    state = state.copyWith(reduceMotion: enabled);
    await _storage.saveReduceMotion(enabled);
  }

  String exportStateAsJson() {
    final payload = <String, dynamic>{
      'version': 1,
      'favorites': state.favoriteLessonIds.toList(),
      'history': state.historyLessonIds,
      'completed': state.completedLessonIds.toList(),
      'notes': state.lessonNotes,
      'theme_mode': switch (state.themeMode) {
        ThemeMode.light => 'light',
        ThemeMode.dark => 'dark',
        ThemeMode.system => 'system',
      },
      'reduce_motion': state.reduceMotion,
      'onboarding_seen': state.onboardingSeen,
      'exported_at': DateTime.now().toIso8601String(),
    };
    return const JsonEncoder.withIndent('  ').convert(payload);
  }

  Future<void> importStateFromJson(String raw) async {
    final decoded = jsonDecode(raw);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Format JSON invalide.');
    }

    final favorites = (decoded['favorites'] as List<dynamic>? ?? <dynamic>[])
        .map((item) => item.toString())
        .toSet();
    final history = (decoded['history'] as List<dynamic>? ?? <dynamic>[])
        .map((item) => item.toString())
        .toList();
    final completed = (decoded['completed'] as List<dynamic>? ?? <dynamic>[])
        .map((item) => item.toString())
        .toSet();

    final notesRaw = decoded['notes'];
    final Map<String, String> notes = notesRaw is Map
        ? notesRaw.map(
            (key, value) => MapEntry(key.toString(), value.toString()),
          )
        : <String, String>{};

    final themeModeRaw = decoded['theme_mode']?.toString() ?? 'system';
    final themeMode = switch (themeModeRaw) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
    final reduceMotion = decoded['reduce_motion'] == true;
    final onboardingSeen = decoded['onboarding_seen'] == true;

    state = state.copyWith(
      favoriteLessonIds: favorites,
      historyLessonIds: history,
      completedLessonIds: completed,
      lessonNotes: notes,
      themeMode: themeMode,
      reduceMotion: reduceMotion,
      onboardingSeen: onboardingSeen,
    );

    await _storage.saveFavorites(favorites);
    await _storage.saveHistory(history);
    await _storage.saveCompleted(completed);
    await _storage.saveNotes(notes);
    await _storage.saveThemeMode(themeMode);
    await _storage.saveReduceMotion(reduceMotion);
    await _storage.saveOnboardingSeen(onboardingSeen);
  }

  Future<void> markOnboardingSeen() async {
    state = state.copyWith(onboardingSeen: true);
    await _storage.saveOnboardingSeen(true);
  }
}
