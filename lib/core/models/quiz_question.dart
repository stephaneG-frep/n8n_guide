import 'difficulty.dart';

class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.theme,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    required this.difficulty,
  });

  final String id;
  final String theme;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final DifficultyLevel difficulty;
}
