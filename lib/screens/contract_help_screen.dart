import 'package:flutter/material.dart';
import 'package:barbu_compagnon/l10n/app_localizations.dart';
import '../models/type_of_game.dart';

class ContractHelpScreen extends StatelessWidget {
  final ContractType contractType;
  final String contractName;

  const ContractHelpScreen({
    super.key,
    required this.contractType,
    required this.contractName,
  });

  List<(String, String)> _sections(AppLocalizations l) {
    switch (contractType) {
      case ContractType.hearts:
        return [
          (l.helpRules, l.helpHeartsRules),
          (l.helpGoodHands, l.helpHeartsGood),
          (l.helpBadHands, l.helpHeartsBad),
          (l.helpTip, l.helpHeartsTip),
        ];
      case ContractType.lastTwo:
        return [
          (l.helpRules, l.helpLastTwoRules),
          (l.helpGoodHands, l.helpLastTwoGood),
          (l.helpBadHands, l.helpLastTwoBad),
          (l.helpTip, l.helpLastTwoTip),
        ];
      case ContractType.tricks:
        return [
          (l.helpRules, l.helpTricksRules),
          (l.helpType1, l.helpTricksType1),
          (l.helpType2, l.helpTricksType2),
          (l.helpTip, l.helpTricksTip),
        ];
      case ContractType.queens:
        return [
          (l.helpRules, l.helpQueensRules),
          (l.helpGoodHands, l.helpQueensGood),
          (l.helpType1, l.helpQueensType1),
          (l.helpTip, l.helpQueensTip),
        ];
      case ContractType.barbu:
        return [
          (l.helpRules, l.helpBarbuRules),
          (l.helpGoodHands, l.helpBarbuGood),
          (l.helpTip, l.helpBarbuTip),
        ];
      case ContractType.domino:
        return [
          (l.helpRules, l.helpDominoRules),
          (l.helpGoodHands, l.helpDominoGood),
          (l.helpTip, l.helpDominoTip),
        ];
      case ContractType.trumps:
        return [
          (l.helpRules, l.helpTrumpsRules),
          (l.helpWhenToCall, l.helpTrumpsWhenToCall),
          (l.helpTip, l.helpTrumpsTip),
        ];
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final sections = _sections(l);
    return Scaffold(
      appBar: AppBar(title: Text(contractName)),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: sections.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (_, i) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(sections[i].$1, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 6),
              Text(sections[i].$2),
            ],
          ),
        ),
      ),
    );
  }
}
