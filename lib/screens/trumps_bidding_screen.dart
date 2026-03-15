import 'package:flutter/material.dart';
import '../widgets/haptic.dart';
import 'package:barbu_compagnon/l10n/app_localizations.dart';
import '../models/game_session.dart';
import '../models/contract_labels_helper.dart';
import '../models/type_of_game.dart';
import 'game_result_screen.dart';
import 'count_result_screen.dart';
import '../widgets/slide_fade_route.dart';

class TrumpsBiddingScreen extends StatefulWidget {
  final List<String> playerNames;
  final int declarerIndex;
  final int contractIndex;
  final List<List<int>> doublesMatrix;
  final GameSession session;

  const TrumpsBiddingScreen({
    super.key,
    required this.playerNames,
    required this.declarerIndex,
    required this.contractIndex,
    required this.doublesMatrix,
    required this.session,
  });

  @override
  State<TrumpsBiddingScreen> createState() => _TrumpsBiddingScreenState();
}

class _TrumpsBiddingScreenState extends State<TrumpsBiddingScreen> {
  late List<int> announcements;
  late List<int> defenders;
  bool declarerTurn = false;

  @override
  void initState() {
    super.initState();
    final n = widget.playerNames.length;
    defenders = [for (int i = 0; i < n; i++) if (i != widget.declarerIndex) i];
    announcements = List.filled(n, 0);
  }

  int get _defenderSum => defenders.fold(0, (sum, i) => sum + announcements[i]);
  int get _declarerAnnouncement => 13 - _defenderSum;

  void _accept() {
    Haptic.medium(context);
    final l = AppLocalizations.of(context)!;
    final scores = List<int>.generate(
      widget.playerNames.length,
      (i) => i == widget.declarerIndex
          ? _declarerAnnouncement * 5
          : announcements[i] * 5,
    );
    Navigator.push(
      context,
      slideFadeRoute(GameResultScreen(
          playerNames: widget.playerNames,
          contractScores: scores,
          doubles: widget.doublesMatrix,
          contractName: contractName(ContractType.trumps, l),
          contractType: ContractType.trumps,
          session: widget.session,
          onContinue: () {},
      )),
    );
  }

  void _refuse() {
    Haptic.medium(context);
    final l = AppLocalizations.of(context)!;
    final announcementsCopy = List<int>.from(announcements);
    announcementsCopy[widget.declarerIndex] = _declarerAnnouncement;
    Navigator.push(context, slideFadeRoute(CountResultScreenV2(
        playerNames: widget.playerNames,
        itemName: l.tricks,
        totalCount: 13,
        contractType: ContractType.trumps,
        contractIndex: widget.contractIndex,
        doublesMatrix: widget.doublesMatrix,
        session: widget.session,
        announcements: announcementsCopy,
    )));
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    if (declarerTurn) {
      return Scaffold(
        appBar: AppBar(title: Text(l.trumpsDeclarerTitle)),
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l.announcements, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              ...defenders.map((i) => Text('${widget.playerNames[i]}: ${announcements[i]}', style: const TextStyle(fontSize: 16))),
              const SizedBox(height: 16),
              Text(l.declarerYou(widget.playerNames[widget.declarerIndex], _declarerAnnouncement),
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const Spacer(),
              ElevatedButton(onPressed: _accept, child: Text(l.accept)),
              const SizedBox(height: 12),
              OutlinedButton(onPressed: _refuse, child: Text(l.refusePlay)),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(l.trumpsBiddingTitle)),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l.howManyTricks, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 24),
            ...defenders.map((i) {
              final remaining = 13 - _defenderSum + announcements[i];
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  children: [
                    SizedBox(width: 100, child: Text(widget.playerNames[i], style: const TextStyle(fontSize: 16))),
                    IconButton(
                      icon: const Icon(Icons.remove),
                      onPressed: announcements[i] > 0 ? () {
                        Haptic.selection(context);
                        setState(() => announcements[i]--);
                      } : null,
                    ),
                    SizedBox(width: 40, child: Center(child: Text('${announcements[i]}', style: const TextStyle(fontSize: 20)))),
                    IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: announcements[i] < remaining ? () {
                        Haptic.selection(context);
                        setState(() => announcements[i]++);
                      } : null,
                    ),
                  ],
                ),
              );
            }),
            const SizedBox(height: 16),
            Text(l.remainingFor(widget.playerNames[widget.declarerIndex], _declarerAnnouncement),
                style: const TextStyle(color: Colors.grey)),
            const Spacer(),
            ElevatedButton(onPressed: () => setState(() => declarerTurn = true), child: Text(l.done)),
          ],
        ),
      ),
    );
  }
}
