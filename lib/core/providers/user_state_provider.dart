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
      themeMode: _storage.loadThemeMode(),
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

  Future<void> markOnboardingSeen() async {
    state = state.copyWith(onboardingSeen: true);
    await _storage.saveOnboardingSeen(true);
  }
}
