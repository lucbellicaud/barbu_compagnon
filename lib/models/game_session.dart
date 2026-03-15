import 'package:flutter/material.dart';

import '../models/type_of_game.dart';
import 'session_storage.dart';

class GameSession extends ChangeNotifier {
  final List<String> playerNames;
  final String orderType;
  int currentDeclarerIndex;
  final int mandatoryDoubles;
  final bool allowNoPlay;
  final bool allowTrumpsBidding;
  final bool isShortGame;
  final List<ContractType> customContracts;
  final double balancingCoefficient;
  
  // Store played contracts chronologically
  final List<PlayedContract> playedContracts = [];

  GameSession({
    required this.playerNames,
    required this.orderType,
    required String startingPlayer,
    required this.mandatoryDoubles,
    this.allowNoPlay = true,
    this.allowTrumpsBidding = true,
    this.isShortGame = false,
    this.customContracts = const [],
  })  : balancingCoefficient = isShortGame && customContracts.isNotEmpty 
            ? TypeOfGame.calculateBalancingCoefficient(customContracts) 
            : 1.0,
        currentDeclarerIndex = playerNames.indexOf(startingPlayer);

  /// Add a played contract
  void addPlayedContract(ContractType contractType, String contractName, List<int> scores, List<List<int>> doublesMatrix) {
    final declarer = playerNames[currentDeclarerIndex];
    
    print('DEBUG: Adding contract $contractType for $declarer');
    print('DEBUG: playedContracts before add: ${playedContracts.map((c) => '${c.declarerName}-${c.contractType}').toList()}');
    
    // Remove any existing contract with same type and declarer to ensure uniqueness
    playedContracts.removeWhere((contract) => 
      contract.contractType == contractType && contract.declarerName == declarer);
    
    playedContracts.add(PlayedContract(
      contractType: contractType,
      contractName: contractName,
      declarerName: declarer,
      declarerIndex: currentDeclarerIndex,
      scores: List<int>.from(scores),
      doublesMatrix: doublesMatrix.map((row) => List<int>.from(row)).toList(),
    ));
    
    print('DEBUG: playedContracts after add: ${playedContracts.map((c) => '${c.declarerName}-${c.contractType}').toList()}');
    
    saveSession(this);
    notifyListeners();
  }

  /// Returns the list of contracts not yet declared by the current declarer
  List<ContractType> getAvailableContractsForDeclarer(String declarer) {
    print('DEBUG: Getting available contracts for $declarer');
    print('DEBUG: All played contracts: ${playedContracts.map((c) => '${c.declarerName}-${c.contractType}').toList()}');
    
    // Get contracts actually played by this declarer
    final playedByDeclarer = playedContracts
        .where((contract) => contract.declarerName == declarer)
        .map((contract) => contract.contractType)
        .toSet();
    
    print('DEBUG: Contracts played by $declarer: $playedByDeclarer');
    
    List<ContractType> availableContracts;
    
    if (isShortGame && customContracts.isNotEmpty) {
      availableContracts = customContracts;
    } else if (isShortGame) {
      availableContracts = TypeOfGame.shortGameContracts;
    } else {
      availableContracts = TypeOfGame.contracts;
    }
    
    final result = availableContracts.where((c) => !playedByDeclarer.contains(c)).toList();
    print('DEBUG: Available contracts for $declarer: $result');
    
    return result;
  }

  /// Advances to the next declarer according to the orderType
  void advanceDeclarer() {
    if (orderType == 'one_player_all') {
      final declarer = playerNames[currentDeclarerIndex];
      int maxContracts;
      
      if (isShortGame && customContracts.isNotEmpty) {
        maxContracts = customContracts.length;
      } else if (isShortGame) {
        maxContracts = TypeOfGame.shortGameContracts.length;
      } else {
        maxContracts = TypeOfGame.contracts.length;
      }
      
      final playedCount = playedContracts.where((c) => c.declarerName == declarer).length;
      if (playedCount >= maxContracts) {
        currentDeclarerIndex = (currentDeclarerIndex + 1) % playerNames.length;
      }
    } else {
      currentDeclarerIndex = (currentDeclarerIndex + 1) % playerNames.length;
    }
    saveSession(this);
    notifyListeners();
  }

