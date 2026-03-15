import 'package:flutter/material.dart';
import '../widgets/haptic.dart';
import 'package:barbu_compagnon/l10n/app_localizations.dart';

import '../models/game_session.dart';
import '../models/type_of_game.dart';
import '../models/contract_labels_helper.dart';
import 'game_result_details_screen.dart';
import 'results_table_screen.dart';
import 'pick_contract_screen.dart';
import 'game_over_screen.dart';
import '../widgets/slide_fade_route.dart';

class GameResultScreen extends StatefulWidget {
  final List<String> playerNames;
  final List<int> contractScores;
  final List<List<int>> doubles;
  final String contractName;
  final ContractType contractType;
  final GameSession session;
  final VoidCallback onContinue;
  final List<int>? announcements;
  final List<int>? actualTricks;

  const GameResultScreen({
    super.key,
    required this.playerNames,
    required this.contractScores,
    required this.doubles,
    required this.contractName,
    required this.contractType,
    required this.session,
    required this.onContinue,
    this.announcements,
    this.actualTricks,
  });

  @override
  State<GameResultScreen> createState() => _GameResultScreenState();
}

class _GameResultScreenState extends State<GameResultScreen> {
  late final List<int> _finalScores;
  bool _resultSaved = false;

  @override
  void initState() {
    super.initState();
    _finalScores = _calculateFinalScores();
    // Don't save result in initState - wait for user to continue
  }

  List<int> _calculateFinalScores() {
    final n = widget.playerNames.length;
    List<int> result = List<int>.from(widget.contractScores);
    
    // Apply balancing coefficient for positive contracts in short games
    if (widget.session.isShortGame && widget.session.customContracts.isNotEmpty) {
      final contractType = _getContractType();
      for (int i = 0; i < result.length; i++) {
        result[i] = TypeOfGame.applyBalancingCoefficient(
          result[i], 
          contractType, 
          widget.session.balancingCoefficient
        );
      }
    }
    
    // Apply doubles/redoubles - use original scores for diff calculation
    final baseScores = List<int>.from(result); // Save base scores
    for (int i = 0; i < n; i++) {
      for (int j = i + 1; j < n; j++) {
        final d = widget.doubles[i][j];
        if (d > 0) {
          final diff = baseScores[i] - baseScores[j]; // Use base scores for diff
          final swing = (d == 2 ? 2 : 1) * diff;
          result[i] += swing;
          result[j] -= swing;
        }
      }
    }
    return result;
  }
  
  ContractType _getContractType() {
    return widget.contractType;
  }

  List<Widget> _buildDoublesList(AppLocalizations l) {
    final n = widget.playerNames.length;
    List<Widget> widgets = [];
    
    // Add balancing coefficient info if applicable
    if (widget.session.isShortGame && widget.session.customContracts.isNotEmpty && widget.session.balancingCoefficient != 1.0) {
      final contractType = _getContractType();
      if (TypeOfGame.rules[contractType]?.isPositive == true) {
        widgets.add(Text(l.balancingCoefficient(widget.session.balancingCoefficient.toStringAsFixed(2)), 
          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)));
        widgets.add(const SizedBox(height: 8));
      }
    }
    
    // Use the same logic as _calculateFinalScores to get balanced scores
    List<int> balancedScores = List<int>.from(widget.contractScores);
    if (widget.session.isShortGame && widget.session.customContracts.isNotEmpty) {
      final contractType = _getContractType();
      if (contractType != null) {
        for (int i = 0; i < balancedScores.length; i++) {
          balancedScores[i] = TypeOfGame.applyBalancingCoefficient(
            balancedScores[i], 
            contractType, 
            widget.session.balancingCoefficient
          );
        }
      }
    }
    
