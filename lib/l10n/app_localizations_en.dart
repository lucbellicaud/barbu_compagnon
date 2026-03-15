// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Barbu Helper';

  @override
  String get resume => 'Resume game';

  @override
  String get newGame => 'New game';

  @override
  String get startNewGame => 'Start a new game';

  @override
  String gameInProgress(String players) {
    return 'Game in progress: $players';
  }

  @override
  String get abandonTitle => 'Abandon current game?';

  @override
  String get abandonContent =>
      'Starting a new game will delete the current game in progress.';

  @override
  String get cancel => 'Cancel';

  @override
  String get deleteAndStart => 'Delete & start new';

  @override
  String get enterPlayerNames => 'Enter Player Names';

  @override
  String get continueLabel => 'Continue';

  @override
  String get pleaseEnterAllNames => 'Please enter all player names.';

  @override
  String get gameOrder => 'Game Order';

  @override
  String get whoIsStarting => 'Who is starting?';

  @override
  String get selectPlayer => 'Select player';

  @override
  String get contractDeclarationOrder => 'Contract declaration order:';

  @override
  String get eachPlayerAllContracts =>
      'Each player declares all contracts in a row';

  @override
  String get changeDeclarer => 'Change declarer each round';

  @override
  String get next => 'Next';

  @override
  String get pleaseSelectStartingPlayer => 'Please select a starting player.';

  @override
  String get gameRules => 'Game Rules';

  @override
  String get mandatoryDoubles =>
      'Mandatory doubles per defender against declarer:';

  @override
  String get allowNoPlay => 'Allow \"no play\" when undoubled';

  @override
  String get shortGame => 'Short game (4 contracts per player)';

  @override
  String get shortGameTitle => 'Short game';

  @override
  String shortGameContent(Object coefficient) {
    return 'Each player declares 4 custom contracts: 1 positive contract and 3 negative contracts. Scores are automatically balanced so the total sum is zero.\n\nBalancing coefficient: ×$coefficient';
  }

  @override
  String get selectContracts => 'Select contracts';

  @override
  String get selectContractsTitle => 'Contract selection';

  @override
  String get selectContractsContent =>
      'Choose 1 positive contract and 3 negative contracts:';

  @override
  String get positiveContracts => 'Positive contracts (choose 1):';

  @override
  String get negativeContracts => 'Negative contracts (choose 3):';

  @override
  String get mustSelectOnePositive =>
      'You must select exactly 1 positive contract.';

  @override
  String balancingCoefficient(Object coefficient) {
    return 'Balancing coefficient: ×$coefficient';
  }

  @override
  String get coefficientExplanation => 'Balancing coefficient';

  @override
  String get coefficientHelp =>
      'This coefficient automatically multiplies positive contract scores to balance the game. It ensures that the total sum of the game is zero (or almost zero !).';

  @override
  String get mustSelectThreeNegative =>
      'You must select exactly 3 negative contracts.';

  @override
  String tooManyNegative(Object count) {
    return 'Too many negative contracts selected ($count/3)';
  }

  @override
  String tooManyPositive(Object count) {
    return 'Too many positive contracts selected ($count/1)';
  }

  @override
  String get noPlayTitle => 'No play';

  @override
  String get noPlayContent =>
      'If all players pass (no doubles), we can choose not to play the contract. The total penalty is split equally among the other players. Only applies to negative contracts.';

  @override
  String get noPlayAutoTitle => 'No doubles - No play';

  @override
  String get noPlayAutoContent =>
      'There were no doubles, automatic score according to \"no play\" rules.';

  @override
  String get playAnyway => 'Play anyway';

  @override
  String get ok => 'OK';

  @override
  String get trumpsBidding => 'Trumps bidding';

  @override
  String get trumpsBiddingContent =>
      'When no one doubles the declarer in Trumps, each defender announces how many tricks they expect to take. The declarer is assigned the remainder (13 - sum). The declarer can then accept (no play, scores as announced) or refuse (play happens, with bonuses/penalties based on the difference between announced and actual tricks).';

  @override
  String get startGame => 'Start Game';

  @override
  String get pickContract => 'Pick a Contract';

  @override
  String chooseContract(String name) {
    return '$name, choose your contract:';
  }

  @override
  String get biddingPhase => 'Bidding Phase';

  @override
  String get exitBiddingTitle => 'Exit bidding phase?';

  @override
  String get exitBiddingContent =>
      'Are you sure you want to go back to the contract picker?';

  @override
  String get yes => 'Yes';

  @override
  String get undo => 'Undo';

  @override
  String get pass => 'Pass';

  @override
  String get double => 'Double';

  @override
  String get redouble => 'Redouble';

  @override
  String get max => 'Max';

  @override
  String get barbuResult => 'Barbu Result';

  @override
  String get whoScoredBarbu => 'Who scored Barbu?';

  @override
  String get dominoResult => 'Domino Result';

  @override
  String get assignPlaces => 'Assign each place to a player:';

  @override
  String get assignUniquePlayers =>
      'Please assign a unique player to each place.';

  @override
  String get lastTwoResult => 'No Last Two Result';

  @override
  String get whoSecondLast => 'Who took the second to last trick?';

  @override
  String get whoLast => 'Who took the last trick?';

  @override
  String get pleaseSelectBothPlayers => 'Please select both players.';

  @override
  String countResult(String item) {
    return '$item Result';
  }

  @override
  String enterCount(String item) {
    return 'Enter number of $item for each player:';
  }

  @override
  String get aceOfHeartsWarning => '⚠ Ace of Hearts counts as 3';

  @override
  String totalMustBe(int total, String item) {
    return 'Total must be $total ($item)';
  }

  @override
  String get submit => 'Submit';

  @override
  String get trumpsBiddingTitle => 'Trumps — Bidding';

  @override
  String get trumpsDeclarerTitle => 'Trumps — Declarer';

  @override
  String get howManyTricks =>
      'How many tricks does each defender expect to take?';

  @override
  String remainingFor(String name, int count) {
    return 'Remaining for $name: $count';
  }

  @override
  String get announcements => 'Announcements:';

  @override
  String declarerYou(String name, int count) {
    return '$name (you): $count tricks';
  }

  @override
  String get accept => 'Accept';

  @override
  String get refusePlay => 'Refuse — play the hand';

  @override
  String get done => 'Done';

  @override
  String resultTitle(String name) {
    return 'Result: $name';
  }

  @override
  String get finalScores => 'Final scores for this contract:';

  @override
  String get grandTotal => 'Grand total:';

  @override
  String get viewDetails => 'View Details of Calculation';

  @override
  String get viewResultsTable => 'View Results Table';

  @override
  String get continueBtn => 'Continue';

  @override
  String get calculationDetails => 'Calculation Details';

  @override
  String get baseScores => 'Base contract scores:';

  @override
  String get trumpsBreakdown => 'Trumps bidding breakdown:';

  @override
  String get doublesRedoubles => 'Doubles/Redoubles:';

  @override
  String get finalScoresSection => 'Final scores:';

  @override
  String get noDoublesNone => 'None';

  @override
  String tricksLabel(int actual, int base) {
    return 'Tricks: $actual × 5 = $base pts';
  }

  @override
  String bidAdjustment(int actual, int ann, String bonus) {
    return 'Bid adjustment: ($actual − $ann) × 5 = $bonus pts';
  }

  @override
  String totalLine(int base, String bonus, int total) {
    return 'Total: $base $bonus = $total pts';
  }

  @override
  String get resultsTable => 'Results Table';

  @override
  String get contract => 'Contract';

  @override
  String declared(String name) {
    return '$name declared';
  }

  @override
  String get subtotal => 'Subtotal';

  @override
  String get grandTotalLabel => 'Grand Total';

  @override
  String get exitContractTitle => 'Exit contract picker?';

  @override
  String get exitContractContent => 'Are you sure you want to go back?';

  @override
  String get tricks => 'Tricks';

  @override
  String get hearts => 'Hearts';

  @override
  String get queens => 'Queens';

  @override
  String get contractBarbu => 'Barbu';

  @override
  String get contractHearts => 'No Hearts';

  @override
  String get contractTricks => 'Misere';

  @override
  String get contractQueens => 'No Queens';

  @override
  String get contractLastTwo => 'No Last 2';

  @override
  String get contractDomino => 'Dominoes';

  @override
  String get contractTrumps => 'Trumps';

  @override
  String get helpRules => 'Rules';

  @override
  String get helpGoodHands => 'Good hands';

  @override
  String get helpBadHands => 'Bad hands';

  @override
  String get helpTip => 'Tip';

  @override
  String get helpWhenToCall => 'When to call';

  @override
  String get helpType1 => 'Type 1 — Profiteering';

  @override
  String get helpType2 => 'Type 2 — No other option';

  @override
  String get helpHeartsRules =>
      'Avoid taking hearts. Each heart is -2 pts, except the Ace of Hearts which is -6 pts.\n\nForbidden to lead a heart unless you have no other suit to play. You may freely discard hearts when following suit.';

  @override
  String get helpHeartsGood =>
      'Long hearts with low cards (4, 2), or a playable heart holding (e.g. J74) with good side suits. Having the Ace of Hearts is a bonus — you can target doublers with it.';

  @override
  String get helpHeartsBad =>
      'Short hearts without shortness elsewhere (you can\'t discard them). Side suits full of high cards with no exit cards.';

  @override
  String get helpHeartsTip =>
      'If you have a safe hand for No Hearts, call it unless you have a perfect hand for No Queens, Misere, or Trumps (9+ tricks). No Hearts profiteering is the easiest in the game — there are 15 point cards out there and players tend to max hearts whenever they have a reasonable holding.';

  @override
  String get helpLastTwoRules =>
      'Avoid taking the last two tricks. Second-to-last trick: -10 pts. Last trick: -20 pts.';

  @override
  String get helpLastTwoGood =>
      'Lots of aces/kings and deuces. Long suits to the 2. The key is entries — you need enough to clear dangerous suits.';

  @override
  String get helpLastTwoBad =>
      'Long suits without aces or low cards. No concrete way to gain the lead and clear bad suits.';

  @override
  String get helpLastTwoTip =>
      'It\'s easier to find a playable No Last Two hand than a Barbu hand. The last two tricks usually go together to one person. No Last Two requires skill — don\'t call it unless you know how to play it well.';

  @override
  String get helpTricksRules => 'Avoid taking tricks. Each trick is -2 pts.';

  @override
  String get helpTricksType1 =>
      'You expect 0–2 tricks. 0 tricks takes precedence over any other call. 1 trick: no safe hand for hearts or queens. 2 tricks: reasonable hand but no lock elsewhere.';

  @override
  String get helpTricksType2 =>
      'A hand that simply can\'t call other games. Usually expects 3 tricks. Example: high cards in every suit with no safe negative game available.';

  @override
  String get helpTricksTip =>
      'When you call Misere and expect 2 or fewer tricks, generally redouble all doubles. When you expect 3+ tricks, redouble weak-sounding doubles or pass depending on hand strength and position.';

  @override
  String get helpQueensRules => 'Avoid taking queens. Each queen is -6 pts.';

  @override
  String get helpQueensGood =>
      'Long suits with a low card, especially if that suit contains the queen. Never call queens when you expect 2 queens — unless forced.';

  @override
  String get helpQueensType1 =>
      '0 flaws: redouble any doubles. Type 2 — forced: 1–2 flaws, no other game is playable.';

  @override
  String get helpQueensTip =>
      'Use a flaw-based system. A \"flaw\" is a holding likely to take a queen: (1) AKQ to at most 3 cards; (2) no card below a 5; (3) 5+ cards with lowest being a 4. 0–1 flaw: double everyone. 2 flaws: double dealer only. 3+ flaws: pass.';

  @override
  String get helpBarbuRules =>
      'Avoid taking the King of Hearts. Whoever takes it loses -20 pts.\n\nForbidden to lead a heart unless you have no other suit to play. You may freely discard hearts when following suit.';

  @override
  String get helpBarbuGood =>
      'Having the King yourself is an advantage — you can drop it when you get the chance. ~70% of Barbu calls have the King in hand. Call No Hearts first if both are safe (e.g. K5432 of hearts).';

  @override
  String get helpBarbuTip =>
      'Don\'t be afraid to call Barbu with questionable hands if alternatives aren\'t great. You survive ~60% of the time with a hand like ♠J74 ♥KJ6 ♦AJ62 ♣KT8. Corollary: be conservative about doubling dealer on Barbu.';

  @override
  String get helpDominoRules =>
      'The declarer announces a starting card (any rank and suit — they do not need to hold it). Each player in turn must play a card adjacent in rank (±1) in the same suit as the last card played. Playing is mandatory if you hold a valid card — you may only pass if you have none. A player who plays their last card is out. Scores: 1st out: +45, 2nd: +20, 3rd: +5, 4th: -5.';

  @override
  String get helpDominoGood =>
      'Lowest card is a 5 or higher, or one 4 with the rest 5+. High-card hands that aren\'t good for negative games. Singleton low cards can also work if you can hold them long enough.';

  @override
  String get helpDominoTip =>
      'Call from a card you do NOT have — passing the first round gives you one extra round of control. Example: with ♠KJT7 ♥AJ ♦KJ4 ♣J986, start from the Queen (not the Jack) to pass round 1 and protect your controls.';

  @override
  String get helpTrumpsRules =>
      'Take as many tricks as possible. Each trick is +5 pts. As in bridge, the only rule is to follow suit.';

  @override
  String get helpTrumpsWhenToCall =>
      'Use Trumps for hands with no other profitable choice. It\'s the safest game to leave till the end — preserve it as long as possible. Calling Trumps just to get points is a net loser long-term.';

  @override
  String get helpTrumpsTip =>
      'Lead out side suits before touching trumps, especially with 4+ cards in a side suit. This keeps control and lets other players ruff your losers. When choosing between trump suits of equal length, prefer the suit without the ace.';

  @override
  String get noChange => 'No change';

  @override
  String get gameOver => 'Game Over!';

  @override
  String get finalRanking => 'Final Ranking';

  @override
  String get viewFullResults => 'View full results';

  @override
  String get backToHome => 'Back to home';

  @override
  String get seeResults => 'See final results';

  @override
  String get showRulesTips => 'Show rules & tips';

  @override
  String get north => 'North';

  @override
  String get south => 'South';

  @override
  String get east => 'East';

  @override
  String get west => 'West';

  @override
  String progressLabel(int played, int total) {
    return '$played / $total contracts played';
  }

  @override
  String currentLeader(String name, int score) {
    return 'Leading: $name ($score)';
  }

  @override
  String contractsPlayed(int played, int total) {
    return '$played/$total contracts';
  }

  @override
  String get duplicateNames => 'Player names must be unique.';
}
