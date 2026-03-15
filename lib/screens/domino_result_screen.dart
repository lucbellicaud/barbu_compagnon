import 'package:flutter/material.dart';
import '../widgets/haptic.dart';
import 'package:barbu_compagnon/l10n/app_localizations.dart';
import 'game_result_screen.dart';
import '../models/type_of_game.dart';
import '../models/game_session.dart';
import '../models/contract_labels_helper.dart';
import '../widgets/slide_fade_route.dart';

class DominoResultScreenV2 extends StatefulWidget {
  final List<String> playerNames;
  final int contractIndex;
  final List<List<int>> doublesMatrix;
  final GameSession session;

  const DominoResultScreenV2({
    super.key,
    required this.playerNames,
    required this.contractIndex,
    required this.doublesMatrix,
    required this.session,
  });

  @override
  State<DominoResultScreenV2> createState() => _DominoResultScreenV2State();
}

class _DominoResultScreenV2State extends State<DominoResultScreenV2> {
  late List<int?> order;
  String? error;

  @override
  void initState() {
    super.initState();
    order = List.filled(widget.playerNames.length, null);
  }

  void _submit() {
    Haptic.medium(context);
    final l = AppLocalizations.of(context)!;
    if (order.contains(null) || order.toSet().length != widget.playerNames.length) {
      setState(() { error = l.assignUniquePlayers; });
      return;
    }
    setState(() { error = null; });
    final rule = TypeOfGame.rules[ContractType.domino]!;
    final scores = List<int>.generate(widget.playerNames.length, (playerIdx) {
      final place = order.indexOf(playerIdx);
      return rule.dominoScores![place];
    });
    Navigator.push(context, slideFadeRoute(GameResultScreen(
        playerNames: widget.playerNames,
        contractScores: scores,
        doubles: widget.doublesMatrix,
        contractName: contractName(ContractType.domino, l),
        contractType: ContractType.domino,
        session: widget.session,
        onContinue: () {},
    )));
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l.dominoResult)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(l.assignPlaces, style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 24),
            ...List.generate(widget.playerNames.length, (place) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(width: 32, child: Text('${place + 1}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
                  ...List.generate(widget.playerNames.length, (playerIdx) {
                    final isSelected = order[place] == playerIdx;
                    final isAlreadyAssigned = order.contains(playerIdx) && !isSelected;
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 2.0),
                      child: SizedBox(
                        width: 70,
                        child: ElevatedButton(
                          onPressed: isAlreadyAssigned ? null : () {
                            Haptic.selection(context);
                            setState(() => order[place] = playerIdx);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isSelected ? Colors.blue : null,
                            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                          ),
                          child: Text(
                            widget.playerNames[playerIdx],
                            style: const TextStyle(fontSize: 12),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ),
            )),
            if (error != null) ...[
              const SizedBox(height: 16),
              Text(error!, style: const TextStyle(color: Colors.red)),
            ],
            const SizedBox(height: 32),
            ElevatedButton(onPressed: _submit, child: Text(l.submit)),
          ],
        ),
      ),
    );
  }
}
