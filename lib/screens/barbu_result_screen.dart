import 'package:flutter/material.dart';
import '../widgets/haptic.dart';
import 'package:barbu_compagnon/l10n/app_localizations.dart';
import 'game_result_screen.dart';
import '../models/contract_labels_helper.dart';
import '../models/game_session.dart';
import '../models/type_of_game.dart';
import '../widgets/slide_fade_route.dart';
class BarbuResultScreen extends StatelessWidget {
  final List<String> playerNames;
  final List<List<int>> doublesMatrix;
  final int contractIndex;
  final GameSession session;

  const BarbuResultScreen({
    super.key,
    required this.playerNames,
    required this.doublesMatrix,
    required this.contractIndex,
    required this.session,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l.barbuResult)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(l.whoScoredBarbu, style: const TextStyle(fontSize: 22)),
            const SizedBox(height: 32),
            ...List.generate(playerNames.length, (i) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: ElevatedButton(
                onPressed: () {
                  Haptic.medium(context);

                  final scores = List<int>.filled(playerNames.length, 0);
                  scores[i] = -20;
                  Navigator.push(context, slideFadeRoute(GameResultScreen(
                      playerNames: playerNames,
                      contractScores: scores,
                      doubles: doublesMatrix,
                      contractName: contractName(ContractType.barbu, l),
                      contractType: ContractType.barbu,
                      session: session,
                      onContinue: () {},
                  )));
                },
                child: Text(playerNames[i], style: const TextStyle(fontSize: 20)),
              ),
            )),
          ],
        ),
      ),
    );
  }
}
