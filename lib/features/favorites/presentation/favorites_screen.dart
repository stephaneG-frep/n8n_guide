import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers/content_provider.dart';
import '../../../core/providers/user_state_provider.dart';
import '../../../core/widgets/app_drawer.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/lesson_card.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(userStateProvider).favoriteLessonIds;
    final lessons = ref
        .watch(lessonsProvider)
        .where((lesson) => favorites.contains(lesson.id))
        .toList();

    return Scaffold(
      drawer: const AppDrawer(currentPath: '/favorites'),
      appBar: AppBar(title: const Text('Favoris')),
      body: lessons.isEmpty
          ? const EmptyState(
              icon: Icons.bookmark_border,
              title: 'Aucun favori',
              subtitle: 'Ajoute des fiches pour les retrouver rapidement ici.',
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: lessons.length,
              itemBuilder: (context, index) {
                final lesson = lessons[index];
                return LessonCard(
                  lesson: lesson,
                  onTap: () => context.go('/lesson/${lesson.id}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.bookmark),
                    onPressed: () => ref
                        .read(userStateProvider.notifier)
                        .toggleFavorite(lesson.id),
                  ),
                );
              },
            ),
    );
  }
}
