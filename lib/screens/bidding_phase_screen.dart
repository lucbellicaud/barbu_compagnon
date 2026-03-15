import 'package:flutter/material.dart';
import '../widgets/haptic.dart';
import 'package:barbu_compagnon/l10n/app_localizations.dart';
import '../models/type_of_game.dart';
import '../models/game_session.dart';
import '../models/contract_labels_helper.dart';
import 'barbu_result_screen.dart';
import 'count_result_screen.dart';
import 'domino_result_screen.dart';
import 'last_two_result_screen.dart';
import 'game_result_screen.dart';
import 'trumps_bidding_screen.dart';
import 'no_play_screen.dart';
import '../widgets/slide_fade_route.dart';

class BiddingPhaseScreen extends StatefulWidget {
  final List<String> playerNames;
  final int declarerIndex;
  final ContractType contractType;
  final bool isPositive;
  final GameSession session;

  const BiddingPhaseScreen({
    super.key,
    required this.playerNames,
    required this.declarerIndex,
    required this.contractType,
    required this.isPositive,
    required this.session,
  });

  @override
  State<BiddingPhaseScreen> createState() => _BiddingPhaseScreenState();
}

class _BiddingPhaseScreenState extends State<BiddingPhaseScreen> {
  late List<bool> hasBid;
  late int currentPlayerIndex;
  late List<List<int>> doublesMatrix;
  final List<_BiddingSnapshot> _biddingHistory = [];

  int countDoublesInSession(GameSession session, int defenderIdx, int declarerIdx) {
    int count = 0;
    for (final contract in session.playedContracts) {
      if (contract.declarerIndex == declarerIdx) {
        final matrix = contract.doublesMatrix;
        if (matrix[defenderIdx][declarerIdx] == 1 || matrix[defenderIdx][declarerIdx] == 2) count++;
      }
    }
    return count;
  }

  @override
  void initState() {
    super.initState();
    print('DEBUG: BiddingPhaseScreen - contractType: ${widget.contractType}');
    currentPlayerIndex = (widget.declarerIndex + 1) % widget.playerNames.length;
    final n = widget.playerNames.length;
    doublesMatrix = List.generate(n, (_) => List.filled(n, 0));
    hasBid = List.filled(n, false);
    final contractsLeft = widget.session.getAvailableContractsForDeclarer(widget.playerNames[widget.declarerIndex]).length;
    final mandatoryDoubles = widget.session.mandatoryDoubles;
    for (int i = 0; i < n; i++) {
      if (i == widget.declarerIndex) continue;
      int doubled = countDoublesInSession(widget.session, i, widget.declarerIndex);
      if (mandatoryDoubles - doubled == contractsLeft) {
        doublesMatrix[i][widget.declarerIndex] = 1;
      }
    }
  }

  void _nextPlayer() {
    Haptic.light(context);
    setState(() {
      _biddingHistory.add(_BiddingSnapshot(
        playerIndex: currentPlayerIndex,
        doublesMatrix: List.generate(doublesMatrix.length, (i) => List<int>.from(doublesMatrix[i])),
      ));
      hasBid[currentPlayerIndex] = true;
      final next = (currentPlayerIndex + 1) % widget.playerNames.length;
      if (currentPlayerIndex == widget.declarerIndex) {
        _goToResultEntry();
      } else {
        currentPlayerIndex = next;
      }
    });
  }

  void _undoPlayer() {
    Haptic.light(context);
    setState(() {
      if (_biddingHistory.isEmpty) return;
      final last = _BiddingSnapshot.fromSnapshot(_biddingHistory.removeLast());
      doublesMatrix = List.generate(last.doublesMatrix.length, (i) => List<int>.from(last.doublesMatrix[i]));
      currentPlayerIndex = last.playerIndex;
      hasBid[currentPlayerIndex] = false;
    });
  }

  void _toggleDouble(int targetIndex) {
    Haptic.medium(context);
    setState(() {
      int i = currentPlayerIndex;
      int j = targetIndex;
      if (i == j) return;
      if (i == widget.declarerIndex) {
        if (doublesMatrix[j][i] == 1) {
          doublesMatrix[i][j] = doublesMatrix[i][j] == 2 ? 0 : 2;
        }
        return;
      }
      if (doublesMatrix[j][i] == 1) {
        doublesMatrix[i][j] = doublesMatrix[i][j] == 2 ? 0 : 2;
      } else {
        doublesMatrix[i][j] = doublesMatrix[i][j] == 1 ? 0 : 1;
      }
    });
  }

