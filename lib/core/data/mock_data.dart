import '../models/difficulty.dart';
import '../models/glossary_term.dart';
import '../models/lesson.dart';
import '../models/quiz_question.dart';

const List<String> kThemes = <String>[
  'Introduction a n8n',
  'Interface et vocabulaire',
  'Workflows',
  'Triggers',
  'Nodes d action',
  'Donnees JSON',
  'Expressions',
  'Conditions (IF, Switch)',
  'API et HTTP Request',
  'Boucles et traitement de donnees',
  'Gestion d erreurs',
  'Cas pratiques reels',
];

const List<Lesson> kLessons = <Lesson>[
  Lesson(
    id: 'intro-n8n',
    title: 'Comprendre n8n en 5 minutes',
    theme: 'Introduction a n8n',
    difficulty: DifficultyLevel.beginner,
    simpleExplanation:
        'n8n est un outil d automatisation qui connecte des applications sans coder chaque integration a la main.',
    detailedExplanation:
        'Avec n8n, tu construis des workflows en chainant des nodes. Chaque node recoit des donnees, les transforme ou appelle un service externe, puis transmet le resultat. Cela permet de creer des automatisations maintenables et visuelles.',
    concreteExample:
        'Quand un formulaire est rempli, n8n envoie une notification Slack, cree une ligne dans Airtable et planifie un email de suivi.',
    commonMistakes: <String>[
      'Vouloir tout faire dans un seul node alors que plusieurs petits nodes sont plus lisibles.',
      'Ne pas tester chaque etape avec des donnees de test.',
    ],
    keyPoints: <String>[
      'n8n = automatisation visuelle + logique declarative.',
      'Un workflow est une suite de nodes connectes.',
      'On peut melanger no-code et JavaScript selon le besoin.',
    ],
    relatedIds: <String>['interface-vocab', 'workflow-bases'],
    tags: <String>['bases', 'automatisation', 'vision-globale'],
  ),
  Lesson(
    id: 'interface-vocab',
    title: 'Interface n8n et vocabulaire essentiel',
    theme: 'Interface et vocabulaire',
    difficulty: DifficultyLevel.beginner,
    simpleExplanation:
        'Il faut connaitre quelques mots: workflow, node, trigger, execution, credentials.',
    detailedExplanation:
        'L interface de n8n se compose d un canvas, d un panneau de configuration, d un historique d execution et d un espace credentials. La comprehension du vocabulaire evite la confusion quand tu lis de la documentation ou des tutos.',
    concreteExample:
        'Tu ajoutes un trigger "Webhook", puis un node "Set" pour structurer les donnees et un node "HTTP Request" pour appeler une API.',
    commonMistakes: <String>[
      'Confondre trigger (point d entree) et action node (traitement).',
      'Nommer les nodes de maniere trop vague.',
    ],
    keyPoints: <String>[
      'Le trigger demarre le workflow.',
      'Les executions sont la meilleure source de debug.',
      'Nommer les nodes clairement accelere la maintenance.',
    ],
    relatedIds: <String>['intro-n8n', 'trigger-bases'],
    tags: <String>['interface', 'vocabulaire'],
  ),
  Lesson(
    id: 'workflow-bases',
    title: 'Construire un workflow propre',
    theme: 'Workflows',
    difficulty: DifficultyLevel.beginner,
    simpleExplanation:
        'Un bon workflow est lisible, segmente en etapes et facile a tester.',
    detailedExplanation:
        'On decoupe un workflow en blocs logiques: entree, transformation, decision, sortie. Chaque bloc a un role clair. Cette approche reduit les erreurs et facilite les evolutions futures.',
    concreteExample:
        'Workflow e-commerce: Trigger de commande -> Validation stock -> Calcul frais -> Envoi confirmation -> Journalisation.',
    commonMistakes: <String>[
      'Mettre trop de logique conditionnelle dans un seul node.',
      'Ne pas documenter les conventions de nommage.',
    ],
    keyPoints: <String>[
      'Decouper les grandes automatisations en etapes.',
      'Nommer les workflows selon l objectif metier.',
      'Tester les branches critiques separement.',
    ],
    relatedIds: <String>['json-basics', 'if-switch'],
    tags: <String>['workflow', 'organisation'],
  ),
  Lesson(
    id: 'trigger-bases',
    title: 'Les triggers: quand lancer une automatisation',
    theme: 'Triggers',
    difficulty: DifficultyLevel.beginner,
    simpleExplanation:
        'Un trigger definit quand et comment le workflow demarre.',
    detailedExplanation:
        'n8n propose plusieurs types de triggers: webhook, cron, evenement applicatif, polling. Le choix depend de la source de donnees et du delai acceptable.',
    concreteExample:
        'Un Cron Trigger toutes les heures recupere de nouvelles ventes pour alimenter un dashboard.',
    commonMistakes: <String>[
      'Utiliser du polling tres frequent sans besoin reel.',
      'Oublier les fuseaux horaires sur les cron.',
    ],
    keyPoints: <String>[
      'Le trigger est le point d entree du workflow.',
      'Chaque trigger a des compromis latence/cout.',
      'Valider les horaires et calendriers en prod.',
    ],
    relatedIds: <String>['workflow-bases', 'error-handling'],
    tags: <String>['trigger', 'cron', 'webhook'],
  ),
  Lesson(
    id: 'action-nodes',
    title: 'Nodes d action: agir sur les outils',
    theme: 'Nodes d action',
    difficulty: DifficultyLevel.intermediate,
    simpleExplanation:
        'Les action nodes permettent de creer, lire, modifier ou supprimer des donnees dans des services externes.',
    detailedExplanation:
        'Chaque node encapsule une operation API. Bien parametrer les champs, credentials et mappings permet d eviter les erreurs silencieuses. Les versions de node peuvent changer des options importantes.',
    concreteExample:
        'Node Notion "Create Page" pour enregistrer automatiquement les leads qualifies.',
    commonMistakes: <String>[
      'Mapper un mauvais champ ID.',
      'Ignorer les limites de quota API.',
    ],
    keyPoints: <String>[
      'Verifier les permissions du credential.',
      'Mapper explicitement les champs critiques.',
      'Prevoir des retries sur les appels sensibles.',
    ],
    relatedIds: <String>['api-http', 'error-handling'],
    tags: <String>['nodes', 'actions', 'integrations'],
  ),
  Lesson(
    id: 'json-basics',
    title: 'Lire et manipuler les donnees JSON',
    theme: 'Donnees JSON',
    difficulty: DifficultyLevel.intermediate,
    simpleExplanation: 'JSON est le format de donnees principal dans n8n.',
    detailedExplanation:
        'Chaque item qui circule entre nodes est souvent un objet JSON. Comprendre la structure (objets, tableaux, cles imbriquees) permet d ecrire des mappings robustes et des expressions fiables.',
    concreteExample:
        'Transformer {"customer":{"email":"a@b.com"}} pour extraire customer.email dans un champ cible.',
    commonMistakes: <String>[
      'Supposer qu une cle existe toujours.',
      'Melanger tableau et objet dans les expressions.',
    ],
    keyPoints: <String>[
      'Observer la sortie reelle de chaque node.',
      'Traiter explicitement les valeurs nulles.',
      'Conserver une structure de donnees coherente.',
    ],
    relatedIds: <String>['expressions', 'loops-data'],
    tags: <String>['json', 'data', 'mapping'],
  ),
  Lesson(
    id: 'expressions',
    title: 'Expressions n8n sans se perdre',
    theme: 'Expressions',
    difficulty: DifficultyLevel.intermediate,
    simpleExplanation:
        'Les expressions permettent de referencer dynamiquement les donnees dans les champs.',
    detailedExplanation:
        'n8n utilise une syntaxe d expression qui peut inclure JavaScript. Tu peux lire des valeurs d un item courant, formater des textes, calculer des champs et gerer des valeurs par defaut.',
    concreteExample:
        '"{{\$json.customer?.email ?? "inconnu"}}" pour eviter un champ vide.',
    commonMistakes: <String>[
      'Ecrire des expressions trop longues et peu lisibles.',
      'Oublier de tester les cas ou les champs sont absents.',
    ],
    keyPoints: <String>[
      'Preferer des expressions courtes et explicites.',
      'Utiliser des valeurs de secours.',
      'Verifier les donnees dans l execution preview.',
    ],
    relatedIds: <String>['json-basics', 'if-switch'],
    tags: <String>['expression', 'mapping', 'javascript'],
  ),
  Lesson(
    id: 'if-switch',
    title: 'Conditions IF et Switch',
    theme: 'Conditions (IF, Switch)',
    difficulty: DifficultyLevel.intermediate,
    simpleExplanation:
        'Les conditions orientent les donnees vers des branches differentes selon des regles.',
    detailedExplanation:
        'Le node IF est ideal pour un test binaire vrai/faux. Le node Switch est plus adapte aux cas multi-valeurs (statuts, types, segments). Une bonne condition rend le workflow plus intelligent.',
    concreteExample:
        'Si montant > 1000 euros, envoyer une validation manager, sinon traiter automatiquement.',
    commonMistakes: <String>[
      'Multiplier les IF en cascade au lieu d un Switch.',
      'Ne pas gerer explicitement les valeurs inattendues.',
    ],
    keyPoints: <String>[
      'Choisir IF pour simple, Switch pour multiple.',
      'Toujours prevoir une branche par defaut.',
      'Nommer les branches selon le cas metier.',
    ],
    relatedIds: <String>['workflow-bases', 'error-handling'],
    tags: <String>['conditions', 'if', 'switch'],
  ),
  Lesson(
    id: 'api-http',
    title: 'Appeler une API avec HTTP Request',
    theme: 'API et HTTP Request',
    difficulty: DifficultyLevel.advanced,
    simpleExplanation:
        'Le node HTTP Request permet d integrer n importe quelle API REST.',
    detailedExplanation:
        'Tu configures methode, URL, headers, body, authentification et gestion de reponse. C est un node central pour aller au-dela des integrations preconstruites. La fiabilite vient de la gestion des erreurs et du controle des reponses.',
    concreteExample:
        'Envoyer un POST vers une API CRM puis parser la reponse pour stocker l identifiant cree.',
    commonMistakes: <String>[
      'Ne pas verifier le code HTTP retourne.',
      'Exposer des tokens dans les champs en clair.',
    ],
    keyPoints: <String>[
      'Toujours inspecter status code et payload.',
      'Utiliser les credentials securises.',
      'Documenter les schemas d entree/sortie API.',
    ],
    relatedIds: <String>['action-nodes', 'error-handling'],
    tags: <String>['api', 'http', 'integration'],
  ),
  Lesson(
    id: 'loops-data',
    title: 'Boucles et traitement de lots',
    theme: 'Boucles et traitement de donnees',
    difficulty: DifficultyLevel.advanced,
    simpleExplanation:
        'Traiter une liste d elements demande de bien controler le volume et l ordre.',
    detailedExplanation:
        'Dans n8n, chaque item passe dans la chaine. Pour les gros volumes, il faut penser pagination, batching et reprise sur erreur. Le traitement par lots evite la surcharge d API et les timeouts.',
    concreteExample:
        'Recuperer 10 000 contacts en pages de 200 puis synchroniser seulement les contacts modifies.',
    commonMistakes: <String>[
      'Traiter une grande liste en un seul appel.',
      'Ignorer la limite de rate limit des APIs.',
    ],
    keyPoints: <String>[
      'Utiliser batch et pagination.',
      'Journaliser l avancement des gros traitements.',
      'Reprendre les erreurs sans tout relancer.',
    ],
    relatedIds: <String>['api-http', 'error-handling'],
    tags: <String>['boucle', 'pagination', 'performance'],
  ),
  Lesson(
    id: 'error-handling',
    title: 'Gestion d erreurs robuste',
    theme: 'Gestion d erreurs',
    difficulty: DifficultyLevel.advanced,
    simpleExplanation:
        'Anticiper les pannes fait la difference entre un workflow fragile et un workflow fiable.',
    detailedExplanation:
        'Une strategie de resilence combine retries, branches d erreur, alerting et stockage des echecs pour reprise. Il faut aussi distinguer les erreurs temporaires (reseau) des erreurs fonctionnelles (donnees invalides).',
    concreteExample:
        'Si API indisponible, retenter 3 fois avec delai progressif puis notifier une alerte dans Slack.',
    commonMistakes: <String>[
      'Arreter tout le workflow a la premiere erreur mineure.',
      'Ne pas conserver les contextes d echec pour diagnostic.',
    ],
    keyPoints: <String>[
      'Mettre en place une politique de retry.',
      'Tracer les erreurs avec contexte utile.',
      'Creer une voie de secours metier quand possible.',
    ],
    relatedIds: <String>['api-http', 'loops-data'],
    tags: <String>['erreurs', 'resilience', 'monitoring'],
  ),
  Lesson(
    id: 'real-cases',
    title: 'Cas pratiques reels a reproduire',
    theme: 'Cas pratiques reels',
    difficulty: DifficultyLevel.intermediate,
    simpleExplanation:
        'Les meilleurs progres viennent de scenarios proches du terrain.',
    detailedExplanation:
        'Cette fiche regroupe des cas concrets: qualification de leads, support client, reporting quotidien, synchronisation de stocks. Chaque cas montre un objectif, des nodes utiles et des points de vigilance.',
    concreteExample:
        'Support client: ticket recu -> classification automatique -> assignation agent -> notification equipe.',
    commonMistakes: <String>[
      'Commencer par un cas trop complexe sans prototype.',
      'Copier un template sans l adapter au contexte reel.',
    ],
    keyPoints: <String>[
      'Commencer petit puis etendre.',
      'Definir des indicateurs de succes mesurables.',
      'Capitaliser les workflows reutilisables.',
    ],
    relatedIds: <String>['workflow-bases', 'error-handling'],
    tags: <String>['cas-pratique', 'metier', 'projet'],
  ),
  Lesson(
    id: 'credentials-basics',
    title: 'Credentials et securite des acces',
    theme: 'Interface et vocabulaire',
    difficulty: DifficultyLevel.beginner,
    simpleExplanation:
        'Les credentials permettent a n8n de se connecter a des outils externes sans exposer les secrets.',
    detailedExplanation:
        'Dans n8n, un credential stocke des informations sensibles (token, client secret, api key). Il faut limiter les droits, reutiliser les credentials par equipe et eviter les copies manuelles dans les nodes.',
    concreteExample:
        'Tu crees un credential Google Sheets une fois, puis tu le reutilises dans plusieurs workflows sans recopier la cle API.',
    commonMistakes: <String>[
      'Mettre un token directement dans un champ texte du node.',
      'Donner des droits admin au lieu de droits minimaux.',
    ],
    keyPoints: <String>[
      'Toujours preferer les credentials centralises.',
      'Appliquer le principe du moindre privilege.',
      'Renouveler les tokens selon une politique claire.',
    ],
    relatedIds: <String>['action-nodes', 'api-http'],
    tags: <String>['credentials', 'securite', 'auth'],
  ),
  Lesson(
    id: 'webhook-prod',
    title: 'Webhook en production: fiabilite et securite',
    theme: 'Triggers',
    difficulty: DifficultyLevel.intermediate,
    simpleExplanation:
        'Un webhook bien configure doit etre securise, observable et robuste face aux doublons.',
    detailedExplanation:
        'En production, un webhook doit verifier la signature, repondre rapidement et traiter en asynchrone si necessaire. Il faut aussi gerer les retries de la source et rendre le traitement idempotent.',
    concreteExample:
        'Stripe envoie un evenement paiement. Le workflow valide la signature, journalise l id evenement et ignore les doublons.',
    commonMistakes: <String>[
      'Ne pas verifier l origine de la requete webhook.',
      'Faire un traitement trop long avant de repondre HTTP 200.',
    ],
    keyPoints: <String>[
      'Valider la signature/HMAC quand possible.',
      'Rendre le traitement idempotent.',
      'Ajouter une journalisation claire des evenements recus.',
    ],
    relatedIds: <String>['trigger-bases', 'error-handling'],
    tags: <String>['webhook', 'production', 'securite'],
  ),
  Lesson(
    id: 'merge-node',
    title: 'Node Merge: fusionner proprement deux flux',
    theme: 'Workflows',
    difficulty: DifficultyLevel.intermediate,
    simpleExplanation:
        'Le node Merge combine des donnees venant de branches differentes du workflow.',
    detailedExplanation:
        'Merge propose differents modes (append, merge by key, etc.). Le choix du mode depend de la structure des items et de la logique metier. Une fusion mal definie peut creer des donnees incoherentes.',
    concreteExample:
        'Flux A: commandes, Flux B: details clients. Merge by key sur customerId pour enrichir chaque commande.',
    commonMistakes: <String>[
      'Fusionner sans cle commune fiable.',
      'Ne pas verifier la cardinalite des deux flux.',
    ],
    keyPoints: <String>[
      'Choisir un mode Merge adapte au cas.',
      'Verifier l alignement des cles de jointure.',
      'Tester les cas manquants et doublons.',
    ],
    relatedIds: <String>['workflow-bases', 'json-basics'],
    tags: <String>['merge', 'jointure', 'workflow'],
  ),
  Lesson(
    id: 'code-node',
    title: 'Quand utiliser le Code node',
    theme: 'Nodes d action',
    difficulty: DifficultyLevel.advanced,
    simpleExplanation:
        'Le Code node est utile quand la logique devient trop complexe pour des nodes visuels.',
    detailedExplanation:
        'Tu peux utiliser JavaScript pour transformer des structures complexes, dedoublonner des items ou appliquer des regles metier avancees. Il faut garder le code court, teste et commente pour rester maintenable.',
    concreteExample:
        'Dedoublonner une liste de leads par email avant envoi au CRM.',
    commonMistakes: <String>[
      'Remplacer tout le workflow par du code sans necessite.',
      'Ecrire un script long sans tests sur les cas limites.',
    ],
    keyPoints: <String>[
      'Utiliser le Code node seulement quand necessaire.',
      'Ecrire une logique claire et testable.',
      'Documenter les entrees/sorties attendues.',
    ],
    relatedIds: <String>['expressions', 'loops-data'],
    tags: <String>['code-node', 'javascript', 'transformation'],
  ),
  Lesson(
    id: 'pagination-http',
    title: 'Pagination API sans perte de donnees',
    theme: 'API et HTTP Request',
    difficulty: DifficultyLevel.advanced,
    simpleExplanation:
        'Beaucoup d APIs renvoient les donnees page par page: il faut boucler proprement pour tout recuperer.',
    detailedExplanation:
        'Selon l API, la pagination peut etre par page, cursor ou offset. Le workflow doit conserver le curseur, detecter la fin de flux et limiter la pression sur l API pour eviter les erreurs de quota.',
    concreteExample:
        'Recuperer tous les tickets Zendesk via cursor pagination puis les stocker dans BigQuery.',
    commonMistakes: <String>[
      'Oublier d avancer le curseur entre deux appels.',
      'Ne pas mettre de pause entre les requetes en cas de rate limit.',
    ],
    keyPoints: <String>[
      'Identifier le type de pagination de l API.',
      'Tracer le dernier curseur traite.',
      'Prevoir reprise sur erreur a la derniere page validee.',
    ],
    relatedIds: <String>['api-http', 'loops-data'],
    tags: <String>['pagination', 'http-request', 'api'],
  ),
  Lesson(
    id: 'observability',
    title: 'Observabilite et monitoring des workflows',
    theme: 'Gestion d erreurs',
    difficulty: DifficultyLevel.intermediate,
    simpleExplanation:
        'Observer un workflow, c est savoir vite ce qui a casse et ou agir.',
    detailedExplanation:
        'Une bonne observabilite combine logs lisibles, metriques (taux d echec, duree), alertes et suivi des executions. Cela permet de detecter les regressions et d ameliorer en continu la fiabilite.',
    concreteExample:
        'Alerte Slack si taux d erreur > 5% sur les executions du workflow de facturation.',
    commonMistakes: <String>[
      'Avoir des logs sans contexte metier.',
      'Configurer trop d alertes bruyantes.',
    ],
    keyPoints: <String>[
      'Definir des indicateurs simples et actionnables.',
      'Alerter uniquement sur les incidents utiles.',
      'Conserver un historique pour l analyse de tendance.',
    ],
    relatedIds: <String>['error-handling', 'real-cases'],
    tags: <String>['monitoring', 'observabilite', 'alerting'],
  ),
  Lesson(
    id: 'ai-nodes',
    title: 'Utiliser les AI nodes dans n8n',
    theme: 'Cas pratiques reels',
    difficulty: DifficultyLevel.intermediate,
    simpleExplanation:
        'Les AI nodes permettent de classer, resumer ou enrichir des donnees automatiquement.',
    detailedExplanation:
        'Tu peux integrer un modele pour analyser des emails, extraire des infos ou generer des reponses. Il faut cadrer les prompts, controler les couts, et ajouter des garde-fous avant d executer des actions critiques.',
    concreteExample:
        'Analyser les tickets entrants, detecter la priorite et proposer une reponse brouillonnee pour l equipe support.',
    commonMistakes: <String>[
      'Ne pas limiter le contexte envoye au modele.',
      'Executer des actions sensibles sans validation humaine.',
    ],
    keyPoints: <String>[
      'Definir des prompts precis et stables.',
      'Mesurer cout, latence et qualite des reponses.',
      'Ajouter une validation humaine sur les cas critiques.',
    ],
    relatedIds: <String>['real-cases', 'error-handling'],
    tags: <String>['ai', 'llm', 'cas-pratique'],
  ),
];

