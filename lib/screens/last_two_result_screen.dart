import 'package:flutter/material.dart';
import '../widgets/haptic.dart';
import 'package:barbu_compagnon/l10n/app_localizations.dart';
import 'game_result_screen.dart';
import '../models/type_of_game.dart';
import '../models/game_session.dart';
import '../models/contract_labels_helper.dart';
import '../widgets/slide_fade_route.dart';

class LastTwoResultScreenV2 extends StatefulWidget {
  final List<String> playerNames;
  final int contractIndex;
  final List<List<int>> doublesMatrix;
  final GameSession session;

  const LastTwoResultScreenV2({
    super.key,
    required this.playerNames,
    required this.contractIndex,
    required this.doublesMatrix,
    required this.session,
  });

  @override
  State<LastTwoResultScreenV2> createState() => _LastTwoResultScreenV2State();
}

class _LastTwoResultScreenV2State extends State<LastTwoResultScreenV2> {
  int? secondLast;
  int? last;
  String? error;

  void _submit() {
    Haptic.medium(context);
    final l = AppLocalizations.of(context)!;
    if (secondLast == null || last == null) {
      setState(() { error = l.pleaseSelectBothPlayers; });
      return;
    }
    setState(() { error = null; });
    final rule = TypeOfGame.rules[ContractType.lastTwo]!;
    final scores = List<int>.filled(widget.playerNames.length, 0);
    scores[secondLast!] += rule.pointsSecondLastTrick!;
    scores[last!] += rule.pointsLastTrick!;
    Navigator.push(context, slideFadeRoute(GameResultScreen(
        playerNames: widget.playerNames,
        contractScores: scores,
        doubles: widget.doublesMatrix,
        contractName: contractName(ContractType.lastTwo, l),
        contractType: ContractType.lastTwo,
        session: widget.session,
        onContinue: () {},
    )));
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l.lastTwoResult)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(l.whoSecondLast, style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 12),
            ...List.generate(widget.playerNames.length, (i) => RadioListTile<int>(
              title: Text(widget.playerNames[i]),
              value: i,
              groupValue: secondLast,
              onChanged: (v) {
                Haptic.selection(context);
                setState(() => secondLast = v);
              },
            )),
            const SizedBox(height: 24),
            Text(l.whoLast, style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 12),
            ...List.generate(widget.playerNames.length, (i) => RadioListTile<int>(
              title: Text(widget.playerNames[i]),
              value: i,
              groupValue: last,
              onChanged: (v) {
                Haptic.selection(context);
                setState(() => last = v);
              },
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
