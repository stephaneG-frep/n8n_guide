import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers/content_provider.dart';
import '../../../core/providers/user_state_provider.dart';
import '../../../core/widgets/app_drawer.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/lesson_card.dart';
import '../../../core/widgets/reveal.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  String _queryInput = '';
  String _query = '';
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    _queryInput = value;
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 220), () {
      if (mounted) {
        setState(() => _query = _queryInput);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final lessons = ref.watch(
      filteredLessonsProvider((query: _query, difficulty: null, theme: null)),
    );
    final allLessons = ref.watch(lessonsProvider);
    final themes = ref.watch(themesProvider);
    final questions = ref.watch(quizQuestionsProvider);
    final userState = ref.watch(userStateProvider);
    final completedCount = userState.completedLessonIds.length;

    final historyLessons = userState.historyLessonIds
        .map((id) => ref.read(lessonByIdProvider(id)))
        .whereType()
        .toList();

    return Scaffold(
      drawer: const AppDrawer(currentPath: '/home'),
      appBar: AppBar(
        title: const Text('n8n Guide'),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.palette_outlined),
            onPressed: () => context.go('/settings'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        children: <Widget>[
          Reveal(
            child: _HeroBanner(
              lessonCount: allLessons.length,
              questionCount: questions.length,
              themeCount: themes.length,
              completedCount: completedCount,
            ),
          ),
          const SizedBox(height: 14),
          Reveal(
            delay: const Duration(milliseconds: 80),
            child: TextField(
              onChanged: _onSearchChanged,
              decoration: const InputDecoration(
                hintText: 'Rechercher une notion, un node, un theme...',
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Acces rapide aux themes',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          Reveal(
            delay: const Duration(milliseconds: 120),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: themes
                  .map(
                    (theme) => ActionChip(
                      avatar: const Icon(Icons.label_outline, size: 18),
                      label: Text(theme),
                      onPressed: () => context.go('/explore?theme=$theme'),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Fiches pedagogiques recommandees',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          if (lessons.isEmpty)
            const EmptyState(
              icon: Icons.search_off,
              title: 'Aucun resultat',
              subtitle: 'Essaie avec un autre mot-cle.',
            )
          else
            ...lessons
                .take(6)
                .map(
                  (lesson) => LessonCard(
                    lesson: lesson,
                    onTap: () => context.go('/lesson/${lesson.id}'),
                    trailing: IconButton(
                      onPressed: () => ref
                          .read(userStateProvider.notifier)
                          .toggleFavorite(lesson.id),
                      icon: Icon(
                        userState.favoriteLessonIds.contains(lesson.id)
                            ? Icons.bookmark
                            : Icons.bookmark_border,
                      ),
                    ),
                  ),
                ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                'Historique recent',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              TextButton(
                onPressed: () => context.go('/favorites'),
                child: const Text('Voir favoris'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (historyLessons.isEmpty)
            const EmptyState(
              icon: Icons.history,
              title: 'Pas encore de lecture',
              subtitle: 'Ouvre une fiche pour la retrouver ici.',
            )
          else
            ...historyLessons
                .take(5)
                .map(
                  (lesson) => Card(
                    child: ListTile(
                      title: Text(lesson.title),
                      subtitle: Text(lesson.theme),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => context.go('/lesson/${lesson.id}'),
                    ),
                  ),
                ),
        ],
      ),
    );
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner({
    required this.lessonCount,
    required this.questionCount,
    required this.themeCount,
    required this.completedCount,
  });

  final int lessonCount;
  final int questionCount;
  final int themeCount;
  final int completedCount;

  @override
  Widget build(BuildContext context) {
    final gradient = LinearGradient(
      colors: <Color>[
        Theme.of(context).colorScheme.primary,
        Theme.of(context).colorScheme.tertiary,
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            'Apprendre n8n librement',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Toutes les notions sont accessibles immediatement: fiches, quiz et glossaire.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.white.withValues(alpha: 0.95),
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: <Widget>[
              _MetricPill(label: '$lessonCount fiches'),
              _MetricPill(label: '$questionCount questions'),
              _MetricPill(label: '$themeCount themes'),
              _MetricPill(label: '$completedCount maitrisees'),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetricPill extends StatelessWidget {
  const _MetricPill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
