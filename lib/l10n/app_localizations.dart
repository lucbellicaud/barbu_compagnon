import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Barbu Helper'**
  String get appTitle;

  /// No description provided for @resume.
  ///
  /// In en, this message translates to:
  /// **'Resume game'**
  String get resume;

  /// No description provided for @newGame.
  ///
  /// In en, this message translates to:
  /// **'New game'**
  String get newGame;

  /// No description provided for @startNewGame.
  ///
  /// In en, this message translates to:
  /// **'Start a new game'**
  String get startNewGame;

  /// No description provided for @gameInProgress.
  ///
  /// In en, this message translates to:
  /// **'Game in progress: {players}'**
  String gameInProgress(String players);

  /// No description provided for @abandonTitle.
  ///
  /// In en, this message translates to:
  /// **'Abandon current game?'**
  String get abandonTitle;

  /// No description provided for @abandonContent.
  ///
  /// In en, this message translates to:
  /// **'Starting a new game will delete the current game in progress.'**
  String get abandonContent;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @deleteAndStart.
  ///
  /// In en, this message translates to:
  /// **'Delete & start new'**
  String get deleteAndStart;

  /// No description provided for @enterPlayerNames.
  ///
  /// In en, this message translates to:
  /// **'Enter Player Names'**
  String get enterPlayerNames;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @pleaseEnterAllNames.
  ///
  /// In en, this message translates to:
  /// **'Please enter all player names.'**
  String get pleaseEnterAllNames;

  /// No description provided for @gameOrder.
  ///
  /// In en, this message translates to:
  /// **'Game Order'**
  String get gameOrder;

  /// No description provided for @whoIsStarting.
  ///
  /// In en, this message translates to:
  /// **'Who is starting?'**
  String get whoIsStarting;

  /// No description provided for @selectPlayer.
  ///
  /// In en, this message translates to:
  /// **'Select player'**
  String get selectPlayer;

  /// No description provided for @contractDeclarationOrder.
  ///
  /// In en, this message translates to:
  /// **'Contract declaration order:'**
  String get contractDeclarationOrder;

  /// No description provided for @eachPlayerAllContracts.
  ///
  /// In en, this message translates to:
  /// **'Each player declares all contracts in a row'**
  String get eachPlayerAllContracts;

  /// No description provided for @changeDeclarer.
  ///
  /// In en, this message translates to:
  /// **'Change declarer each round'**
  String get changeDeclarer;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @pleaseSelectStartingPlayer.
  ///
  /// In en, this message translates to:
  /// **'Please select a starting player.'**
  String get pleaseSelectStartingPlayer;

  /// No description provided for @gameRules.
  ///
  /// In en, this message translates to:
  /// **'Game Rules'**
  String get gameRules;

  /// No description provided for @mandatoryDoubles.
  ///
  /// In en, this message translates to:
  /// **'Mandatory doubles per defender against declarer:'**
  String get mandatoryDoubles;

  /// No description provided for @allowNoPlay.
  ///
  /// In en, this message translates to:
  /// **'Allow \"no play\" when undoubled'**
  String get allowNoPlay;

  /// No description provided for @shortGame.
  ///
  /// In en, this message translates to:
  /// **'Short game (4 contracts per player)'**
  String get shortGame;

  /// No description provided for @shortGameTitle.
  ///
  /// In en, this message translates to:
  /// **'Short game'**
  String get shortGameTitle;

  /// No description provided for @shortGameContent.
  ///
  /// In en, this message translates to:
  /// **'Each player declares 4 custom contracts: 1 positive contract and 3 negative contracts. Scores are automatically balanced so the total sum is zero.\n\nBalancing coefficient: ×{coefficient}'**
  String shortGameContent(Object coefficient);

  /// No description provided for @selectContracts.
  ///
  /// In en, this message translates to:
  /// **'Select contracts'**
  String get selectContracts;

  /// No description provided for @selectContractsTitle.
  ///
  /// In en, this message translates to:
  /// **'Contract selection'**
  String get selectContractsTitle;

  /// No description provided for @selectContractsContent.
  ///
  /// In en, this message translates to:
  /// **'Choose 1 positive contract and 3 negative contracts:'**
  String get selectContractsContent;

  /// No description provided for @positiveContracts.
  ///
  /// In en, this message translates to:
  /// **'Positive contracts (choose 1):'**
  String get positiveContracts;

  /// No description provided for @negativeContracts.
  ///
  /// In en, this message translates to:
  /// **'Negative contracts (choose 3):'**
  String get negativeContracts;

  /// No description provided for @mustSelectOnePositive.
  ///
  /// In en, this message translates to:
  /// **'You must select exactly 1 positive contract.'**
  String get mustSelectOnePositive;

  /// No description provided for @balancingCoefficient.
  ///
  /// In en, this message translates to:
  /// **'Balancing coefficient: ×{coefficient}'**
  String balancingCoefficient(Object coefficient);

  /// No description provided for @coefficientExplanation.
  ///
  /// In en, this message translates to:
  /// **'Balancing coefficient'**
  String get coefficientExplanation;

  /// No description provided for @coefficientHelp.
  ///
  /// In en, this message translates to:
  /// **'This coefficient automatically multiplies positive contract scores to balance the game. It ensures that the total sum of the game is zero (or almost zero !).'**
  String get coefficientHelp;

  /// No description provided for @mustSelectThreeNegative.
  ///
  /// In en, this message translates to:
  /// **'You must select exactly 3 negative contracts.'**
  String get mustSelectThreeNegative;

  /// No description provided for @tooManyNegative.
  ///
  /// In en, this message translates to:
  /// **'Too many negative contracts selected ({count}/3)'**
  String tooManyNegative(Object count);

  /// No description provided for @tooManyPositive.
  ///
  /// In en, this message translates to:
  /// **'Too many positive contracts selected ({count}/1)'**
  String tooManyPositive(Object count);

  /// No description provided for @noPlayTitle.
  ///
  /// In en, this message translates to:
  /// **'No play'**
  String get noPlayTitle;

  /// No description provided for @noPlayContent.
  ///
  /// In en, this message translates to:
  /// **'If all players pass (no doubles), we can choose not to play the contract. The total penalty is split equally among the other players. Only applies to negative contracts.'**
  String get noPlayContent;

  /// No description provided for @noPlayAutoTitle.
  ///
  /// In en, this message translates to:
  /// **'No doubles - No play'**
  String get noPlayAutoTitle;

  /// No description provided for @noPlayAutoContent.
  ///
  /// In en, this message translates to:
  /// **'There were no doubles, automatic score according to \"no play\" rules.'**
  String get noPlayAutoContent;

  /// No description provided for @playAnyway.
  ///
  /// In en, this message translates to:
  /// **'Play anyway'**
  String get playAnyway;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @trumpsBidding.
  ///
  /// In en, this message translates to:
  /// **'Trumps bidding'**
  String get trumpsBidding;

  /// No description provided for @trumpsBiddingContent.
  ///
  /// In en, this message translates to:
  /// **'When no one doubles the declarer in Trumps, each defender announces how many tricks they expect to take. The declarer is assigned the remainder (13 - sum). The declarer can then accept (no play, scores as announced) or refuse (play happens, with bonuses/penalties based on the difference between announced and actual tricks).'**
  String get trumpsBiddingContent;

  /// No description provided for @startGame.
  ///
  /// In en, this message translates to:
  /// **'Start Game'**
  String get startGame;

  /// No description provided for @pickContract.
  ///
  /// In en, this message translates to:
  /// **'Pick a Contract'**
  String get pickContract;

  /// No description provided for @chooseContract.
  ///
  /// In en, this message translates to:
  /// **'{name}, choose your contract:'**
  String chooseContract(String name);

  /// No description provided for @biddingPhase.
  ///
  /// In en, this message translates to:
  /// **'Bidding Phase'**
  String get biddingPhase;

  /// No description provided for @exitBiddingTitle.
  ///
  /// In en, this message translates to:
  /// **'Exit bidding phase?'**
  String get exitBiddingTitle;

  /// No description provided for @exitBiddingContent.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to go back to the contract picker?'**
  String get exitBiddingContent;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @pass.
  ///
  /// In en, this message translates to:
  /// **'Pass'**
  String get pass;

  /// No description provided for @double.
  ///
  /// In en, this message translates to:
  /// **'Double'**
  String get double;

  /// No description provided for @redouble.
  ///
  /// In en, this message translates to:
  /// **'Redouble'**
  String get redouble;

  /// No description provided for @max.
  ///
  /// In en, this message translates to:
  /// **'Max'**
  String get max;

  /// No description provided for @barbuResult.
  ///
  /// In en, this message translates to:
  /// **'Barbu Result'**
  String get barbuResult;

  /// No description provided for @whoScoredBarbu.
  ///
  /// In en, this message translates to:
  /// **'Who scored Barbu?'**
  String get whoScoredBarbu;

  /// No description provided for @dominoResult.
  ///
  /// In en, this message translates to:
  /// **'Domino Result'**
  String get dominoResult;

  /// No description provided for @assignPlaces.
  ///
  /// In en, this message translates to:
  /// **'Assign each place to a player:'**
  String get assignPlaces;

  /// No description provided for @assignUniquePlayers.
  ///
  /// In en, this message translates to:
  /// **'Please assign a unique player to each place.'**
  String get assignUniquePlayers;

  /// No description provided for @lastTwoResult.
  ///
  /// In en, this message translates to:
  /// **'No Last Two Result'**
  String get lastTwoResult;

  /// No description provided for @whoSecondLast.
  ///
  /// In en, this message translates to:
  /// **'Who took the second to last trick?'**
  String get whoSecondLast;

  /// No description provided for @whoLast.
  ///
  /// In en, this message translates to:
  /// **'Who took the last trick?'**
  String get whoLast;

  /// No description provided for @pleaseSelectBothPlayers.
  ///
  /// In en, this message translates to:
  /// **'Please select both players.'**
  String get pleaseSelectBothPlayers;

  /// No description provided for @countResult.
  ///
  /// In en, this message translates to:
  /// **'{item} Result'**
  String countResult(String item);

  /// No description provided for @enterCount.
  ///
  /// In en, this message translates to:
  /// **'Enter number of {item} for each player:'**
  String enterCount(String item);

  /// No description provided for @aceOfHeartsWarning.
  ///
  /// In en, this message translates to:
  /// **'⚠ Ace of Hearts counts as 3'**
  String get aceOfHeartsWarning;

  /// No description provided for @totalMustBe.
  ///
  /// In en, this message translates to:
  /// **'Total must be {total} ({item})'**
  String totalMustBe(int total, String item);

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @trumpsBiddingTitle.
  ///
  /// In en, this message translates to:
  /// **'Trumps — Bidding'**
  String get trumpsBiddingTitle;

  /// No description provided for @trumpsDeclarerTitle.
  ///
  /// In en, this message translates to:
  /// **'Trumps — Declarer'**
  String get trumpsDeclarerTitle;

  /// No description provided for @howManyTricks.
  ///
  /// In en, this message translates to:
  /// **'How many tricks does each defender expect to take?'**
  String get howManyTricks;

  /// No description provided for @remainingFor.
  ///
  /// In en, this message translates to:
  /// **'Remaining for {name}: {count}'**
  String remainingFor(String name, int count);

  /// No description provided for @announcements.
  ///
  /// In en, this message translates to:
  /// **'Announcements:'**
  String get announcements;

  /// No description provided for @declarerYou.
  ///
  /// In en, this message translates to:
  /// **'{name} (you): {count} tricks'**
  String declarerYou(String name, int count);

  /// No description provided for @accept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get accept;

  /// No description provided for @refusePlay.
  ///
  /// In en, this message translates to:
  /// **'Refuse — play the hand'**
  String get refusePlay;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @resultTitle.
  ///
  /// In en, this message translates to:
  /// **'Result: {name}'**
  String resultTitle(String name);

  /// No description provided for @finalScores.
  ///
  /// In en, this message translates to:
  /// **'Final scores for this contract:'**
  String get finalScores;

  /// No description provided for @grandTotal.
  ///
  /// In en, this message translates to:
  /// **'Grand total:'**
  String get grandTotal;

  /// No description provided for @viewDetails.
  ///
  /// In en, this message translates to:
  /// **'View Details of Calculation'**
  String get viewDetails;

  /// No description provided for @viewResultsTable.
  ///
  /// In en, this message translates to:
  /// **'View Results Table'**
  String get viewResultsTable;

  /// No description provided for @continueBtn.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueBtn;

  /// No description provided for @calculationDetails.
  ///
  /// In en, this message translates to:
  /// **'Calculation Details'**
  String get calculationDetails;

  /// No description provided for @baseScores.
  ///
  /// In en, this message translates to:
  /// **'Base contract scores:'**
  String get baseScores;

  /// No description provided for @trumpsBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Trumps bidding breakdown:'**
  String get trumpsBreakdown;

  /// No description provided for @doublesRedoubles.
  ///
  /// In en, this message translates to:
  /// **'Doubles/Redoubles:'**
  String get doublesRedoubles;

  /// No description provided for @finalScoresSection.
  ///
  /// In en, this message translates to:
  /// **'Final scores:'**
  String get finalScoresSection;

  /// No description provided for @noDoublesNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get noDoublesNone;

  /// No description provided for @tricksLabel.
  ///
  /// In en, this message translates to:
  /// **'Tricks: {actual} × 5 = {base} pts'**
  String tricksLabel(int actual, int base);

  /// No description provided for @bidAdjustment.
  ///
  /// In en, this message translates to:
  /// **'Bid adjustment: ({actual} − {ann}) × 5 = {bonus} pts'**
  String bidAdjustment(int actual, int ann, String bonus);

  /// No description provided for @totalLine.
  ///
  /// In en, this message translates to:
  /// **'Total: {base} {bonus} = {total} pts'**
  String totalLine(int base, String bonus, int total);

  /// No description provided for @resultsTable.
  ///
  /// In en, this message translates to:
  /// **'Results Table'**
  String get resultsTable;

  /// No description provided for @contract.
  ///
  /// In en, this message translates to:
  /// **'Contract'**
  String get contract;

  /// No description provided for @declared.
  ///
  /// In en, this message translates to:
  /// **'{name} declared'**
  String declared(String name);

  /// No description provided for @subtotal.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get subtotal;

  /// No description provided for @grandTotalLabel.
  ///
  /// In en, this message translates to:
  /// **'Grand Total'**
  String get grandTotalLabel;

  /// No description provided for @exitContractTitle.
  ///
  /// In en, this message translates to:
  /// **'Exit contract picker?'**
  String get exitContractTitle;

  /// No description provided for @exitContractContent.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to go back?'**
  String get exitContractContent;

  /// No description provided for @tricks.
  ///
  /// In en, this message translates to:
  /// **'Tricks'**
  String get tricks;

  /// No description provided for @hearts.
  ///
  /// In en, this message translates to:
  /// **'Hearts'**
  String get hearts;

  /// No description provided for @queens.
  ///
  /// In en, this message translates to:
  /// **'Queens'**
  String get queens;

  /// No description provided for @contractBarbu.
  ///
  /// In en, this message translates to:
  /// **'Barbu'**
  String get contractBarbu;

  /// No description provided for @contractHearts.
  ///
  /// In en, this message translates to:
  /// **'No Hearts'**
  String get contractHearts;

  /// No description provided for @contractTricks.
  ///
  /// In en, this message translates to:
  /// **'Misere'**
  String get contractTricks;

  /// No description provided for @contractQueens.
  ///
  /// In en, this message translates to:
  /// **'No Queens'**
  String get contractQueens;

  /// No description provided for @contractLastTwo.
  ///
  /// In en, this message translates to:
  /// **'No Last 2'**
  String get contractLastTwo;

  /// No description provided for @contractDomino.
  ///
  /// In en, this message translates to:
  /// **'Dominoes'**
  String get contractDomino;

  /// No description provided for @contractTrumps.
  ///
  /// In en, this message translates to:
  /// **'Trumps'**
  String get contractTrumps;

  /// No description provided for @helpRules.
  ///
  /// In en, this message translates to:
  /// **'Rules'**
  String get helpRules;

  /// No description provided for @helpGoodHands.
  ///
  /// In en, this message translates to:
  /// **'Good hands'**
  String get helpGoodHands;

  /// No description provided for @helpBadHands.
  ///
  /// In en, this message translates to:
  /// **'Bad hands'**
  String get helpBadHands;

  /// No description provided for @helpTip.
  ///
  /// In en, this message translates to:
  /// **'Tip'**
  String get helpTip;

  /// No description provided for @helpWhenToCall.
  ///
  /// In en, this message translates to:
  /// **'When to call'**
  String get helpWhenToCall;

  /// No description provided for @helpType1.
  ///
  /// In en, this message translates to:
  /// **'Type 1 — Profiteering'**
  String get helpType1;

  /// No description provided for @helpType2.
  ///
  /// In en, this message translates to:
  /// **'Type 2 — No other option'**
  String get helpType2;

  /// No description provided for @helpHeartsRules.
  ///
  /// In en, this message translates to:
  /// **'Avoid taking hearts. Each heart is -2 pts, except the Ace of Hearts which is -6 pts.\n\nForbidden to lead a heart unless you have no other suit to play. You may freely discard hearts when following suit.'**
  String get helpHeartsRules;

  /// No description provided for @helpHeartsGood.
  ///
  /// In en, this message translates to:
  /// **'Long hearts with low cards (4, 2), or a playable heart holding (e.g. J74) with good side suits. Having the Ace of Hearts is a bonus — you can target doublers with it.'**
  String get helpHeartsGood;

  /// No description provided for @helpHeartsBad.
  ///
  /// In en, this message translates to:
  /// **'Short hearts without shortness elsewhere (you can\'t discard them). Side suits full of high cards with no exit cards.'**
  String get helpHeartsBad;

  /// No description provided for @helpHeartsTip.
  ///
  /// In en, this message translates to:
  /// **'If you have a safe hand for No Hearts, call it unless you have a perfect hand for No Queens, Misere, or Trumps (9+ tricks). No Hearts profiteering is the easiest in the game — there are 15 point cards out there and players tend to max hearts whenever they have a reasonable holding.'**
  String get helpHeartsTip;

  /// No description provided for @helpLastTwoRules.
  ///
  /// In en, this message translates to:
  /// **'Avoid taking the last two tricks. Second-to-last trick: -10 pts. Last trick: -20 pts.'**
  String get helpLastTwoRules;

  /// No description provided for @helpLastTwoGood.
  ///
  /// In en, this message translates to:
  /// **'Lots of aces/kings and deuces. Long suits to the 2. The key is entries — you need enough to clear dangerous suits.'**
  String get helpLastTwoGood;

  /// No description provided for @helpLastTwoBad.
  ///
  /// In en, this message translates to:
  /// **'Long suits without aces or low cards. No concrete way to gain the lead and clear bad suits.'**
  String get helpLastTwoBad;

  /// No description provided for @helpLastTwoTip.
  ///
  /// In en, this message translates to:
  /// **'It\'s easier to find a playable No Last Two hand than a Barbu hand. The last two tricks usually go together to one person. No Last Two requires skill — don\'t call it unless you know how to play it well.'**
  String get helpLastTwoTip;

  /// No description provided for @helpTricksRules.
  ///
  /// In en, this message translates to:
  /// **'Avoid taking tricks. Each trick is -2 pts.'**
  String get helpTricksRules;

  /// No description provided for @helpTricksType1.
  ///
  /// In en, this message translates to:
  /// **'You expect 0–2 tricks. 0 tricks takes precedence over any other call. 1 trick: no safe hand for hearts or queens. 2 tricks: reasonable hand but no lock elsewhere.'**
  String get helpTricksType1;

  /// No description provided for @helpTricksType2.
  ///
  /// In en, this message translates to:
  /// **'A hand that simply can\'t call other games. Usually expects 3 tricks. Example: high cards in every suit with no safe negative game available.'**
  String get helpTricksType2;

  /// No description provided for @helpTricksTip.
  ///
  /// In en, this message translates to:
  /// **'When you call Misere and expect 2 or fewer tricks, generally redouble all doubles. When you expect 3+ tricks, redouble weak-sounding doubles or pass depending on hand strength and position.'**
  String get helpTricksTip;

  /// No description provided for @helpQueensRules.
  ///
  /// In en, this message translates to:
  /// **'Avoid taking queens. Each queen is -6 pts.'**
  String get helpQueensRules;

  /// No description provided for @helpQueensGood.
  ///
  /// In en, this message translates to:
  /// **'Long suits with a low card, especially if that suit contains the queen. Never call queens when you expect 2 queens — unless forced.'**
  String get helpQueensGood;

  /// No description provided for @helpQueensType1.
  ///
  /// In en, this message translates to:
  /// **'0 flaws: redouble any doubles. Type 2 — forced: 1–2 flaws, no other game is playable.'**
  String get helpQueensType1;

  /// No description provided for @helpQueensTip.
  ///
  /// In en, this message translates to:
  /// **'Use a flaw-based system. A \"flaw\" is a holding likely to take a queen: (1) AKQ to at most 3 cards; (2) no card below a 5; (3) 5+ cards with lowest being a 4. 0–1 flaw: double everyone. 2 flaws: double dealer only. 3+ flaws: pass.'**
  String get helpQueensTip;

  /// No description provided for @helpBarbuRules.
  ///
  /// In en, this message translates to:
  /// **'Avoid taking the King of Hearts. Whoever takes it loses -20 pts.\n\nForbidden to lead a heart unless you have no other suit to play. You may freely discard hearts when following suit.'**
  String get helpBarbuRules;

  /// No description provided for @helpBarbuGood.
  ///
  /// In en, this message translates to:
  /// **'Having the King yourself is an advantage — you can drop it when you get the chance. ~70% of Barbu calls have the King in hand. Call No Hearts first if both are safe (e.g. K5432 of hearts).'**
  String get helpBarbuGood;

  /// No description provided for @helpBarbuTip.
  ///
  /// In en, this message translates to:
  /// **'Don\'t be afraid to call Barbu with questionable hands if alternatives aren\'t great. You survive ~60% of the time with a hand like ♠J74 ♥KJ6 ♦AJ62 ♣KT8. Corollary: be conservative about doubling dealer on Barbu.'**
  String get helpBarbuTip;

  /// No description provided for @helpDominoRules.
  ///
  /// In en, this message translates to:
  /// **'The declarer announces a starting card (any rank and suit — they do not need to hold it). Each player in turn must play a card adjacent in rank (±1) in the same suit as the last card played. Playing is mandatory if you hold a valid card — you may only pass if you have none. A player who plays their last card is out. Scores: 1st out: +45, 2nd: +20, 3rd: +5, 4th: -5.'**
  String get helpDominoRules;

  /// No description provided for @helpDominoGood.
  ///
  /// In en, this message translates to:
  /// **'Lowest card is a 5 or higher, or one 4 with the rest 5+. High-card hands that aren\'t good for negative games. Singleton low cards can also work if you can hold them long enough.'**
  String get helpDominoGood;

  /// No description provided for @helpDominoTip.
  ///
  /// In en, this message translates to:
  /// **'Call from a card you do NOT have — passing the first round gives you one extra round of control. Example: with ♠KJT7 ♥AJ ♦KJ4 ♣J986, start from the Queen (not the Jack) to pass round 1 and protect your controls.'**
  String get helpDominoTip;

  /// No description provided for @helpTrumpsRules.
  ///
  /// In en, this message translates to:
  /// **'Take as many tricks as possible. Each trick is +5 pts. As in bridge, the only rule is to follow suit.'**
  String get helpTrumpsRules;

  /// No description provided for @helpTrumpsWhenToCall.
  ///
  /// In en, this message translates to:
  /// **'Use Trumps for hands with no other profitable choice. It\'s the safest game to leave till the end — preserve it as long as possible. Calling Trumps just to get points is a net loser long-term.'**
  String get helpTrumpsWhenToCall;

  /// No description provided for @helpTrumpsTip.
  ///
  /// In en, this message translates to:
  /// **'Lead out side suits before touching trumps, especially with 4+ cards in a side suit. This keeps control and lets other players ruff your losers. When choosing between trump suits of equal length, prefer the suit without the ace.'**
  String get helpTrumpsTip;

  /// No description provided for @noChange.
  ///
  /// In en, this message translates to:
  /// **'No change'**
  String get noChange;

  /// No description provided for @gameOver.
  ///
  /// In en, this message translates to:
  /// **'Game Over!'**
  String get gameOver;

  /// No description provided for @finalRanking.
  ///
  /// In en, this message translates to:
  /// **'Final Ranking'**
  String get finalRanking;

  /// No description provided for @viewFullResults.
  ///
  /// In en, this message translates to:
  /// **'View full results'**
  String get viewFullResults;

  /// No description provided for @backToHome.
  ///
  /// In en, this message translates to:
  /// **'Back to home'**
  String get backToHome;

  /// No description provided for @seeResults.
  ///
  /// In en, this message translates to:
  /// **'See final results'**
  String get seeResults;

  /// No description provided for @showRulesTips.
  ///
  /// In en, this message translates to:
  /// **'Show rules & tips'**
  String get showRulesTips;

  /// No description provided for @north.
  ///
  /// In en, this message translates to:
  /// **'North'**
  String get north;

  /// No description provided for @south.
  ///
  /// In en, this message translates to:
  /// **'South'**
  String get south;

  /// No description provided for @east.
  ///
  /// In en, this message translates to:
  /// **'East'**
  String get east;

  /// No description provided for @west.
  ///
  /// In en, this message translates to:
  /// **'West'**
  String get west;

  /// No description provided for @progressLabel.
  ///
  /// In en, this message translates to:
  /// **'{played} / {total} contracts played'**
  String progressLabel(int played, int total);

  /// No description provided for @currentLeader.
  ///
  /// In en, this message translates to:
  /// **'Leading: {name} ({score})'**
  String currentLeader(String name, int score);

  /// No description provided for @contractsPlayed.
  ///
  /// In en, this message translates to:
  /// **'{played}/{total} contracts'**
  String contractsPlayed(int played, int total);

  /// No description provided for @duplicateNames.
  ///
  /// In en, this message translates to:
  /// **'Player names must be unique.'**
  String get duplicateNames;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
