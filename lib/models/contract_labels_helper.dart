import 'package:flutter/material.dart';
import '../models/type_of_game.dart';
import '../l10n/app_localizations.dart';

String contractName(ContractType type, AppLocalizations l) {
  switch (type) {
    case ContractType.barbu:   return l.contractBarbu;
    case ContractType.hearts:  return l.contractHearts;
    case ContractType.tricks:  return l.contractTricks;
    case ContractType.queens:  return l.contractQueens;
    case ContractType.lastTwo: return l.contractLastTwo;
    case ContractType.domino:  return l.contractDomino;
    case ContractType.trumps:  return l.contractTrumps;
  }
}

String contractIcon(ContractType type) {
  switch (type) {
    case ContractType.barbu:   return '🧔';
    case ContractType.hearts:  return '♥️';
    case ContractType.tricks:  return '🚫';
    case ContractType.queens:  return '👸';
    case ContractType.lastTwo: return '✌️';
    case ContractType.domino:  return '🁡';
    case ContractType.trumps:  return '🏆';
  }
}

double contractIconSize(ContractType type, double baseSize) {
  return type == ContractType.domino ? baseSize * 1.6 : baseSize;
}

Widget contractIconWidget(ContractType type, double baseSize) {
  final text = Text(contractIcon(type), style: TextStyle(fontSize: contractIconSize(type, baseSize)));
  if (type == ContractType.domino) {
    return Transform.translate(offset: const Offset(0, -4), child: text);
  }
  return text;
}

List<String> buildContractLabels(List<String> playerNames, AppLocalizations l, {bool isShortGame = false, List<ContractType>? customContracts}) {
  List<ContractType> contracts;
  
  if (customContracts != null && customContracts.isNotEmpty) {
    contracts = customContracts;
  } else if (isShortGame) {
    contracts = TypeOfGame.shortGameContracts;
  } else {
    contracts = TypeOfGame.contracts;
  }
  
  List<String> labels = [];
  for (int p = 0; p < playerNames.length; p++) {
    for (final c in contracts) {
      labels.add('${playerNames[p]} - ${contractName(c, l)}');
    }
  }
  return labels;
}
