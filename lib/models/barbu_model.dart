import 'package:flutter/material.dart';


import 'type_of_game.dart';

// Remove old ContractType, use BarbuContractType from type_of_game.dart

class Player {
  final String name;
  Player(this.name);
}

class Hand {
  final ContractType contract;
  final Player declarer;
  final Map<Player, bool> contre; // true si a contré
  final Map<Player, bool> surcontre; // true si a surcontré

  Hand({
    required this.contract,
    required this.declarer,
    Map<Player, bool>? contre,
    Map<Player, bool>? surcontre,
  })  : contre = contre ?? {},
        surcontre = surcontre ?? {};
}

class BarbuModel extends ChangeNotifier {
  final List<Player> players = [];
  final List<Hand> hands = [];

  // Track contracts picked by each player
  final Map<Player, Set<ContractType>> pickedContracts = {};

  void addPlayer(String name) {
    final player = Player(name);
    players.add(player);
    pickedContracts[player] = <ContractType>{};
    notifyListeners();
  }

  void addHand(Hand hand) {
    hands.add(hand);
    // Track the contract as picked for the declarer
    pickedContracts[hand.declarer]?.add(hand.contract);
    notifyListeners();
  }

  // Get available contracts for a player
  List<ContractType> availableContracts(Player player) {
    final picked = pickedContracts[player] ?? <ContractType>{};
  return TypeOfGame.contracts.where((c) => !picked.contains(c)).toList();
  }

  // No longer needed: removed legacy ContractType conversion

  int score(Player player) {
    // calcul simplifié: -1 par contre, -2 par surcontre (à adapter selon règles)
    int total = 0;
    for (var hand in hands) {
      if (hand.contre[player] == true) total -= 1;
      if (hand.surcontre[player] == true) total -= 2;
    }
    return total;
  }
}
