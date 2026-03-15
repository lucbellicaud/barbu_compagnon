// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Barbu Compagnon';

  @override
  String get resume => 'Reprendre la partie';

  @override
  String get newGame => 'Nouvelle partie';

  @override
  String get startNewGame => 'Commencer une nouvelle partie';

  @override
  String gameInProgress(String players) {
    return 'Partie en cours : $players';
  }

  @override
  String get abandonTitle => 'Abandonner la partie en cours ?';

  @override
  String get abandonContent =>
      'Commencer une nouvelle partie supprimera la partie en cours.';

  @override
  String get cancel => 'Annuler';

  @override
  String get deleteAndStart => 'Supprimer et recommencer';

  @override
  String get enterPlayerNames => 'Noms des joueurs';

  @override
  String get continueLabel => 'Continuer';

  @override
  String get pleaseEnterAllNames =>
      'Veuillez entrer tous les noms des joueurs.';

  @override
  String get gameOrder => 'Ordre de jeu';

  @override
  String get whoIsStarting => 'Qui commence ?';

  @override
  String get selectPlayer => 'Choisir un joueur';

  @override
  String get contractDeclarationOrder => 'Ordre de déclaration des contrats :';

  @override
  String get eachPlayerAllContracts =>
      'Chaque joueur déclare ses 7 contrats d\'affilée';

  @override
  String get changeDeclarer => 'Changer de déclarant à chaque manche';

  @override
  String get next => 'Suivant';

  @override
  String get pleaseSelectStartingPlayer =>
      'Veuillez sélectionner un joueur de départ.';

  @override
  String get gameRules => 'Règles de la partie';

  @override
  String get mandatoryDoubles =>
      'Contres obligatoires par défenseur contre le déclarant :';

  @override
  String get allowNoPlay => 'Autoriser le \"sans jeu\" si non contré';

  @override
  String get shortGame => 'Partie courte (4 contrats par joueur)';

  @override
  String get shortGameTitle => 'Partie courte';

  @override
  String shortGameContent(Object coefficient) {
    return 'Chaque joueur déclare 4 contrats personnalisés : 1 contrat positif et 3 contrats négatifs. Les scores sont automatiquement équilibrés pour que la somme totale soit nulle.\n\nCoefficient d\'équilibrage : ×$coefficient';
  }

  @override
  String get selectContracts => 'Sélectionner les contrats';

  @override
  String get selectContractsTitle => 'Choix des contrats';

  @override
  String get selectContractsContent =>
      'Choisissez 1 contrat positif et 3 contrats négatifs :';

  @override
  String get positiveContracts => 'Contrats positifs (choisir 1) :';

  @override
  String get negativeContracts => 'Contrats négatifs (choisir 3) :';

  @override
  String get mustSelectOnePositive =>
      'Vous devez sélectionner exactement 1 contrat positif.';

  @override
  String balancingCoefficient(Object coefficient) {
    return 'Coefficient d\'équilibrage : ×$coefficient';
  }

  @override
  String get coefficientExplanation => 'Coefficient d\'équilibrage';

  @override
  String get coefficientHelp =>
      'Ce coefficient multiplie automatiquement les scores des contrats positifs pour équilibrer la partie, et faire en sorte que la somme soit égale à zéro (ou presque !).';

  @override
  String get mustSelectThreeNegative =>
      'Vous devez sélectionner exactement 3 contrats négatifs.';

  @override
  String tooManyNegative(Object count) {
    return 'Trop de contrats négatifs sélectionnés ($count/3)';
  }

  @override
  String tooManyPositive(Object count) {
    return 'Trop de contrats positifs sélectionnés ($count/1)';
  }

  @override
  String get noPlayTitle => 'Sans jeu';

  @override
  String get noPlayContent =>
      'Si tous les joueurs passent (aucun contre), on peut choisir de ne pas jouer le contrat. La pénalité totale est répartie entre les autres joueurs. S\'applique uniquement aux contrats négatifs.';

  @override
  String get noPlayAutoTitle => 'Aucun contre - Sans jeu';

  @override
  String get noPlayAutoContent =>
      'Il n\'y a pas eu de contre, score automatique selon les règles du \"sans jeu\".';

  @override
  String get playAnyway => 'Jouer quand même';

  @override
  String get ok => 'OK';

  @override
  String get trumpsBidding => 'Enchères à l\'atout';

  @override
  String get trumpsBiddingContent =>
      'Quand personne ne contre le déclarant à l\'atout, chaque défenseur annonce le nombre de levées qu\'il espère faire. Le déclarant reçoit le reste (13 - somme). Il peut alors accepter (pas de jeu, scores selon les annonces) ou refuser (la partie est jouée, avec bonus/malus selon l\'écart entre annonce et réel).';

  @override
  String get startGame => 'Démarrer la partie';

  @override
  String get pickContract => 'Choisir un contrat';

  @override
  String chooseContract(String name) {
    return '$name, choisissez votre contrat :';
  }

  @override
  String get biddingPhase => 'Phase d\'enchères';

  @override
  String get exitBiddingTitle => 'Quitter la phase d\'enchères ?';

  @override
  String get exitBiddingContent => 'Voulez-vous revenir au choix du contrat ?';

  @override
  String get yes => 'Oui';

  @override
  String get undo => 'Annuler';

  @override
  String get pass => 'Passe';

  @override
  String get double => 'Contre';

  @override
  String get redouble => 'Surcontre';

  @override
  String get max => 'Max';

  @override
  String get barbuResult => 'Résultat Barbu';

  @override
  String get whoScoredBarbu => 'Qui a pris le Barbu ?';

  @override
  String get dominoResult => 'Résultat Domino';

  @override
  String get assignPlaces => 'Attribuer une place à chaque joueur :';

  @override
  String get assignUniquePlayers =>
      'Veuillez attribuer une place unique à chaque joueur.';

  @override
  String get lastTwoResult => 'Résultat Deux Derniers';

  @override
  String get whoSecondLast => 'Qui a pris l\'avant-dernier pli ?';

  @override
  String get whoLast => 'Qui a pris le dernier pli ?';

  @override
  String get pleaseSelectBothPlayers =>
      'Veuillez sélectionner les deux joueurs.';

  @override
  String countResult(String item) {
    return 'Résultat $item';
  }

  @override
  String enterCount(String item) {
    return 'Entrez le nombre de $item par joueur :';
  }

  @override
  String get aceOfHeartsWarning => '⚠ L\'As de Cœur compte pour 3';

  @override
  String totalMustBe(int total, String item) {
    return 'Le total doit être $total ($item)';
  }

  @override
  String get submit => 'Valider';

  @override
  String get trumpsBiddingTitle => 'Atouts — Enchères';

  @override
  String get trumpsDeclarerTitle => 'Atouts — Déclarant';

  @override
  String get howManyTricks =>
      'Combien de levées chaque défenseur espère-t-il faire ?';

  @override
  String remainingFor(String name, int count) {
    return 'Restant pour $name : $count';
  }

  @override
  String get announcements => 'Annonces :';

  @override
  String declarerYou(String name, int count) {
    return '$name (vous) : $count levées';
  }

  @override
  String get accept => 'Accepter';

  @override
  String get refusePlay => 'Refuser — jouer la main';

  @override
  String get done => 'Terminer';

  @override
  String resultTitle(String name) {
    return 'Résultat : $name';
  }

  @override
  String get finalScores => 'Scores finaux pour ce contrat :';

  @override
  String get grandTotal => 'Total général :';

  @override
  String get viewDetails => 'Voir le détail du calcul';

  @override
  String get viewResultsTable => 'Voir le tableau des scores';

  @override
  String get continueBtn => 'Continuer';

  @override
  String get calculationDetails => 'Détail du calcul';

  @override
  String get baseScores => 'Scores de base :';

  @override
  String get trumpsBreakdown => 'Détail enchères atouts :';

  @override
  String get doublesRedoubles => 'Contres/Surcontres :';

  @override
  String get finalScoresSection => 'Scores finaux :';

  @override
  String get noDoublesNone => 'Aucun';

  @override
  String tricksLabel(int actual, int base) {
    return 'Levées : $actual × 5 = $base pts';
  }

  @override
  String bidAdjustment(int actual, int ann, String bonus) {
    return 'Ajustement annonce : ($actual − $ann) × 5 = $bonus pts';
  }

  @override
  String totalLine(int base, String bonus, int total) {
    return 'Total : $base $bonus = $total pts';
  }

  @override
  String get resultsTable => 'Tableau des scores';

  @override
  String get contract => 'Contrat';

  @override
  String declared(String name) {
    return '$name a déclaré';
  }

  @override
  String get subtotal => 'Sous-total';

  @override
  String get grandTotalLabel => 'Total général';

  @override
  String get exitContractTitle => 'Quitter le choix du contrat ?';

  @override
  String get exitContractContent => 'Voulez-vous vraiment revenir en arrière ?';

  @override
  String get tricks => 'Levées';

  @override
  String get hearts => 'Cœurs';

  @override
  String get queens => 'Dames';

  @override
  String get contractBarbu => 'Barbu';

  @override
  String get contractHearts => 'Les cœurs';

  @override
  String get contractTricks => 'Misère';

  @override
  String get contractQueens => 'Les dames';

  @override
  String get contractLastTwo => 'Les deux der';

  @override
  String get contractDomino => 'Ascenseur';

  @override
  String get contractTrumps => 'Atout';

  @override
  String get helpRules => 'Règles';

  @override
  String get helpGoodHands => 'Bonnes mains';

  @override
  String get helpBadHands => 'Mauvaises mains';

  @override
  String get helpTip => 'Conseil';

  @override
  String get helpWhenToCall => 'Quand déclarer';

  @override
  String get helpType1 => 'Type 1 — Profiter';

  @override
  String get helpType2 => 'Type 2 — Pas d\'autre choix';

  @override
  String get helpHeartsRules =>
      'L\'objectif est d\'éviter de ramasser des cœurs. Chaque cœur rapporte -2 points, à l\'exception de l\'As de Cœur qui coûte -6 points.\n\nIl est interdit d\'entamer/rejouer un cœur, sauf évidemment si votre main ne contient que des cœurs. En revanche, vous pouvez vous défausser librement de vos cœurs lorsque vous suivez à la couleur demandée.';

  @override
  String get helpHeartsGood =>
      'Longue couleur de cœurs avec de petites cartes (4, 2), ou une tenue jouable (ex. V74) avec de bonnes couleurs latérales. Avoir l\'As de Cœur est un avantage — on peut le placer sur les contreurs.';

  @override
  String get helpHeartsBad =>
      'Courte couleur de cœurs sans courte ailleurs (impossible de s\'en défausser). Couleurs latérales pleines de hautes cartes sans sorties.';

  @override
  String get helpHeartsTip =>
      'Si vous avez une main sûre pour Les Cœurs, déclarez-la sauf si vous avez une main parfaite pour Les Dames, Misère ou Atout (9+ levées). Les Cœurs est le contrat le plus facile à exploiter — il y a 15 cartes à points et les joueurs ont tendance à maximiser dès qu\'ils ont une tenue raisonnable.';

  @override
  String get helpLastTwoRules =>
      'L\'objectif est d\'éviter de remporter les deux derniers plis de la donne. L\'avant-dernier pli coûte -10 points, tandis que le dernier pli inflige une pénalité de -20 points.';

  @override
  String get helpLastTwoGood =>
      'Beaucoup d\'as/rois et de petites cartes. Longues couleurs jusqu\'au 2. La clé est les entrées — il en faut assez pour éliminer les couleurs dangereuses.';

  @override
  String get helpLastTwoBad =>
      'Longues couleurs sans as ni petites cartes. Aucun moyen concret de prendre la main et d\'éliminer les mauvaises couleurs.';

  @override
  String get helpLastTwoTip =>
      'Il est plus facile de trouver une main jouable pour les deux ders que pour le Barbu. Les deux derniers plis vont souvent ensemble. Les deux ders demande de la technique — ne le déclarez pas avec une main moyenne si vous ne savez pas bien le jouer.';

  @override
  String get helpTricksRules =>
      'L\'objectif est de remporter le moins de plis possible. Chaque pli que vous prenez vous coûte -2 points.';

  @override
  String get helpTricksType1 =>
      'Vous espérez 0–2 plis. Si vous estimez faire 0 pli, cela prime sur tout autre contrat. 1 pli : pas de main sûre pour les cœurs ou dames. 2 plis : main raisonnable mais rien de complètement verrouillé ailleurs.';

  @override
  String get helpTricksType2 =>
      'Une main qui ne peut tout simplement pas déclarer autre chose. Espère généralement 3 plis. Exemple : hautes cartes dans toutes les couleurs, aucun contrat négatif jouable.';

  @override
  String get helpTricksTip =>
      'Quand vous déclarez Misère et espérez 2 plis ou moins, surcontrez généralement tous les contres. Si vous espérez 3+ plis, surcontrez les contres faibles ou passez selon la force de la main et la position.';

  @override
  String get helpQueensRules =>
      'L\'objectif est d\'éviter de ramasser les dames. Chaque dame que vous prenez vous inflige une pénalité de 6 points.';

  @override
  String get helpQueensGood =>
      'Longues couleurs avec une petites cartes, surtout si cette couleur contient la dame. Ne jamais déclarer Les Dames si vous pensez en faire 2 — sauf si forcé.';

  @override
  String get helpQueensType1 =>
      '0 défaut : surcontrez tous les contres. Type 2 — forcé : 1–2 défauts, aucun autre contrat n\'est jouable.';

  @override
  String get helpQueensTip =>
      'Utilisez un système basé sur les défauts. Un \"défaut\" est une tenue susceptible de prendre une dame : (1) ADR à 3 cartes maximum ; (2) aucune carte sous le 5 ; (3) 5+ cartes dont la plus basse est un 4. 0–1 défaut : contrez tout le monde. 2 défauts : contrez seulement le donneur. 3+ défauts : passez.';

  @override
  String get helpBarbuRules =>
      'L\'objectif est d\'éviter de capturer le Roi de Cœur (le \"Barbu\"). Le joueur qui le prend subit une lourde pénalité de 20 points.\n\nComme pour les cœurs, il est interdit d\'entamer/rejouer un cœur, sauf évidemment si votre main ne contient que des cœurs. Vous pouvez cependant vous défausser librement de vos cœurs en suivant à la couleur.';

  @override
  String get helpBarbuGood =>
      'Avoir le Roi soi-même est un avantage — on peut le placer quand l\'occasion se présente. ~70% des déclarations de Barbu ont le Roi en main. Déclarez Les Cœurs en priorité si les deux sont sûres (ex. R5432 de cœur).';

  @override
  String get helpBarbuTip =>
      'N\'ayez pas peur de déclarer Barbu avec des mains douteuses si les alternatives ne sont pas meilleures. On s\'en sort ~60% du temps avec une main comme ♠V74 ♥RV6 ♦AV62 ♣R108. Corollaire : soyez conservateur avant de contrer le donneur au Barbu.';

  @override
  String get helpDominoRules =>
      'Le déclarant annonce une carte de départ (n\'importe quelle valeur et couleur, qu\'il la possède ou non). Chaque joueur doit ensuite, à son tour, jouer une carte de valeur adjacente (±1) dans la même couleur que la dernière carte posée. Si vous possédez une carte valide, vous devez obligatoirement la jouer — vous ne pouvez passer que si aucune carte de votre main ne convient. Le premier joueur à se défausser de toutes ses cartes remporte la manche. Barème : 1er : +45 pts, 2e : +20 pts, 3e : +5 pts, 4e : -5 pts.';

  @override
  String get helpDominoGood =>
      'La plus petite carte est un 5 ou plus, ou un seul 4 avec le reste à 5+. Mains à hautes cartes qui ne conviennent pas aux contrats négatifs. Les singletons bas peuvent aussi fonctionner si on peut les garder assez longtemps.';

  @override
  String get helpDominoTip =>
      'Déclarez depuis une carte que vous N\'AVEZ PAS — passer le premier tour vous donne un tour de contrôle supplémentaire. Exemple : avec ♠RV107 ♥AV ♦RV4 ♣V986, démarrez depuis la Dame (pas le Valet) pour passer le tour 1 et protéger vos contrôles.';

  @override
  String get helpTrumpsRules =>
      'L\'objectif est de remporter le maximum de plis. Chaque pli vous rapporte +5 points. Comme au bridge, la seule obligation est de fournir à la couleur demandée si vous le pouvez.';

  @override
  String get helpTrumpsWhenToCall =>
      'Réservez Atout aux mains sans autre choix rentable. C\'est le contrat le plus sûr à garder pour la fin — préservez-le le plus longtemps possible. Déclarer Atout juste pour marquer des points est perdant à long terme.';

  @override
  String get helpTrumpsTip =>
      'Jouez les couleurs latérales avant de toucher aux atouts, surtout avec 4+ cartes dans une couleur latérale. Cela maintient le contrôle et permet aux autres joueurs de couper vos perdantes. Quand vous choisissez entre des couleurs d\'atout de longueur égale, préférez celle sans l\'as.';

  @override
  String get noChange => 'Aucun changement';

  @override
  String get gameOver => 'Partie terminée !';

  @override
  String get finalRanking => 'Classement final';

  @override
  String get viewFullResults => 'Voir le tableau complet';

  @override
  String get backToHome => 'Retour à l\'accueil';

  @override
  String get seeResults => 'Voir les résultats finaux';

  @override
  String get showRulesTips => 'Voir les règles et conseils';

  @override
  String get north => 'Nord';

  @override
  String get south => 'Sud';

  @override
  String get east => 'Est';

  @override
  String get west => 'Ouest';

  @override
  String progressLabel(int played, int total) {
    return '$played / $total contrats joués';
  }

  @override
  String currentLeader(String name, int score) {
    return 'En tête : $name ($score)';
  }

  @override
  String contractsPlayed(int played, int total) {
    return '$played/$total contrats';
  }

  @override
  String get duplicateNames => 'Les noms des joueurs doivent être différents.';
}