    for (int i = 0; i < n; i++) {
      for (int j = i + 1; j < n; j++) {
        if (widget.doubles[i][j] > 0) {
          final type = widget.doubles[i][j] == 2 ? l.redouble : l.double;
          final diff = balancedScores[i] - balancedScores[j];
          final swing = (widget.doubles[i][j] == 2 ? 2 : 1) * diff;
          String outcome;
          if (swing == 0) {
            outcome = l.noChange;
          } else if (swing > 0) {
            outcome = '${widget.playerNames[i]} +$swing, ${widget.playerNames[j]} -$swing';
          } else {
            outcome = '${widget.playerNames[i]} $swing, ${widget.playerNames[j]} +${-swing}';
          }
          widgets.add(Text('${widget.playerNames[i]} ↔ ${widget.playerNames[j]}: $type ($outcome)'));
        }
      }
    }
    // Don't add "None" text - return empty list if no doubles
    return widgets;
  }

  int _grandTotal(int idx) {
    return widget.session.getGrandTotal(idx) + _finalScores[idx];
  }

  bool _isLastContract() {
    // Check if saving this contract would end the game
    final session = widget.session;
    final declarer = widget.playerNames[session.currentDeclarerIndex];
    final playedByDeclarer = session.playedContracts
        .where((c) => c.declarerName == declarer)
        .length;
    int maxContracts;
    if (session.isShortGame && session.customContracts.isNotEmpty) {
      maxContracts = session.customContracts.length;
    } else if (session.isShortGame) {
      maxContracts = TypeOfGame.shortGameContracts.length;
    } else {
      maxContracts = TypeOfGame.contracts.length;
    }
    // After saving this one, would all players be done?
    final wouldFinishDeclarer = playedByDeclarer + 1 >= maxContracts;
    if (!wouldFinishDeclarer) return false;
    for (final name in widget.playerNames) {
      if (name == declarer) continue;
      final played = session.playedContracts.where((c) => c.declarerName == name).length;
      if (played < maxContracts) return false;
    }
    return true;
  }

  List<Widget> _buildRankedTotals() {
    const medals = ['🥇', '🥈', '🥉'];
    const colors = [Color(0xFFD4AF37), Color(0xFF9E9E9E), Color(0xFFCD7F32)];
    final indices = List.generate(widget.playerNames.length, (i) => i);
    indices.sort((a, b) => _grandTotal(b).compareTo(_grandTotal(a)));
    return indices.map((i) {
      final rank = indices.indexOf(i);
      final medal = rank < medals.length ? '${medals[rank]} ' : '    ';
      final color = rank < colors.length ? colors[rank] : Colors.grey;
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('$medal${widget.playerNames[i]}', style: TextStyle(fontSize: 16, color: color, fontWeight: FontWeight.w600)),
          Text('${_grandTotal(i)}', style: TextStyle(fontSize: 16, color: color, fontWeight: FontWeight.w600)),
        ],
      );
    }).toList();
  }

  Future<void> _handleContinue() async {
    Haptic.heavy(context);
    print('DEBUG: _handleContinue called, _resultSaved: $_resultSaved');
    
    // Save result only when continuing and not already saved
    if (!_resultSaved) {
      final contractType = _getContractType();
      print('DEBUG: Saving contract $contractType');
      widget.session.addPlayedContract(contractType, widget.contractName, _finalScores, widget.doubles);
      _resultSaved = true;
    } else {
      print('DEBUG: Contract already saved, skipping');
    }
    
    if (widget.session.isGameOver) {
      Navigator.pushAndRemoveUntil(
        context,
        slideFadeRoute(GameOverScreen(
            playerNames: widget.playerNames,
            playedContracts: widget.session.playedContracts,
        )),
        (route) => false,
      );
      return;
    }
    
    widget.session.advanceDeclarer();
    final nextDeclarer = widget.session.currentDeclarer;
    final availableContracts = widget.session.getAvailableContractsForDeclarer(nextDeclarer);
    
    print('DEBUG: Navigating to next contract picker with session having ${widget.session.playedContracts.length} contracts');
    
    Navigator.push(
      context,
      slideFadeRoute(PickContractScreen(
          declarerName: nextDeclarer,
          availableContracts: availableContracts,
          playerNames: widget.playerNames,
          session: widget.session,
      )),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) Navigator.pop(context);
      },
      child: Scaffold(
        appBar: AppBar(title: Text(l.resultTitle(widget.contractName))),
        body: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l.finalScores, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
              const SizedBox(height: 12),
              ...List.generate(widget.playerNames.length, (i) =>
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(widget.playerNames[i], style: const TextStyle(fontSize: 18)),
                    Text('${_finalScores[i]}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Text(l.grandTotal, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              const SizedBox(height: 8),
              ..._buildRankedTotals(),
              const SizedBox(height: 24),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    OutlinedButton(
                      onPressed: () {
                        Navigator.push(context, slideFadeRoute(GameResultDetailsScreen(
                            playerNames: widget.playerNames,
                            contractScores: widget.contractScores,
                            doubles: widget.doubles,
                            finalScores: _finalScores,
                            buildDoublesList: _buildDoublesList(l),
                            announcements: widget.announcements,
                            actualTricks: widget.actualTricks,
                        )));
                      },
                      child: Text(l.viewDetails),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton(
                      onPressed: () {
                        // Create temporary played contract for preview
                        final contractType = _getContractType();
                        final declarer = widget.playerNames[widget.session.currentDeclarerIndex];
                        final tempContract = PlayedContract(
                          contractType: contractType,
                          contractName: widget.contractName,
                          declarerName: declarer,
                          declarerIndex: widget.session.currentDeclarerIndex,
                          scores: _finalScores,
                          doublesMatrix: widget.doubles,
                        );
                        
                        // Remove any existing duplicate and add temp contract
                        final tempPlayedContracts = widget.session.playedContracts
                          .where((contract) => !(contract.contractType == contractType && contract.declarerName == declarer))
                          .toList();
                        tempPlayedContracts.add(tempContract);
                        
                        Navigator.push(context, slideFadeRoute(ResultsTableScreen(
                            playerNames: widget.playerNames,
                            playedContracts: tempPlayedContracts,
                            highlightContract: tempContract,
                        )));
                      },
                      child: Text(l.viewResultsTable),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: _handleContinue,
                      child: Text(widget.session.isGameOver || _isLastContract()
                          ? l.seeResults
                          : l.continueBtn),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
