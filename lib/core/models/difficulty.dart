enum DifficultyLevel { beginner, intermediate, advanced }

extension DifficultyLevelX on DifficultyLevel {
  String get label {
    switch (this) {
      case DifficultyLevel.beginner:
        return 'Debutant';
      case DifficultyLevel.intermediate:
        return 'Intermediaire';
      case DifficultyLevel.advanced:
        return 'Avance';
    }
  }
}