  bool _canDouble(int i, int j) {
    if (i == widget.declarerIndex) return false;
    if (widget.isPositive) {
      return j == widget.declarerIndex && doublesMatrix[j][i] == 0;
    } else {
      return i != j && doublesMatrix[j][i] == 0;
    }
  }

  bool _canRedouble(int i, int j) {
    return doublesMatrix[j][i] == 1 && doublesMatrix[i][j] != 2;
  }

  List<List<int>> _buildSymmetricMatrix() {
    final n = widget.playerNames.length;
    final m = List.generate(n, (i) => List<int>.from(doublesMatrix[i]));
    for (int i = 0; i < n; i++) {
      for (int j = i + 1; j < n; j++) {
        final v = m[i][j] > m[j][i] ? m[i][j] : m[j][i];
        m[i][j] = v;
        m[j][i] = v;
      }
    }
    return m;
  }

  bool get _everyonePassed =>
      !doublesMatrix.any((row) => row.any((v) => v > 0));

  void _goToResultEntry() {
    final symmetricMatrix = _buildSymmetricMatrix();
    final rule = TypeOfGame.rules[widget.contractType]!;
    final l = AppLocalizations.of(context)!;

    // No-play: everyone passed, negative contract, allowNoPlay enabled
    if (!widget.isPositive && widget.session.allowNoPlay && rule.totalNegativePoints != null && _everyonePassed) {
      Navigator.push(
        context,
        slideFadeRoute(NoPlayScreen(
            contractName: contractName(widget.contractType, l),
            onAcceptNoPlay: () {
              final n = widget.playerNames.length;
              final total = rule.totalNegativePoints!;
              final defenders = n - 1;
              final perDefender = (total / defenders).floor();
              final scores = List<int>.filled(n, perDefender);
              scores[widget.declarerIndex] = total - perDefender * defenders;
              Navigator.pushReplacement(
                context,
                slideFadeRoute(GameResultScreen(
                    playerNames: widget.playerNames,
                    contractScores: scores,
                    doubles: symmetricMatrix,
                    contractName: contractName(widget.contractType, l),
                    contractType: widget.contractType,
                    session: widget.session,
                    onContinue: () {},
                )),
              );
            },
            onPlayAnyway: () {
              Navigator.pop(context);
              _proceedToGameEntry(symmetricMatrix);
            },
        )),
      );
      return;
    }

    _proceedToGameEntry(symmetricMatrix);
  }

  void _proceedToGameEntry(List<List<int>> symmetricMatrix) {
    final l = AppLocalizations.of(context)!;

    Widget screen;
    switch (widget.contractType) {
      case ContractType.barbu:
        screen = BarbuResultScreen(
          playerNames: widget.playerNames,
          doublesMatrix: symmetricMatrix,
          contractIndex: 0, // Not used anymore
          session: widget.session,
        );
        break;
      case ContractType.trumps:
        if (widget.session.allowTrumpsBidding && _everyonePassed) {
          Navigator.push(context, slideFadeRoute(TrumpsBiddingScreen(
              playerNames: widget.playerNames,
              declarerIndex: widget.declarerIndex,
              contractIndex: 0,
              doublesMatrix: symmetricMatrix,
              session: widget.session,
          )));
          return;
        }
        screen = CountResultScreenV2(
          playerNames: widget.playerNames,
          itemName: l.tricks,
          totalCount: 13,
          contractType: ContractType.trumps,
          contractIndex: 0, // Not used anymore
          doublesMatrix: symmetricMatrix,
          session: widget.session,
        );
        break;
      case ContractType.tricks:
        screen = CountResultScreenV2(
          playerNames: widget.playerNames,
          itemName: l.tricks,
          totalCount: 13,
          contractType: ContractType.tricks,
          contractIndex: 0, // Not used anymore
          doublesMatrix: symmetricMatrix,
          session: widget.session,
        );
        break;
      case ContractType.hearts:
        screen = CountResultScreenV2(
          playerNames: widget.playerNames,
          itemName: l.hearts,
          totalCount: 15,
          contractType: ContractType.hearts,
          contractIndex: 0, // Not used anymore
          doublesMatrix: symmetricMatrix,
          session: widget.session,
        );
        break;
      case ContractType.queens:
        screen = CountResultScreenV2(
          playerNames: widget.playerNames,
          itemName: l.queens,
          totalCount: 4,
          contractType: ContractType.queens,
          contractIndex: 0, // Not used anymore
          doublesMatrix: symmetricMatrix,
          session: widget.session,
        );
        break;
      case ContractType.domino:
        screen = DominoResultScreenV2(
          playerNames: widget.playerNames,
          contractIndex: 0, // Not used anymore
          doublesMatrix: symmetricMatrix,
          session: widget.session,
        );
        break;
      case ContractType.lastTwo:
        screen = LastTwoResultScreenV2(
          playerNames: widget.playerNames,
          contractIndex: 0, // Not used anymore
          doublesMatrix: symmetricMatrix,
          session: widget.session,
        );
        break;
    }
    Navigator.push(context, slideFadeRoute(screen));
  }

