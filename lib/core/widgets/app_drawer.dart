import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({required this.currentPath, super.key});

  final String currentPath;

  static const List<({String label, IconData icon, String path})> _items =
      <({String label, IconData icon, String path})>[
        (label: 'Accueil', icon: Icons.home_outlined, path: '/home'),
        (label: 'Explorer', icon: Icons.explore_outlined, path: '/explore'),
        (label: 'Quiz', icon: Icons.quiz_outlined, path: '/quiz'),
        (label: 'Glossaire', icon: Icons.menu_book_outlined, path: '/glossary'),
        (label: 'Favoris', icon: Icons.bookmark_outline, path: '/favorites'),
        (label: 'Mode d emploi', icon: Icons.help_outline, path: '/help'),
        (label: 'Parametres', icon: Icons.settings_outlined, path: '/settings'),
      ];

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          children: <Widget>[
            ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.auto_stories_outlined),
              ),
              title: const Text('n8n Guide'),
              subtitle: const Text('Bibliotheque pedagogique libre'),
              onTap: () {
                Navigator.of(context).pop();
                context.go('/home');
              },
            ),
            const Divider(),
            Expanded(
              child: ListView(
                children: _items.map((item) {
                  final selected = currentPath.startsWith(item.path);
                  return ListTile(
                    selected: selected,
                    selectedTileColor: Theme.of(
                      context,
                    ).colorScheme.primary.withValues(alpha: 0.10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 2,
                    ),
                    leading: Icon(item.icon),
                    title: Text(item.label),
                    onTap: () {
                      Navigator.of(context).pop();
                      if (!selected) {
                        context.go(item.path);
                      }
                    },
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
