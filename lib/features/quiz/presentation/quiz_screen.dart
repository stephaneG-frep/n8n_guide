import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/content_provider.dart';
import '../../../core/widgets/empty_state.dart';

class QuizScreen extends ConsumerStatefulWidget {
  const QuizScreen({super.key});

  @override
  ConsumerState<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends ConsumerState<QuizScreen> {
  String _selectedTheme = 'Tous';
  int _questionIndex = 0;
  int _score = 0;
  bool _finished = false;
  int? _selectedAnswer;

  void _resetQuiz() {
    setState(() {
      _questionIndex = 0;
      _score = 0;
      _finished = false;
      _selectedAnswer = null;
    });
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

    return Scaffold(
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
                      setState(() {
                        _selectedTheme = theme;
                        _questionIndex = 0;
                        _score = 0;
                        _finished = false;
                        _selectedAnswer = null;
                      });
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 18),
            if (_finished)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Resultat',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      Text('Score: $_score / ${filtered.length}'),
                      const SizedBox(height: 16),
                      FilledButton(
                        onPressed: _resetQuiz,
                        child: const Text('Recommencer'),
                      ),
                    ],
                  ),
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
                    const SizedBox(height: 8),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text(
                          current.question,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    ...current.options.asMap().entries.map(
                      (entry) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            alignment: Alignment.centerLeft,
                            padding: const EdgeInsets.all(14),
                            side: BorderSide(
                              color: _selectedAnswer == entry.key
                                  ? Theme.of(context).colorScheme.primary
                                  : Theme.of(
                                      context,
                                    ).colorScheme.outlineVariant,
                            ),
                          ),
                          onPressed: _selectedAnswer == null
                              ? () {
                                  setState(() {
                                    _selectedAnswer = entry.key;
                                    if (entry.key == current.correctIndex) {
                                      _score++;
                                    }
                                  });
                                }
                              : null,
                          child: Text(entry.value),
                        ),
                      ),
                    ),
                    if (_selectedAnswer != null)
                      Card(
                        color: _selectedAnswer == current.correctIndex
                            ? Colors.green.withValues(alpha: 0.1)
                            : Colors.orange.withValues(alpha: 0.1),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Text(current.explanation),
                        ),
                      ),
                    const SizedBox(height: 10),
                    FilledButton(
                      onPressed: _selectedAnswer == null
                          ? null
                          : () {
                              setState(() {
                                if (_questionIndex == filtered.length - 1) {
                                  _finished = true;
                                } else {
                                  _questionIndex++;
                                  _selectedAnswer = null;
                                }
                              });
                            },
                      child: Text(
                        _questionIndex == filtered.length - 1
                            ? 'Voir le resultat'
                            : 'Question suivante',
                      ),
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
