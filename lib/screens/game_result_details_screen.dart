import 'package:flutter/material.dart';
import 'package:barbu_compagnon/l10n/app_localizations.dart';

class GameResultDetailsScreen extends StatelessWidget {
  final List<String> playerNames;
  final List<int> contractScores;
  final List<List<int>> doubles;
  final List<int> finalScores;
  final List<Widget> buildDoublesList;
  final List<int>? announcements;
  final List<int>? actualTricks;

  const GameResultDetailsScreen({
    super.key,
    required this.playerNames,
    required this.contractScores,
    required this.doubles,
    required this.finalScores,
    required this.buildDoublesList,
    this.announcements,
    this.actualTricks,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l.calculationDetails)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l.baseScores, style: const TextStyle(fontWeight: FontWeight.bold)),
            ...List.generate(playerNames.length, (i) => Text('${playerNames[i]}: ${contractScores[i]}')),
            if (announcements != null) ...[
              const SizedBox(height: 16),
              Text(l.trumpsBreakdown, style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              ...List.generate(playerNames.length, (i) {
                final ann = announcements![i];
                final actual = actualTricks != null ? actualTricks![i] : contractScores[i] ~/ 5;
                final base = actual * 5;
                final bonus = (actual - ann) * 5;
                final total = contractScores[i];
                final bonusSign = bonus >= 0 ? '+' : '';
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(playerNames[i], style: const TextStyle(fontWeight: FontWeight.w600)),
                      Text('  ${l.tricksLabel(actual, base)}'),
                      Text('  ${l.bidAdjustment(actual, ann, '$bonusSign$bonus')}'),
                      Text('  ${l.totalLine(base, '$bonusSign$bonus', total)}', style: const TextStyle(fontWeight: FontWeight.w500)),
                    ],
                  ),
                );
              }),
            ],
            if (buildDoublesList.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text(l.doublesRedoubles, style: const TextStyle(fontWeight: FontWeight.bold)),
              ...buildDoublesList,
            ],
            const SizedBox(height: 16),
            Text(l.finalScoresSection, style: const TextStyle(fontWeight: FontWeight.bold)),
            ...List.generate(playerNames.length, (i) =>
              Text('${playerNames[i]}: ${finalScores[i]}', style: const TextStyle(fontSize: 18))),
          ],
        ),
      ),
    );
  }
}
