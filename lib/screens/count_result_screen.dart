import 'package:flutter/material.dart';
import '../widgets/haptic.dart';
import 'package:barbu_compagnon/l10n/app_localizations.dart';
import 'game_result_screen.dart';
import '../models/type_of_game.dart';
import '../models/game_session.dart';
import '../models/contract_labels_helper.dart';
import '../widgets/slide_fade_route.dart';

class CountResultScreenV2 extends StatefulWidget {
  final List<String> playerNames;
  final String itemName;
  final int totalCount;
  final ContractType contractType;
  final int contractIndex;
  final List<List<int>> doublesMatrix;
  final GameSession session;
  final List<int>? announcements;

  const CountResultScreenV2({
    super.key,
    required this.playerNames,
    required this.itemName,
    required this.totalCount,
    required this.contractType,
    required this.contractIndex,
    required this.doublesMatrix,
    required this.session,
    this.announcements,
  });

  @override
  State<CountResultScreenV2> createState() => _CountResultScreenV2State();
}

class _CountResultScreenV2State extends State<CountResultScreenV2> {
  late List<int> counts;
  String? error;

  @override
  void initState() {
    super.initState();
    counts = List.filled(widget.playerNames.length, 0);
  }

  void _submit() {
    Haptic.medium(context);
    final l = AppLocalizations.of(context)!;
    final sum = counts.fold(0, (a, b) => a + b);
    if (sum != widget.totalCount) {
      setState(() { error = l.totalMustBe(widget.totalCount, widget.itemName); });
      return;
    }
    List<int> scores;
    final rule = TypeOfGame.rules[widget.contractType]!;
    switch (widget.contractType) {
      case ContractType.trumps:
        if (widget.announcements != null) {
          scores = List<int>.generate(
            widget.playerNames.length,
            (i) => (2 * counts[i] - widget.announcements![i]) * 5,
          );
        } else {
          scores = List<int>.generate(widget.playerNames.length, (i) => counts[i] * rule.pointsPerTrick!);
        }
        break;
      case ContractType.tricks:
        scores = List<int>.generate(widget.playerNames.length, (i) => counts[i] * rule.pointsPerTrick!);
        break;
      case ContractType.hearts:
        scores = List<int>.generate(widget.playerNames.length, (i) => counts[i] * rule.pointsPerNonAceHeart!);
        break;
      case ContractType.queens:
        scores = List<int>.generate(widget.playerNames.length, (i) => counts[i] * rule.pointsPerQueen!);
        break;
      default:
        scores = List<int>.filled(widget.playerNames.length, 0);
    }
    Navigator.push(
      context,
      slideFadeRoute(GameResultScreen(
          playerNames: widget.playerNames,
          contractScores: scores,
          doubles: widget.doublesMatrix,
          contractName: contractName(widget.contractType, l),
          contractType: widget.contractType,
          session: widget.session,
          onContinue: () {},
          announcements: widget.announcements,
          actualTricks: widget.announcements != null ? List<int>.from(counts) : null,
      )),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.countResult(widget.itemName))),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(AppLocalizations.of(context)!.enterCount(widget.itemName), style: const TextStyle(fontSize: 18)),
            if (widget.contractType == ContractType.hearts)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(AppLocalizations.of(context)!.aceOfHeartsWarning, style: const TextStyle(color: Colors.orange, fontWeight: FontWeight.bold)),
              ),
            const SizedBox(height: 24),
            ...List.generate(widget.playerNames.length, (i) => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(width: 100, child: Text(widget.playerNames[i], style: const TextStyle(fontSize: 18))),
                IconButton(
                  icon: const Icon(Icons.remove),
                  onPressed: () {
                    Haptic.selection(context);
                    setState(() {
                      if (counts[i] > 0) {
                        counts[i]--;
                      } else {
                        int others = 0;
                        for (int j = 0; j < counts.length; j++) {
                          if (j != i) others += counts[j];
                        }
                        final maxVal = widget.totalCount - others;
                        counts[i] = maxVal > 0 ? maxVal : 0;
                      }
                    });
                  },
                ),
                SizedBox(
                  width: 40,
                  child: Center(child: Text('${counts[i]}', style: const TextStyle(fontSize: 18))),
                ),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    Haptic.selection(context);
                    setState(() {
                      if (counts[i] >= widget.totalCount) {
                        counts[i] = 0;
                      } else {
                        counts[i]++;
                      }
                    });
                  },
                ),
              ],
            )),
            if (error != null) ...[
              const SizedBox(height: 16),
              Text(error!, style: const TextStyle(color: Colors.red)),
            ],
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: _submit,
              child: Text(AppLocalizations.of(context)!.submit),
            ),
          ],
        ),
      ),
    );
  }
}
