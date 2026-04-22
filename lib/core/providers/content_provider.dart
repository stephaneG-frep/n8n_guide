import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/mock_data.dart';
import '../models/difficulty.dart';
import '../models/glossary_term.dart';
import '../models/lesson.dart';
import '../models/quiz_question.dart';

final lessonsProvider = Provider<List<Lesson>>((_) => kLessons);

final themesProvider = Provider<List<String>>((_) => kThemes);

final glossaryProvider = Provider<List<GlossaryTerm>>((_) => kGlossaryTerms);

final quizQuestionsProvider = Provider<List<QuizQuestion>>(
  (_) => kQuizQuestions,
);

final lessonByIdProvider = Provider.family<Lesson?, String>((ref, id) {
  for (final lesson in ref.read(lessonsProvider)) {
    if (lesson.id == id) {
      return lesson;
    }
  }
  return null;
});

final relatedLessonsProvider = Provider.family<List<Lesson>, List<String>>((
  ref,
  ids,
) {
  final Set<String> idSet = ids.toSet();
  return ref
      .read(lessonsProvider)
      .where((lesson) => idSet.contains(lesson.id))
      .toList();
});

final filteredLessonsProvider =
    Provider.family<
      List<Lesson>,
      ({String query, DifficultyLevel? difficulty, String? theme})
    >((ref, filters) {
      return ref
          .read(lessonsProvider)
          .where(
            (lesson) =>
                (filters.query.isEmpty ||
                    lesson.title.toLowerCase().contains(
                      filters.query.toLowerCase(),
                    ) ||
                    lesson.tags.any(
                      (tag) => tag.toLowerCase().contains(
                        filters.query.toLowerCase(),
                      ),
                    )) &&
                (filters.difficulty == null ||
                    lesson.difficulty == filters.difficulty) &&
                (filters.theme == null || lesson.theme == filters.theme),
          )
          .toList();
    });
