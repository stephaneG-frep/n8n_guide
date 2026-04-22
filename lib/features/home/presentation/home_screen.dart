import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers/content_provider.dart';
import '../../../core/providers/user_state_provider.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/lesson_card.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final lessons = ref.watch(
      filteredLessonsProvider((query: _query, difficulty: null, theme: null)),
    );
    final themes = ref.watch(themesProvider);
    final userState = ref.watch(userStateProvider);
    final historyLessons = userState.historyLessonIds
        .map((id) => ref.read(lessonByIdProvider(id)))
        .whereType()
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('n8n Guide'),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.dark_mode_outlined),
            onPressed: () => context.go('/settings'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: <Widget>[
          TextField(
            onChanged: (value) => setState(() => _query = value),
            decoration: const InputDecoration(
              hintText: 'Rechercher une notion, un node, un theme...',
              prefixIcon: Icon(Icons.search),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Themes principaux',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 52,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: themes.length,
              separatorBuilder: (_, index) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final theme = themes[index];
                return ActionChip(
                  avatar: const Icon(Icons.label_outline, size: 18),
                  label: Text(theme),
                  onPressed: () => context.go('/explore?theme=$theme'),
                );
              },
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Fiches recommandees',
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
                .take(4)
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
                'Historique de lecture',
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
