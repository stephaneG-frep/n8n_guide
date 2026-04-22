import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';

import '../../../core/models/difficulty.dart';
import '../../../core/models/quiz_question.dart';
import '../../../core/providers/content_provider.dart';
import '../../../core/widgets/app_drawer.dart';
import '../../../core/widgets/empty_state.dart';

class QuizScreen extends ConsumerStatefulWidget {
  const QuizScreen({super.key});

  @override
  ConsumerState<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends ConsumerState<QuizScreen> {
  String _selectedTheme = 'Tous';
  int _questionIndex = 0;
  bool _finished = false;
  final Map<String, int> _answers = <String, int>{};

  void _resetQuiz() {
    setState(() {
      _questionIndex = 0;
      _finished = false;
      _answers.clear();
    });
  }

  int _scoreFor(List<QuizQuestion> questions) {
    var score = 0;
    for (final question in questions) {
      final answer = _answers[question.id];
      if (answer != null && answer == question.correctIndex) {
        score++;
      }
    }
    return score;
  }

  @override
  Widget build(BuildContext context) {
    final questions = ref.watch(quizQuestionsProvider);
    final themes = <String>{'Tous', ...questions.map((q) => q.theme)}.toList();

    final filtered = _selectedTheme == 'Tous'
        ? questions
        : questions.where((q) => q.theme == _selectedTheme).toList();

    if (filtered.isEmpty) {
      return const Scaffold(
        body: EmptyState(
          icon: Icons.quiz_outlined,
          title: 'Pas de quiz pour ce theme',
          subtitle: 'Choisis un autre theme pour t entrainer.',
        ),
      );
    }

    final current = filtered[_questionIndex.clamp(0, filtered.length - 1)];
    final selectedAnswer = _answers[current.id];
    final score = _scoreFor(filtered);

    return Scaffold(
      drawer: const AppDrawer(currentPath: '/quiz'),
      appBar: AppBar(title: const Text('Quiz libre par theme')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: themes.length,
                separatorBuilder: (_, index) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final theme = themes[index];
                  return ChoiceChip(
                    label: Text(theme),
                    selected: _selectedTheme == theme,
                    onSelected: (_) {
                      HapticFeedback.selectionClick();
                      setState(() {
                        _selectedTheme = theme;
                        _questionIndex = 0;
                        _finished = false;
                        _answers.clear();
                      });
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 14),
            if (_finished)
              Expanded(
                child: _QuizResultView(
                  questions: filtered,
                  answers: _answers,
                  score: score,
                  onRestart: _resetQuiz,
                  onReviewQuestion: (index) {
                    setState(() {
                      _finished = false;
                      _questionIndex = index;
                    });
                  },
                ),
              )
            else
              Expanded(
                child: ListView(
                  children: <Widget>[
                    Text(
                      'Question ${_questionIndex + 1} / ${filtered.length}',
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 36,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: filtered.length,
                        separatorBuilder: (_, index) =>
                            const SizedBox(width: 8),
                        itemBuilder: (context, index) {
                          final q = filtered[index];
                          final isCurrent = index == _questionIndex;
                          final answered = _answers.containsKey(q.id);
                          return OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                              ),
                              backgroundColor: isCurrent
                                  ? Theme.of(context).colorScheme.primary
                                        .withValues(alpha: 0.14)
                                  : answered
                                  ? Theme.of(context).colorScheme.secondary
                                        .withValues(alpha: 0.10)
                                  : null,
                            ),
                            onPressed: () {
                              HapticFeedback.selectionClick();
                              setState(() => _questionIndex = index);
                            },
                            child: Text('${index + 1}'),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 12),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 260),
                      switchInCurve: Curves.easeOutCubic,
                      switchOutCurve: Curves.easeInCubic,
                      transitionBuilder: (child, animation) {
                        return FadeTransition(
                          opacity: animation,
                          child: SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0.04, 0),
                              end: Offset.zero,
                            ).animate(animation),
                            child: child,
                          ),
                        );
                      },
                      child: Card(
                        key: ValueKey<String>(current.id),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Wrap(
                                spacing: 8,
                                children: <Widget>[
                                  Chip(label: Text(current.theme)),
                                  Chip(label: Text(current.difficulty.label)),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Text(
                                current.question,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    ...current.options.asMap().entries.map((entry) {
                      final optionIndex = entry.key;
                      final isChosen = selectedAnswer == optionIndex;
                      final isCorrect = optionIndex == current.correctIndex;

                      Color? borderColor;
                      if (selectedAnswer != null) {
                        if (isCorrect) {
                          borderColor = Colors.green;
                        } else if (isChosen && !isCorrect) {
                          borderColor = Colors.orange;
                        }
                      }

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            alignment: Alignment.centerLeft,
                            padding: const EdgeInsets.all(14),
                            side: BorderSide(
                              color:
                                  borderColor ??
                                  Theme.of(context).colorScheme.outlineVariant,
                            ),
                          ),
                          onPressed: () {
                            setState(() {
                              _answers[current.id] = optionIndex;
                            });
                            if (optionIndex == current.correctIndex) {
                              HapticFeedback.lightImpact();
                            } else {
                              HapticFeedback.mediumImpact();
                            }
                          },
                          child: Text(entry.value),
                        ),
                      );
                    }),
                    if (selectedAnswer != null)
                      Card(
                        color: selectedAnswer == current.correctIndex
                            ? Colors.green.withValues(alpha: 0.1)
                            : Colors.orange.withValues(alpha: 0.1),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                selectedAnswer == current.correctIndex
                                    ? 'Bonne reponse'
                                    : 'Reponse a corriger',
                                style: Theme.of(context).textTheme.titleSmall,
                              ),
                              const SizedBox(height: 6),
                              Text(current.explanation),
                            ],
                          ),
                        ),
                      ),
                    const SizedBox(height: 8),
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: OutlinedButton(
                            onPressed: _questionIndex == 0
                                ? null
                                : () => setState(
                                    () => _questionIndex = _questionIndex - 1,
                                  ),
                            child: const Text('Precedente'),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: FilledButton(
                            onPressed: selectedAnswer == null
                                ? null
                                : () {
                                    HapticFeedback.selectionClick();
                                    setState(() {
                                      if (_questionIndex ==
                                          filtered.length - 1) {
                                        HapticFeedback.heavyImpact();
                                        _finished = true;
                                      } else {
                                        _questionIndex++;
                                      }
                                    });
                                  },
                            child: Text(
                              _questionIndex == filtered.length - 1
                                  ? 'Voir les resultats'
                                  : 'Suivante',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _QuizResultView extends StatelessWidget {
  const _QuizResultView({
    required this.questions,
    required this.answers,
    required this.score,
    required this.onRestart,
    required this.onReviewQuestion,
  });

  final List<QuizQuestion> questions;
  final Map<String, int> answers;
  final int score;
  final VoidCallback onRestart;
  final ValueChanged<int> onReviewQuestion;

  @override
  Widget build(BuildContext context) {
    final percent = (score * 100 / questions.length).round();
    final stats = <DifficultyLevel, _DifficultyStat>{
      DifficultyLevel.beginner: _DifficultyStat(),
      DifficultyLevel.intermediate: _DifficultyStat(),
      DifficultyLevel.advanced: _DifficultyStat(),
    };

    for (final question in questions) {
      final stat = stats[question.difficulty]!;
      stat.total++;
      if (answers[question.id] == question.correctIndex) {
        stat.correct++;
      }
    }

    final incorrectIndexes = questions
        .asMap()
        .entries
        .where((entry) => answers[entry.value.id] != entry.value.correctIndex)
        .map((entry) => entry.key)
        .toList();

    return ListView(
      children: <Widget>[
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'Resultat final',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text('Score: $score / ${questions.length} ($percent%)'),
                const SizedBox(height: 12),
                ...DifficultyLevel.values.map((difficulty) {
                  final stat = stats[difficulty]!;
                  final ratio = stat.total == 0
                      ? 0.0
                      : stat.correct / stat.total;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          '${difficulty.label}: ${stat.correct}/${stat.total}',
                        ),
                        const SizedBox(height: 4),
                        LinearProgressIndicator(value: ratio),
                      ],
                    ),
                  );
                }),
                const SizedBox(height: 6),
                FilledButton.icon(
                  onPressed: onRestart,
                  icon: const Icon(Icons.replay),
                  label: const Text('Recommencer le quiz'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Correction complete',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 8),
        ...questions.asMap().entries.map((entry) {
          final index = entry.key;
          final question = entry.value;
          final selected = answers[question.id];
          final correct = selected == question.correctIndex;
          final selectedLabel = selected == null
              ? 'Aucune reponse'
              : question.options[selected];
          final correctLabel = question.options[question.correctIndex];

          return Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          'Q${index + 1}. ${question.question}',
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                      ),
                      Icon(
                        correct ? Icons.check_circle : Icons.error,
                        color: correct ? Colors.green : Colors.orange,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text('Ta reponse: $selectedLabel'),
                  Text('Bonne reponse: $correctLabel'),
                  const SizedBox(height: 6),
                  Text(question.explanation),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () => onReviewQuestion(index),
                    child: const Text('Revoir cette question'),
                  ),
                ],
              ),
            ),
          );
        }),
        if (incorrectIndexes.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              'Questions a retravailler: ${incorrectIndexes.map((i) => i + 1).join(', ')}',
              style: Theme.of(context).textTheme.labelLarge,
            ),
          ),
      ],
    );
  }
}

class _DifficultyStat {
  int total = 0;
  int correct = 0;
}
