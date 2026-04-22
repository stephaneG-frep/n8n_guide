import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MainShellScaffold extends StatelessWidget {
  const MainShellScaffold({required this.child, super.key});

  final Widget child;

  static const List<String> _tabs = <String>[
    '/home',
    '/explore',
    '/quiz',
    '/glossary',
    '/favorites',
    '/settings',
  ];

  int _currentIndex(BuildContext context) {
    final String location = GoRouterState.of(context).uri.path;
    final int index = _tabs.indexWhere((tab) => location.startsWith(tab));
    return index == -1 ? 0 : index;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex(context),
        destinations: const <NavigationDestination>[
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            label: 'Accueil',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            label: 'Explorer',
          ),
          NavigationDestination(icon: Icon(Icons.quiz_outlined), label: 'Quiz'),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            label: 'Glossaire',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_outline),
            label: 'Favoris',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            label: 'Reglages',
          ),
        ],
        onDestinationSelected: (int index) {
          context.go(_tabs[index]);
        },
      ),
    );
  }
}
