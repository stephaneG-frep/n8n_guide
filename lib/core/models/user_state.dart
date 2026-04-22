import 'package:flutter/material.dart';

class UserState {
  const UserState({
    required this.favoriteLessonIds,
    required this.historyLessonIds,
    required this.themeMode,
    required this.onboardingSeen,
  });

  factory UserState.initial() {
    return const UserState(
      favoriteLessonIds: <String>{},
      historyLessonIds: <String>[],
      themeMode: ThemeMode.system,
      onboardingSeen: false,
    );
  }

  final Set<String> favoriteLessonIds;
  final List<String> historyLessonIds;
  final ThemeMode themeMode;
  final bool onboardingSeen;

  UserState copyWith({
    Set<String>? favoriteLessonIds,
    List<String>? historyLessonIds,
    ThemeMode? themeMode,
    bool? onboardingSeen,
  }) {
    return UserState(
      favoriteLessonIds: favoriteLessonIds ?? this.favoriteLessonIds,
      historyLessonIds: historyLessonIds ?? this.historyLessonIds,
      themeMode: themeMode ?? this.themeMode,
      onboardingSeen: onboardingSeen ?? this.onboardingSeen,
    );
  }
}
