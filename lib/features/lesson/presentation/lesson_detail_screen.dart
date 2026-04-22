import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/models/difficulty.dart';
import '../../../core/providers/content_provider.dart';
import '../../../core/providers/user_state_provider.dart';
import '../../../core/widgets/app_drawer.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/reveal.dart';

class LessonDetailScreen extends ConsumerWidget {
  const LessonDetailScreen({required this.lessonId, super.key});

  final String lessonId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lesson = ref.watch(lessonByIdProvider(lessonId));

    if (lesson == null) {
      return const Scaffold(
        body: EmptyState(
          icon: Icons.menu_book_outlined,
          title: 'Fiche introuvable',
          subtitle: 'Cette notion est peut-etre indisponible.',
        ),
      );
    }

    ref.read(userStateProvider.notifier).addToHistory(lesson.id);

    final userState = ref.watch(userStateProvider);
    final related = ref.watch(relatedLessonsProvider(lesson.relatedIds));

    return Scaffold(
      drawer: const AppDrawer(currentPath: '/lesson'),
      appBar: AppBar(
        title: const Text('Fiche pedagogique'),
        actions: <Widget>[
          IconButton(
            onPressed: () =>
                ref.read(userStateProvider.notifier).toggleFavorite(lesson.id),
            icon: Icon(
              userState.favoriteLessonIds.contains(lesson.id)
                  ? Icons.bookmark
                  : Icons.bookmark_border,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        children: <Widget>[
          Reveal(
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: <Color>[
                    Theme.of(context).colorScheme.primary,
                    Theme.of(context).colorScheme.secondary,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    lesson.title,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    lesson.simpleExplanation,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Colors.white.withValues(alpha: 0.95),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: <Widget>[
                      Chip(
                        avatar: const Icon(
                          Icons.folder_open_outlined,
                          size: 16,
                        ),
                        label: Text(lesson.theme),
                      ),
                      Chip(
                        avatar: const Icon(Icons.bar_chart_outlined, size: 16),
                        label: Text(lesson.difficulty.label),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Reveal(
            delay: const Duration(milliseconds: 80),
            child: _SectionCard(
              title: 'Explication detaillee',
              content: lesson.detailedExplanation,
            ),
          ),
          Reveal(
            delay: const Duration(milliseconds: 120),
            child: _SectionCard(
              title: 'Exemple concret',
              content: lesson.concreteExample,
            ),
          ),
          Reveal(
            delay: const Duration(milliseconds: 160),
            child: _SectionCard(
              title: 'Erreurs frequentes',
              bulletItems: lesson.commonMistakes,
            ),
          ),
          Reveal(
            delay: const Duration(milliseconds: 200),
            child: _SectionCard(
              title: 'Points a retenir',
              bulletItems: lesson.keyPoints,
            ),
          ),
          const SizedBox(height: 8),
          Text('Notions liees', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: related
                .map(
                  (item) => ActionChip(
                    avatar: const Icon(Icons.link_outlined, size: 16),
                    label: Text(item.title),
                    onPressed: () => context.go('/lesson/${item.id}'),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, this.content, this.bulletItems});

  final String title;
  final String? content;
  final List<String>? bulletItems;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            if (content != null) Text(content!),
            if (bulletItems != null)
              ...bulletItems!.map(
                (item) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      const Text('• '),
                      Expanded(child: Text(item)),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