const List<GlossaryTerm> kGlossaryTerms = <GlossaryTerm>[
  GlossaryTerm(
    id: 'workflow',
    term: 'Workflow',
    definition: 'Suite d etapes automatisees composees de nodes connectes.',
    example: 'Reception lead -> enrichissement -> creation CRM.',
  ),
  GlossaryTerm(
    id: 'trigger',
    term: 'Trigger',
    definition: 'Node qui demarre un workflow quand un evenement survient.',
    example: 'Webhook, Cron, nouvel email recu.',
  ),
  GlossaryTerm(
    id: 'execution',
    term: 'Execution',
    definition: 'Run complet d un workflow avec ses logs et ses donnees.',
    example: 'Execution echouee a 14:03 sur HTTP Request.',
  ),
  GlossaryTerm(
    id: 'credential',
    term: 'Credential',
    definition: 'Configuration securisee pour s authentifier vers un service.',
    example: 'Token API HubSpot stocke dans n8n.',
  ),
  GlossaryTerm(
    id: 'item',
    term: 'Item',
    definition: 'Unite de donnee qui circule entre les nodes.',
    example: 'Un client JSON traite par la chaine.',
  ),
  GlossaryTerm(
    id: 'expression',
    term: 'Expression',
    definition: 'Formule dynamique pour lire ou transformer des donnees.',
    example: '{{\$json.email}}',
  ),
  GlossaryTerm(
    id: 'node',
    term: 'Node',
    definition: 'Bloc fonctionnel qui effectue une action ou une decision.',
    example: 'Set, IF, HTTP Request, Notion.',
  ),
  GlossaryTerm(
    id: 'rate-limit',
    term: 'Rate limit',
    definition: 'Limite d appels API autorisee sur une periode.',
    example: '100 requetes par minute maximum.',
  ),
  GlossaryTerm(
    id: 'webhook',
    term: 'Webhook',
    definition:
        'URL appelee automatiquement par un service externe lors d un evenement.',
    example: 'Paiement Stripe recu -> webhook vers n8n.',
  ),
  GlossaryTerm(
    id: 'polling',
    term: 'Polling',
    definition: 'Verification reguliere d une source pour detecter du nouveau.',
    example: 'Interroger une API toutes les 5 minutes.',
  ),
  GlossaryTerm(
    id: 'idempotence',
    term: 'Idempotence',
    definition:
        'Propriete qui garantit qu un meme evenement traite plusieurs fois produit un seul resultat final.',
    example: 'Ignorer un evenement webhook deja enregistre.',
  ),
  GlossaryTerm(
    id: 'merge',
    term: 'Merge',
    definition: 'Fusion de deux flux de donnees dans un workflow.',
    example: 'Rapprocher commandes et profils clients.',
  ),
  GlossaryTerm(
    id: 'retry',
    term: 'Retry',
    definition: 'Nouvelle tentative automatique apres une erreur temporaire.',
    example: 'Retenter un appel API 3 fois avec delai progressif.',
  ),
  GlossaryTerm(
    id: 'execution-log',
    term: 'Execution log',
    definition:
        'Journal detaille d une execution avec etapes, donnees et erreurs.',
    example: 'Identifier le node exact qui a echoue.',
  ),
];

