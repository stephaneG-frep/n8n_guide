import 'package:flutter/material.dart';

import '../../../core/widgets/app_drawer.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(currentPath: '/help'),
      appBar: AppBar(title: const Text('Mode d emploi')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const <Widget>[
          _HelpCard(
            title: '1. Demarrer rapidement',
            points: <String>[
              'Passe par Accueil pour chercher une notion ou ouvrir un theme.',
              'Tout le contenu est accessible immediatement, sans progression forcee.',
              'Utilise le menu lateral pour naviguer librement dans toute l app.',
            ],
          ),
          _HelpCard(
            title: '2. Explorer les fiches',
            points: <String>[
              'L ecran Explorer permet de filtrer par difficulte et par theme.',
              'Chaque fiche contient: explication simple, detail, exemple, erreurs frequentes et points cles.',
              'Les notions liees en bas de fiche aident a continuer l apprentissage.',
            ],
          ),
          _HelpCard(
            title: '3. Utiliser les quiz libres',
            points: <String>[
              'Choisis un theme, reponds dans l ordre que tu veux, puis consulte la correction complete.',
              'Le resultat affiche score global, pourcentage et stats par niveau.',
              'Les questions a retravailler sont listees pour reviser efficacement.',
            ],
          ),
          _HelpCard(
            title: '4. Organiser ton apprentissage',
            points: <String>[
              'Ajoute des fiches en favoris pour les retrouver vite.',
              'L historique te permet de reprendre tes lectures recentes.',
              'Active le mode clair ou sombre dans Parametres.',
            ],
          ),
          _HelpCard(
            title: '5. Conseils pedagogiques',
            points: <String>[
              'Lis d abord l explication simple, puis le detail.',
              'Reproduis les exemples sur un vrai workflow n8n.',
              'Refais les quiz jusqu a 80%+ sur chaque theme.',
            ],
          ),
        ],
      ),
    );
  }
}

class _HelpCard extends StatelessWidget {
  const _HelpCard({required this.title, required this.points});

  final String title;
  final List<String> points;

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
            ...points.map(
              (point) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const Text('• '),
                    Expanded(child: Text(point)),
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
