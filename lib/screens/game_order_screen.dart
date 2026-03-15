import 'package:flutter/material.dart';
import 'package:barbu_compagnon/l10n/app_localizations.dart';
import 'pick_contract_screen.dart';
import 'contract_selection_screen.dart';
import '../models/game_session.dart';
import '../models/type_of_game.dart';
import '../widgets/slide_fade_route.dart';

class GameOrderScreen extends StatefulWidget {
  final List<String> playerNames;
  const GameOrderScreen({super.key, required this.playerNames});

  @override
  State<GameOrderScreen> createState() => _GameOrderScreenState();
}

class _GameOrderScreenState extends State<GameOrderScreen> {
  String? startingPlayer;
  String orderType = 'one_player_all';

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l.gameOrder)),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l.whoIsStarting, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            DropdownButton<String>(
              value: startingPlayer,
              hint: Text(l.selectPlayer),
              isExpanded: true,
              items: widget.playerNames.map((name) => DropdownMenuItem(value: name, child: Text(name))).toList(),
              onChanged: (value) => setState(() => startingPlayer = value),
            ),
            const SizedBox(height: 32),
            Text(l.contractDeclarationOrder, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            RadioListTile<String>(
              value: 'one_player_all',
              groupValue: orderType,
              title: Text(l.eachPlayerAllContracts),
              onChanged: (value) => setState(() => orderType = value!),
            ),
            RadioListTile<String>(
              value: 'change_each_round',
              groupValue: orderType,
              title: Text(l.changeDeclarer),
              onChanged: (value) => setState(() => orderType = value!),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                if (startingPlayer == null) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.pleaseSelectStartingPlayer)));
                  return;
                }
                Navigator.push(context, slideFadeRoute(GameRulesScreen(
                    playerNames: widget.playerNames,
                    startingPlayer: startingPlayer!,
                    orderType: orderType,
                )));
              },
              child: Text(l.next),
            ),
          ],
        ),
      ),
    );
  }
}

class GameRulesScreen extends StatefulWidget {
  final List<String> playerNames;
  final String startingPlayer;
  final String orderType;

  const GameRulesScreen({
    super.key,
    required this.playerNames,
    required this.startingPlayer,
    required this.orderType,
  });

  @override
  State<GameRulesScreen> createState() => _GameRulesScreenState();
}

class _GameRulesScreenState extends State<GameRulesScreen> {
  int mandatoryDoubles = 2;
  bool allowNoPlay = true;
  bool allowTrumpsBidding = true;
  bool isShortGame = false;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l.gameRules)),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l.mandatoryDoubles, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [0, 1, 2, 3].map((n) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: ChoiceChip(
                  label: Text(n.toString()),
                  selected: mandatoryDoubles == n,
                  onSelected: (_) => setState(() => mandatoryDoubles = n),
                ),
              )).toList(),
            ),
            const SizedBox(height: 32),
            Row(
              children: [
                Expanded(child: Text(l.allowNoPlay, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
                IconButton(
                  icon: const Icon(Icons.help_outline),
                  onPressed: () => showDialog(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: Text(l.noPlayTitle),
                      content: Text(l.noPlayContent),
                      actions: [TextButton(onPressed: () => Navigator.of(ctx).pop(), child: Text(l.ok))],
                    ),
                  ),
                ),
                Switch(value: allowNoPlay, onChanged: (v) => setState(() => allowNoPlay = v)),
              ],
            ),
            const SizedBox(height: 32),
            Row(
              children: [
                Expanded(child: Text(l.trumpsBidding, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
                IconButton(
                  icon: const Icon(Icons.help_outline),
                  onPressed: () => showDialog(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: Text(l.trumpsBidding),
                      content: Text(l.trumpsBiddingContent),
                      actions: [TextButton(onPressed: () => Navigator.of(ctx).pop(), child: Text(l.ok))],
                    ),
                  ),
                ),
                Switch(value: allowTrumpsBidding, onChanged: (v) => setState(() => allowTrumpsBidding = v)),
              ],
            ),
            const SizedBox(height: 32),
            Row(
              children: [
                Expanded(child: Text(l.shortGame, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
                IconButton(
                  icon: const Icon(Icons.help_outline),
                  onPressed: () => showDialog(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: Text(l.shortGameTitle),
                      content: Text(l.shortGameContent(TypeOfGame.calculateBalancingCoefficient([...TypeOfGame.negativeContracts.take(3), ...TypeOfGame.positiveContracts.take(1)]).toStringAsFixed(2))),
                      actions: [TextButton(onPressed: () => Navigator.of(ctx).pop(), child: Text(l.ok))],
                    ),
                  ),
                ),
                Switch(value: isShortGame, onChanged: (v) => setState(() => isShortGame = v)),
              ],
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                if (isShortGame) {
                  _navigateToContractSelection();
                } else {
                  _startRegularGame();
                }
              },
              child: Text(isShortGame ? l.selectContracts : l.startGame),
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToContractSelection() async {
    final result = await Navigator.push<Map<String, dynamic>>(
      context,
      slideFadeRoute(ContractSelectionScreen(
          playerNames: widget.playerNames,
          startingPlayer: widget.startingPlayer,
          orderType: widget.orderType,
          mandatoryDoubles: mandatoryDoubles,
          allowNoPlay: allowNoPlay,
          allowTrumpsBidding: allowTrumpsBidding,
      )),
    );

    if (result != null) {
      final session = GameSession(
        playerNames: widget.playerNames,
        orderType: widget.orderType,
        startingPlayer: widget.startingPlayer,
        mandatoryDoubles: mandatoryDoubles,
        allowNoPlay: allowNoPlay,
        allowTrumpsBidding: allowTrumpsBidding,
        isShortGame: true,
        customContracts: (result['customContracts'] as List).cast<ContractType>(),
      );
      
      Navigator.push(context, slideFadeRoute(PickContractScreen(
          declarerName: widget.startingPlayer,
          availableContracts: session.getAvailableContractsForDeclarer(widget.startingPlayer),
          playerNames: widget.playerNames,
          session: session,
      )));
    }
  }

  void _startRegularGame() {
    final session = GameSession(
      playerNames: widget.playerNames,
      orderType: widget.orderType,
      startingPlayer: widget.startingPlayer,
      mandatoryDoubles: mandatoryDoubles,
      allowNoPlay: allowNoPlay,
      allowTrumpsBidding: allowTrumpsBidding,
    );
    Navigator.push(context, slideFadeRoute(PickContractScreen(
        declarerName: widget.startingPlayer,
        availableContracts: session.getAvailableContractsForDeclarer(widget.startingPlayer),
        playerNames: widget.playerNames,
        session: session,
    )));
  }
}
