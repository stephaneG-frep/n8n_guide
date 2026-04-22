import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/content_provider.dart';
import '../../../core/widgets/app_drawer.dart';
import '../../../core/widgets/empty_state.dart';

class GlossaryScreen extends ConsumerStatefulWidget {
  const GlossaryScreen({super.key});

  @override
  ConsumerState<GlossaryScreen> createState() => _GlossaryScreenState();
}

class _GlossaryScreenState extends ConsumerState<GlossaryScreen> {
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
    _debounce = Timer(const Duration(milliseconds: 180), () {
      if (mounted) {
        setState(() => _query = _queryInput);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final terms = ref
        .watch(glossaryProvider)
        .where((term) => term.term.toLowerCase().contains(_query.toLowerCase()))
        .toList();

    return Scaffold(
      drawer: const AppDrawer(currentPath: '/glossary'),
      appBar: AppBar(title: const Text('Glossaire n8n')),
      body: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: _onSearchChanged,
              decoration: const InputDecoration(
                hintText: 'Rechercher un terme technique...',
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          Expanded(
            child: terms.isEmpty
                ? const EmptyState(
                    icon: Icons.menu_book,
                    title: 'Aucun terme trouve',
                    subtitle: 'Essaie une autre recherche.',
                  )
                : ListView.builder(
                    itemCount: terms.length,
                    itemBuilder: (context, index) {
                      final term = terms[index];
                      return Card(
                        margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                        child: ExpansionTile(
                          title: Text(term.term),
                          subtitle: Text(term.definition),
                          childrenPadding: const EdgeInsets.fromLTRB(
                            16,
                            0,
                            16,
                            16,
                          ),
                          children: <Widget>[Text('Exemple: ${term.example}')],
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