  /// Returns true if all contracts have been declared by all players
  bool get isGameOver {
    int maxContracts;
    
    if (isShortGame && customContracts.isNotEmpty) {
      maxContracts = customContracts.length;
    } else if (isShortGame) {
      maxContracts = TypeOfGame.shortGameContracts.length;
    } else {
      maxContracts = TypeOfGame.contracts.length;
    }
    
    // Check if each player has played the required number of contracts
    for (final playerName in playerNames) {
      final playedCount = playedContracts.where((c) => c.declarerName == playerName).length;
      if (playedCount < maxContracts) {
        return false;
      }
    }
    return true;
  }

  String get currentDeclarer => playerNames[currentDeclarerIndex];

  /// Get grand total for a player
  int getGrandTotal(int playerIndex) {
    return playedContracts.fold(0, (sum, contract) => sum + contract.scores[playerIndex]);
  }

  Map<String, dynamic> toJson() => {
    'playerNames': playerNames,
    'orderType': orderType,
    'currentDeclarerIndex': currentDeclarerIndex,
    'mandatoryDoubles': mandatoryDoubles,
    'allowNoPlay': allowNoPlay,
    'allowTrumpsBidding': allowTrumpsBidding,
    'isShortGame': isShortGame,
    'customContracts': customContracts.map((c) => c.name).toList(),
    'balancingCoefficient': balancingCoefficient,
    'playedContracts': playedContracts.map((c) => c.toJson()).toList(),
  };

  factory GameSession.fromJson(Map<String, dynamic> json) {
    final playerNames = List<String>.from(json['playerNames'] as List);
    final session = GameSession(
      playerNames: playerNames,
      orderType: json['orderType'] as String,
      startingPlayer: playerNames[json['currentDeclarerIndex'] as int],
      mandatoryDoubles: json['mandatoryDoubles'] as int,
      allowNoPlay: json['allowNoPlay'] as bool,
      allowTrumpsBidding: json['allowTrumpsBidding'] as bool,
      isShortGame: json['isShortGame'] as bool? ?? false,
      customContracts: (json['customContracts'] as List<dynamic>?)?.map((s) => 
          ContractType.values.firstWhere((c) => c.name == s)).toList() ?? [],
    );
    session.currentDeclarerIndex = json['currentDeclarerIndex'] as int;
    final pc = json['playedContracts'] as List? ?? [];
    print('DEBUG: Loading ${pc.length} played contracts from JSON');
    for (final contractJson in pc) {
      session.playedContracts.add(PlayedContract.fromJson(contractJson));
    }
    print('DEBUG: Loaded playedContracts: ${session.playedContracts.map((c) => '${c.declarerName}-${c.contractType}').toList()}');
    return session;
  }
}

class PlayedContract {
  final ContractType contractType;
  final String contractName;
  final String declarerName;
  final int declarerIndex;
  final List<int> scores;
  final List<List<int>> doublesMatrix;

  PlayedContract({
    required this.contractType,
    required this.contractName,
    required this.declarerName,
    required this.declarerIndex,
    required this.scores,
    required this.doublesMatrix,
  });

  Map<String, dynamic> toJson() => {
    'contractType': contractType.name,
    'contractName': contractName,
    'declarerName': declarerName,
    'declarerIndex': declarerIndex,
    'scores': scores,
    'doublesMatrix': doublesMatrix,
  };

  factory PlayedContract.fromJson(Map<String, dynamic> json) {
    return PlayedContract(
      contractType: ContractType.values.firstWhere((c) => c.name == json['contractType']),
      contractName: json['contractName'] as String,
      declarerName: json['declarerName'] as String,
      declarerIndex: json['declarerIndex'] as int,
      scores: List<int>.from(json['scores'] as List),
      doublesMatrix: (json['doublesMatrix'] as List).map((row) => List<int>.from(row as List)).toList(),
    );
  }
}