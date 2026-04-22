import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/models/difficulty.dart';
import '../../../core/providers/content_provider.dart';
import '../../../core/providers/user_state_provider.dart';
import '../../../core/widgets/app_drawer.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/lesson_card.dart';

class ExploreScreen extends ConsumerStatefulWidget {
  const ExploreScreen({super.key});

  @override
  ConsumerState<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends ConsumerState<ExploreScreen> {
  String _queryInput = '';
  String _query = '';
  DifficultyLevel? _selectedDifficulty;
  String? _selectedTheme;
  bool _initializedFromRoute = false;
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
    final themes = ref.watch(themesProvider);

    if (!_initializedFromRoute) {
      final themeFromQuery = GoRouterState.of(
        context,
      ).uri.queryParameters['theme'];
      if (themeFromQuery != null && themes.contains(themeFromQuery)) {
        _selectedTheme = themeFromQuery;
      }
      _initializedFromRoute = true;
    }

    final lessons = ref.watch(
      filteredLessonsProvider((
        query: _query,
        difficulty: _selectedDifficulty,
        theme: _selectedTheme,
      )),
    );
    final favorites = ref.watch(userStateProvider).favoriteLessonIds;

    return Scaffold(
      drawer: const AppDrawer(currentPath: '/explore'),
      appBar: AppBar(title: const Text('Explorer les notions')),
      body: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  children: <Widget>[
                    TextField(
                      decoration: const InputDecoration(
                        hintText: 'Chercher une fiche...',
                        prefixIcon: Icon(Icons.search),
                      ),
                      onChanged: _onSearchChanged,
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 42,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: <Widget>[
                          ChoiceChip(
                            label: const Text('Tous niveaux'),
                            selected: _selectedDifficulty == null,
                            onSelected: (_) =>
                                setState(() => _selectedDifficulty = null),
                          ),
                          const SizedBox(width: 8),
                          ...DifficultyLevel.values.map(
                            (difficulty) => Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: ChoiceChip(
                                label: Text(difficulty.label),
                                selected: _selectedDifficulty == difficulty,
                                onSelected: (_) => setState(
                                  () => _selectedDifficulty = difficulty,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 42,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: themes.length + 1,
                        separatorBuilder: (_, index) =>
                            const SizedBox(width: 8),
                        itemBuilder: (context, index) {
                          if (index == 0) {
                            return FilterChip(
                              label: const Text('Tous les themes'),
                              selected: _selectedTheme == null,
                              onSelected: (_) =>
                                  setState(() => _selectedTheme = null),
                            );
                          }
                          final theme = themes[index - 1];
                          return FilterChip(
                            label: Text(theme),
                            selected: _selectedTheme == theme,
                            onSelected: (_) =>
                                setState(() => _selectedTheme = theme),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 10),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        '${lessons.length} fiche(s) trouvee(s)',
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: lessons.isEmpty
                ? const EmptyState(
                    icon: Icons.filter_alt_off,
                    title: 'Aucune fiche trouvee',
                    subtitle:
                        'Modifie les filtres pour afficher d autres notions.',
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    itemCount: lessons.length,
                    itemBuilder: (context, index) {
                      final lesson = lessons[index];
                      return LessonCard(
                        lesson: lesson,
                        onTap: () => context.go('/lesson/${lesson.id}'),
                        trailing: IconButton(
                          icon: Icon(
                            favorites.contains(lesson.id)
                                ? Icons.bookmark
                                : Icons.bookmark_border,
                          ),
                          onPressed: () => ref
                              .read(userStateProvider.notifier)
                              .toggleFavorite(lesson.id),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