const List<QuizQuestion> kQuizQuestions = <QuizQuestion>[
  QuizQuestion(
    id: 'q1',
    theme: 'Introduction a n8n',
    question: 'Quel element demarre un workflow ?',
    options: <String>['Trigger', 'Set', 'Merge', 'Switch'],
    correctIndex: 0,
    explanation: 'Le trigger est le point d entree de toute execution.',
    difficulty: DifficultyLevel.beginner,
  ),
  QuizQuestion(
    id: 'q2',
    theme: 'Donnees JSON',
    question: 'Pourquoi inspecter la sortie JSON de chaque node ?',
    options: <String>[
      'Pour gagner du style',
      'Pour valider les champs disponibles',
      'Pour changer la couleur des cards',
      'Ce n est pas utile',
    ],
    correctIndex: 1,
    explanation:
        'Le mapping depend des champs reels disponibles a cette etape.',
    difficulty: DifficultyLevel.intermediate,
  ),
  QuizQuestion(
    id: 'q3',
    theme: 'Conditions (IF, Switch)',
    question: 'Quand preferer Switch a IF ?',
    options: <String>[
      'Quand il y a plusieurs cas possibles',
      'Jamais',
      'Uniquement avec du SQL',
      'Seulement en mode sombre',
    ],
    correctIndex: 0,
    explanation: 'Switch est plus lisible pour les branches multi-valeurs.',
    difficulty: DifficultyLevel.intermediate,
  ),
  QuizQuestion(
    id: 'q4',
    theme: 'API et HTTP Request',
    question: 'Quel reflexe est essentiel apres un HTTP Request ?',
    options: <String>[
      'Verifier le status code et le payload',
      'Passer directement au node suivant',
      'Ignorer les erreurs temporaires',
      'Supprimer les logs',
    ],
    correctIndex: 0,
    explanation: 'Le status code confirme si l appel est reussi ou non.',
    difficulty: DifficultyLevel.advanced,
  ),
  QuizQuestion(
    id: 'q5',
    theme: 'Gestion d erreurs',
    question: 'Une bonne strategie de fiabilite inclut :',
    options: <String>[
      'Retry + alerting + logs exploitables',
      'Aucune gestion d erreur',
      'Un seul essai puis abandon',
      'Des workflows non testes',
    ],
    correctIndex: 0,
    explanation: 'Resilience = prevention, detection et reprise.',
    difficulty: DifficultyLevel.advanced,
  ),
  QuizQuestion(
    id: 'q6',
    theme: 'Workflows',
    question: 'Quelle pratique rend un workflow plus maintenable ?',
    options: <String>[
      'Tout mettre dans un seul node',
      'Decouper en blocs logiques',
      'Ne jamais renommer les nodes',
      'Eviter les tests',
    ],
    correctIndex: 1,
    explanation: 'Un workflow segmente est plus clair et evolutif.',
    difficulty: DifficultyLevel.beginner,
  ),
  QuizQuestion(
    id: 'q7',
    theme: 'Interface et vocabulaire',
    question: 'Quel est le role principal d un credential ?',
    options: <String>[
      'Stocker des secrets d authentification de facon securisee',
      'Dessiner les connexions entre nodes',
      'Executer du JavaScript',
      'Creer des themes de couleur',
    ],
    correctIndex: 0,
    explanation:
        'Un credential centralise l authentification et evite d exposer les tokens.',
    difficulty: DifficultyLevel.beginner,
  ),
  QuizQuestion(
    id: 'q8',
    theme: 'Triggers',
    question: 'Quel risque est frequent sur un webhook de production ?',
    options: <String>[
      'Recevoir le meme evenement plusieurs fois',
      'Avoir trop peu de donnees JSON',
      'Ne pas avoir de titre de workflow',
      'Impossible d utiliser des credentials',
    ],
    correctIndex: 0,
    explanation:
        'De nombreuses plateformes renvoient des evenements en retry, il faut gerer les doublons.',
    difficulty: DifficultyLevel.intermediate,
  ),
  QuizQuestion(
    id: 'q9',
    theme: 'Workflows',
    question: 'Dans quel cas utiliser Merge by key ?',
    options: <String>[
      'Pour joindre deux flux partageant un identifiant commun',
      'Pour supprimer tous les items',
      'Pour lancer un trigger cron',
      'Pour changer le theme de l app',
    ],
    correctIndex: 0,
    explanation:
        'Merge by key sert a rapprocher des enregistrements relies par une meme cle.',
    difficulty: DifficultyLevel.intermediate,
  ),
  QuizQuestion(
    id: 'q10',
    theme: 'Nodes d action',
    question: 'Quand le Code node est-il le plus pertinent ?',
    options: <String>[
      'Quand la transformation est trop complexe pour les nodes standards',
      'Toujours, meme pour des operations simples',
      'Seulement pour les triggers',
      'Jamais dans n8n',
    ],
    correctIndex: 0,
    explanation:
        'Le Code node complete les nodes visuels sur les cas avances, sans les remplacer systematiquement.',
    difficulty: DifficultyLevel.advanced,
  ),
  QuizQuestion(
    id: 'q11',
    theme: 'API et HTTP Request',
    question: 'Quel est un bon reflexe en pagination API ?',
    options: <String>[
      'Conserver le dernier curseur traite',
      'Ignorer la presence d un curseur',
      'Relancer depuis la page 1 a chaque erreur',
      'Supprimer les logs d execution',
    ],
    correctIndex: 0,
    explanation:
        'Garder le curseur permet de reprendre proprement sans retraiter toutes les pages.',
    difficulty: DifficultyLevel.advanced,
  ),
  QuizQuestion(
    id: 'q12',
    theme: 'Gestion d erreurs',
    question: 'Que mesure principalement l observabilite ?',
    options: <String>[
      'La sante et la fiabilite d execution des workflows',
      'La vitesse de connexion internet uniquement',
      'Le nombre de couleurs dans l UI',
      'Le nombre de nodes installes',
    ],
    correctIndex: 0,
    explanation:
        'Observabilite = logs, metriques et alertes pour piloter la fiabilite.',
    difficulty: DifficultyLevel.intermediate,
  ),
  QuizQuestion(
    id: 'q13',
    theme: 'Expressions',
    question: 'Pourquoi utiliser une valeur de secours dans une expression ?',
    options: <String>[
      'Pour eviter des champs vides ou des erreurs sur donnees manquantes',
      'Pour accelerer le build Android',
      'Pour supprimer les triggers',
      'Pour contourner les credentials',
    ],
    correctIndex: 0,
    explanation:
        'Une valeur de secours renforce la robustesse quand un champ est absent.',
    difficulty: DifficultyLevel.intermediate,
  ),
  QuizQuestion(
    id: 'q14',
    theme: 'Cas pratiques reels',
    question: 'Avec des AI nodes, quelle precaution est recommandee ?',
    options: <String>[
      'Ajouter une validation humaine pour les actions critiques',
      'Executer toutes les actions sans verification',
      'Supprimer toutes les branches d erreur',
      'Desactiver les logs',
    ],
    correctIndex: 0,
    explanation:
        'Pour les decisions sensibles, une validation humaine limite les risques metier.',
    difficulty: DifficultyLevel.intermediate,
  ),
];