  @override
  Widget build(BuildContext context) {
    final contractsLeft = widget.session.getAvailableContractsForDeclarer(widget.playerNames[widget.declarerIndex]).length;
    final mandatoryDoubles = widget.session.mandatoryDoubles;
    final n = widget.playerNames.length;

    int doublesLeft(int defenderIdx) {
      int doubled = countDoublesInSession(widget.session, defenderIdx, widget.declarerIndex);
      if (doublesMatrix[defenderIdx][widget.declarerIndex] == 1) doubled++;
      return mandatoryDoubles - doubled;
    }

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final shouldPop = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(AppLocalizations.of(context)!.exitBiddingTitle),
            content: Text(AppLocalizations.of(context)!.exitBiddingContent),
            actions: [
              TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: Text(AppLocalizations.of(context)!.cancel)),
              TextButton(onPressed: () => Navigator.of(ctx).pop(true), child: Text(AppLocalizations.of(context)!.yes)),
            ],
          ),
        );
        if (shouldPop == true && context.mounted) Navigator.pop(context);
      },
      child: Scaffold(
        appBar: AppBar(title: Text(AppLocalizations.of(context)!.biddingPhase)),
        body: Column(
          children: [
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                contractIconWidget(widget.contractType, 24),
                const SizedBox(width: 8),
                Text(
                  contractName(widget.contractType, AppLocalizations.of(context)!),
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Expanded(
              child: Center(
                child: SizedBox(
                  width: 350,
                  height: 350,
                  child: Stack(
                    alignment: Alignment.center,
                    children: List.generate(n, (idx) {
                      final isCurrent = idx == currentPlayerIndex;
                      return Positioned(
                        top: idx == 0 ? 20 : null,
                        right: idx == 1 ? 20 : null,
                        bottom: idx == 2 ? 20 : null,
                        left: idx == 3 ? 20 : null,
                        child: Column(
                          children: [
                            Container(
                              decoration: isCurrent ? BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.orange, width: 3),
                                color: Colors.orange.withValues(alpha: 0.15),
                              ) : null,
                              padding: isCurrent ? const EdgeInsets.symmetric(horizontal: 14, vertical: 6) : EdgeInsets.zero,
                              child: Text(
                                widget.playerNames[idx],
                                style: TextStyle(
                                  fontSize: isCurrent ? 28 : 24,
                                  fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
                                  color: isCurrent ? Colors.orange : null,
                                ),
                              ),
                            ),
                            if (!isCurrent && hasBid[idx]) ...[
                              const SizedBox(height: 4),
                              Builder(builder: (context) {
                                List<String> doubledPlayers = [];
                                for (int j = 0; j < n; j++) {
                                  if (j == idx) continue;
                                  if (doublesMatrix[idx][j] == 1 || doublesMatrix[idx][j] == 2) {
                                    doubledPlayers.add(widget.playerNames[j]);
                                  }
                                }
                if (doubledPlayers.length == n - 1) {
                                  return Text(AppLocalizations.of(context)!.max, style: const TextStyle(fontSize: 14, color: Colors.red));
                                } else if (doubledPlayers.isNotEmpty) {
                                  return Text(doubledPlayers.join(', '), style: const TextStyle(fontSize: 14, color: Colors.red));
                                } else {
                                  return Text(AppLocalizations.of(context)!.pass, style: const TextStyle(fontSize: 14, color: Colors.green));
                                }
                              }),
                            ],
                          ],
                        ),
                      );
                    }),
                  ),
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(n, (targetIdx) {
                if (targetIdx == currentPlayerIndex) return const SizedBox.shrink();
                final state = doublesMatrix[currentPlayerIndex][targetIdx];
                final isDeclarer = currentPlayerIndex == widget.declarerIndex;
                final l = AppLocalizations.of(context)!;
                Widget actionWidget;
                if (isDeclarer) {
                  if (_canRedouble(currentPlayerIndex, targetIdx)) {
                    actionWidget = GestureDetector(
                      onTap: () => _toggleDouble(targetIdx),
                      child: _bidBox(widget.playerNames[targetIdx], l.pass, Colors.green),
                    );
                  } else if (doublesMatrix[currentPlayerIndex][targetIdx] == 2) {
                    actionWidget = GestureDetector(
                      onTap: () => _toggleDouble(targetIdx),
                      child: _bidBox(widget.playerNames[targetIdx], l.redouble, Colors.blue),
                    );
                  } else {
                    actionWidget = _bidBox(widget.playerNames[targetIdx], l.pass, Colors.green, faded: true);
                  }
                } else {
                  final mustDouble = (targetIdx == widget.declarerIndex) && (doublesLeft(currentPlayerIndex) == contractsLeft);
                  if (_canDouble(currentPlayerIndex, targetIdx)) {
                    if (mustDouble) {
                      actionWidget = _bidBox(widget.playerNames[targetIdx], l.double, Colors.red);
                    } else {
                      actionWidget = GestureDetector(
                        onTap: () => _toggleDouble(targetIdx),
                        child: _bidBox(widget.playerNames[targetIdx], state == 1 ? l.double : l.pass, state == 1 ? Colors.red : Colors.green),
                      );
                    }
                  } else if (_canRedouble(currentPlayerIndex, targetIdx)) {
                    final isRedoubled = doublesMatrix[currentPlayerIndex][targetIdx] == 2;
                    actionWidget = GestureDetector(
                      onTap: () => _toggleDouble(targetIdx),
                      child: _bidBox(widget.playerNames[targetIdx], isRedoubled ? l.redouble : l.pass, isRedoubled ? Colors.blue : Colors.green),
                    );
                  } else if (doublesMatrix[currentPlayerIndex][targetIdx] == 2) {
                    actionWidget = GestureDetector(
                      onTap: () => _toggleDouble(targetIdx),
                      child: _bidBox(widget.playerNames[targetIdx], l.redouble, Colors.blue),
                    );
                  } else if (doublesMatrix[currentPlayerIndex][targetIdx] == 1) {
                    actionWidget = GestureDetector(
                      onTap: () => _toggleDouble(targetIdx),
                      child: _bidBox(widget.playerNames[targetIdx], l.double, Colors.red),
                    );
                  } else {
                    actionWidget = _bidBox(widget.playerNames[targetIdx], l.pass, Colors.green, faded: true);
                  }
                }
                return actionWidget;
              }),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: _undoPlayer, child: Text(AppLocalizations.of(context)!.undo)),
                const SizedBox(width: 16),
                ElevatedButton(onPressed: _nextPlayer, child: Text(AppLocalizations.of(context)!.next)),
              ],
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _bidBox(String name, String label, Color color, {bool faded = false}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(color: color, width: faded ? 1 : 3),
        color: color.withValues(alpha: 0.15),
      ),
      child: Column(
        children: [
          Text(name),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(color: faded ? Colors.grey : color, fontWeight: faded ? FontWeight.normal : FontWeight.bold)),
        ],
      ),
    );
  }
}

class _BiddingSnapshot {
  final int playerIndex;
  final List<List<int>> doublesMatrix;
  _BiddingSnapshot({required this.playerIndex, required this.doublesMatrix});

  factory _BiddingSnapshot.fromSnapshot(_BiddingSnapshot snap) {
    return _BiddingSnapshot(
      playerIndex: snap.playerIndex,
      doublesMatrix: List.generate(snap.doublesMatrix.length, (i) => List<int>.from(snap.doublesMatrix[i])),
    );
  }
}
