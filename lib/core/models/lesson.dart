import 'difficulty.dart';

class Lesson {
  const Lesson({
    required this.id,
    required this.title,
    required this.theme,
    required this.difficulty,
    required this.simpleExplanation,
    required this.detailedExplanation,
    required this.concreteExample,
    required this.commonMistakes,
    required this.keyPoints,
    required this.relatedIds,
    required this.tags,
  });

  final String id;
  final String title;
  final String theme;
  final DifficultyLevel difficulty;
  final String simpleExplanation;
  final String detailedExplanation;
  final String concreteExample;
  final List<String> commonMistakes;
  final List<String> keyPoints;
  final List<String> relatedIds;
  final List<String> tags;
}
