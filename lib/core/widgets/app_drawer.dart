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
            Container(
              width: double.infinity,
              margin: const EdgeInsets.fromLTRB(12, 8, 12, 8),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: <Color>[
                    Theme.of(context).colorScheme.primary,
                    Theme.of(context).colorScheme.secondary,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: <Widget>[
                  const CircleAvatar(
                    radius: 20,
                    child: Icon(Icons.auto_stories_outlined),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          'n8n Guide',
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                        Text(
                          'Apprendre librement, progresser a ton rythme',
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: Colors.white.withValues(alpha: 0.92),
                              ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: _items.length,
                itemBuilder: (context, index) {
                  final item = _items[index];
                  final selected = currentPath.startsWith(item.path);
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 2,
                    ),
                    child: ListTile(
                      selected: selected,
                      selectedTileColor: Theme.of(
                        context,
                      ).colorScheme.primary.withValues(alpha: 0.10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      leading: Icon(item.icon),
                      title: Text(item.label),
                      trailing: selected
                          ? const Icon(Icons.check, size: 18)
                          : null,
                      onTap: () {
                        Navigator.of(context).pop();
                        if (!selected) {
                          context.go(item.path);
                        }
                      },
                    ),
                  );
                },
              ),
            ),
            const Divider(height: 1),
            ListTile(
              leading: const Icon(Icons.bolt_outlined),
              title: const Text('Astuce rapide'),
              subtitle: const Text(
                'Ouvre "Mode d emploi" pour la prise en main.',
              ),
              onTap: () {
                Navigator.of(context).pop();
                context.go('/help');
              },
            ),
          ],
        ),
      ),
    );
  }
}
