import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/models/difficulty.dart';
import '../../../core/providers/content_provider.dart';
import '../../../core/providers/user_state_provider.dart';
import '../../../core/widgets/empty_state.dart';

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
      appBar: AppBar(
        title: Text(lesson.title),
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
        padding: const EdgeInsets.all(16),
        children: <Widget>[
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: <Widget>[
              Chip(label: Text(lesson.theme)),
              Chip(label: Text(lesson.difficulty.label)),
            ],
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Explication simple',
            content: lesson.simpleExplanation,
          ),
          _SectionCard(
            title: 'Explication detaillee',
            content: lesson.detailedExplanation,
          ),
          _SectionCard(
            title: 'Exemple concret',
            content: lesson.concreteExample,
          ),
          _SectionCard(
            title: 'Erreurs frequentes',
            bulletItems: lesson.commonMistakes,
          ),
          _SectionCard(
            title: 'Points a retenir',
            bulletItems: lesson.keyPoints,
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
