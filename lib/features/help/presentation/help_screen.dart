import 'package:flutter/material.dart';

import '../../../core/widgets/app_drawer.dart';
import '../../../core/widgets/reveal.dart';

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
          Reveal(child: _IntroBanner()),
          SizedBox(height: 12),
          Reveal(
            delay: Duration(milliseconds: 70),
            child: _HelpCard(
              title: '1. Demarrer rapidement',
              points: <String>[
                'Passe par Accueil pour chercher une notion ou ouvrir un theme.',
                'Tout le contenu est accessible immediatement, sans progression forcee.',
                'Utilise le menu lateral pour naviguer librement dans toute l app.',
              ],
            ),
          ),
          Reveal(
            delay: Duration(milliseconds: 110),
            child: _HelpCard(
              title: '2. Explorer les fiches',
              points: <String>[
                'L ecran Explorer permet de filtrer par difficulte et par theme.',
                'Chaque fiche contient explication simple, detail, exemple, erreurs frequentes et points cles.',
                'Les notions liees en bas de fiche aident a continuer l apprentissage.',
              ],
            ),
          ),
          Reveal(
            delay: Duration(milliseconds: 150),
            child: _HelpCard(
              title: '3. Utiliser les quiz libres',
              points: <String>[
                'Choisis un theme, reponds dans l ordre que tu veux, puis consulte la correction complete.',
                'Le resultat affiche score global, pourcentage et stats par niveau.',
                'Les questions a retravailler sont listees pour reviser efficacement.',
              ],
            ),
          ),
          Reveal(
            delay: Duration(milliseconds: 190),
            child: _HelpCard(
              title: '4. Organiser ton apprentissage',
              points: <String>[
                'Ajoute des fiches en favoris pour les retrouver vite.',
                'Marque les notions maitrisees et relis ton historique recent.',
                'Ecris des notes personnelles sur chaque fiche.',
              ],
            ),
          ),
          Reveal(
            delay: Duration(milliseconds: 230),
            child: _HelpCard(
              title: '5. Sauvegarder tes donnees',
              points: <String>[
                'Depuis Parametres, exporte tes donnees en JSON (favoris, notes, progression...).',
                'Tu peux ensuite importer ce JSON sur le meme appareil ou un autre.',
                'L import ecrase l etat local actuel.',
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _IntroBanner extends StatelessWidget {
  const _IntroBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: <Color>[
            Theme.of(context).colorScheme.primary,
            Theme.of(context).colorScheme.tertiary,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            'Bienvenue dans n8n Guide',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Cette page t aide a prendre l application en main en moins de 5 minutes.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.white.withValues(alpha: 0.95),
            ),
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
