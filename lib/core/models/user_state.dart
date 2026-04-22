import 'package:flutter/material.dart';

class UserState {
  const UserState({
    required this.favoriteLessonIds,
    required this.historyLessonIds,
    required this.completedLessonIds,
    required this.lessonNotes,
    required this.themeMode,
    required this.reduceMotion,
    required this.onboardingSeen,
  });

  factory UserState.initial() {
    return const UserState(
      favoriteLessonIds: <String>{},
      historyLessonIds: <String>[],
      completedLessonIds: <String>{},
      lessonNotes: <String, String>{},
      themeMode: ThemeMode.system,
      reduceMotion: false,
      onboardingSeen: false,
    );
  }

  final Set<String> favoriteLessonIds;
  final List<String> historyLessonIds;
  final Set<String> completedLessonIds;
  final Map<String, String> lessonNotes;
  final ThemeMode themeMode;
  final bool reduceMotion;
  final bool onboardingSeen;

  UserState copyWith({
    Set<String>? favoriteLessonIds,
    List<String>? historyLessonIds,
    Set<String>? completedLessonIds,
    Map<String, String>? lessonNotes,
    ThemeMode? themeMode,
    bool? reduceMotion,
    bool? onboardingSeen,
  }) {
    return UserState(
      favoriteLessonIds: favoriteLessonIds ?? this.favoriteLessonIds,
      historyLessonIds: historyLessonIds ?? this.historyLessonIds,
      completedLessonIds: completedLessonIds ?? this.completedLessonIds,
      lessonNotes: lessonNotes ?? this.lessonNotes,
      themeMode: themeMode ?? this.themeMode,
      reduceMotion: reduceMotion ?? this.reduceMotion,
      onboardingSeen: onboardingSeen ?? this.onboardingSeen,
    );
  }
}
