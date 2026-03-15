import 'dart:math';
import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import 'package:barbu_compagnon/l10n/app_localizations.dart';
import '../models/game_session.dart';
import '../models/session_storage.dart';
import 'results_table_screen.dart';
import 'home_screen.dart';
import '../widgets/slide_fade_route.dart';

class GameOverScreen extends StatefulWidget {
  final List<String> playerNames;
  final List<PlayedContract> playedContracts;

  const GameOverScreen({
    super.key,
    required this.playerNames,
    required this.playedContracts,
  });

  @override
  State<GameOverScreen> createState() => _GameOverScreenState();
}

class _GameOverScreenState extends State<GameOverScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _animController;
  late final Animation<double> _podiumAnim;
  late final ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    clearSession();

    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _podiumAnim = CurvedAnimation(parent: _animController, curve: Curves.easeOutBack);

    _confettiController = ConfettiController(duration: const Duration(seconds: 3));

    // Start animations after first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _animController.forward();
      _confettiController.play();
    });
  }

  @override
  void dispose() {
    _animController.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  List<int> _grandTotals() {
    final totals = List<int>.filled(widget.playerNames.length, 0);
    for (final contract in widget.playedContracts) {
      for (int i = 0; i < widget.playerNames.length; i++) {
        totals[i] += contract.scores[i];
      }
    }
    return totals;
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final totals = _grandTotals();
    final indices = List.generate(widget.playerNames.length, (i) => i);
    indices.sort((a, b) => totals[b].compareTo(totals[a]));

    const medals = ['🥇', '🥈', '🥉'];
    const medalColors = [Color(0xFFD4AF37), Color(0xFF9E9E9E), Color(0xFFCD7F32)];
    const podiumHeights = [140.0, 100.0, 70.0];
    final podiumOrder = [1, 0, 2];

    Widget podiumBlock(int rank) {
      final idx = indices[rank];
      final color = medalColors[rank];
      final targetHeight = podiumHeights[rank];
      return Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(medals[rank], style: const TextStyle(fontSize: 30)),
          const SizedBox(height: 4),
          Text(
            widget.playerNames[idx],
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: color),
          ),
          const SizedBox(height: 4),
          AnimatedBuilder(
            animation: _podiumAnim,
            builder: (context, child) => Container(
              width: 70,
              height: targetHeight * _podiumAnim.value,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.3),
                border: Border.all(color: color, width: 2),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
              ),
              alignment: Alignment.center,
              child: _podiumAnim.value > 0.5
                  ? Opacity(
                      opacity: ((_podiumAnim.value - 0.5) * 2).clamp(0.0, 1.0),
                      child: child,
                    )
                  : const SizedBox.shrink(),
            ),
            child: Text(
              '${totals[idx]}',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: color),
            ),
          ),
        ],
      );
    }

    return PopScope(
      canPop: false,
      child: Scaffold(
        body: Stack(
          children: [
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    const SizedBox(height: 16),
                    Text(l.gameOver, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 32),
                    SizedBox(
                      height: 220,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          for (final rank in podiumOrder)
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 6),
                              child: podiumBlock(rank),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
                    Text(l.finalRanking, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    ...List.generate(indices.length, (rank) {
                      final idx = indices[rank];
                      final medal = rank < medals.length ? '${medals[rank]} ' : '    ';
                      final color = rank < medalColors.length ? medalColors[rank] : Colors.grey;
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('$medal${widget.playerNames[idx]}', style: TextStyle(fontSize: 18, color: color, fontWeight: FontWeight.w600)),
                            Text('${totals[idx]}', style: TextStyle(fontSize: 18, color: color, fontWeight: FontWeight.w600)),
                          ],
                        ),
                      );
                    }),
                    const Spacer(),
                    OutlinedButton(
                      onPressed: () => Navigator.push(context, slideFadeRoute(ResultsTableScreen(
                          playerNames: widget.playerNames,
                          playedContracts: widget.playedContracts,
                      ))),
                      child: Text(l.viewFullResults),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () => Navigator.pushAndRemoveUntil(
                        context,
                        slideFadeRoute(const HomeScreen()),
                        (route) => false,
                      ),
                      child: Text(l.backToHome),
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ),
            // Confetti
            Align(
              alignment: Alignment.topCenter,
              child: ConfettiWidget(
                confettiController: _confettiController,
                blastDirection: pi / 2,
                emissionFrequency: 0.3,
                numberOfParticles: 8,
                maxBlastForce: 20,
                minBlastForce: 5,
                gravity: 0.2,
                colors: const [Color(0xFFD4AF37), Colors.red, Colors.blue, Colors.green, Colors.orange],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
