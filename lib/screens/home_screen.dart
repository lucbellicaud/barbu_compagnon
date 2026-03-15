import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:flutter_svg/flutter_svg.dart';
import 'package:barbu_compagnon/l10n/app_localizations.dart';
import '../models/game_session.dart';
import '../models/session_storage.dart';
import '../models/type_of_game.dart';
import 'player_names_screen.dart';
import 'pick_contract_screen.dart';
import '../widgets/slide_fade_route.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  GameSession? _savedSession;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _checkSavedSession();
  }

  Future<void> _checkSavedSession() async {
    final session = await loadSession();
    setState(() {
      _savedSession = session;
      _loading = false;
    });
  }

  Future<void> _resumeGame() async {
    final session = _savedSession!;
    Navigator.push(
      context,
      slideFadeRoute(PickContractScreen(
          declarerName: session.currentDeclarer,
          availableContracts: session.getAvailableContractsForDeclarer(session.currentDeclarer),
          playerNames: session.playerNames,
          session: session,
      )),
    );
  }

  Future<void> _newGame() async {
    final l = AppLocalizations.of(context)!;
    if (_savedSession != null) {
      final confirm = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(l.abandonTitle),
          content: Text(l.abandonContent),
          actions: [
            TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: Text(l.cancel)),
            TextButton(onPressed: () => Navigator.of(ctx).pop(true), child: Text(l.deleteAndStart)),
          ],
        ),
      );
      if (confirm != true) return;
      await clearSession();
    }
    if (!mounted) return;
    Navigator.push(context, slideFadeRoute(const PlayerNamesScreen()));
  }

  void _launchDebugGame() {
    final names = ['Alice', 'Bob', 'Charlie', 'Diana'];
    final session = GameSession(
      playerNames: names,
      orderType: 'one_player_all',
      startingPlayer: names[0],
      mandatoryDoubles: 2,
    );
    final contracts = TypeOfGame.contracts;
    final n = names.length;
    final emptyDoubles = List.generate(n, (_) => List.filled(n, 0));

    final debugScores = {
      0: [
        [-20, 0, 0, 0],
        [-8, -6, -14, -2],
        [-6, -8, -4, -8],
        [-6, -12, 0, -6],
        [0, -10, -20, 0],
        [45, 5, 20, -5],
        [25, 15, 10, 15],
      ],
      1: [
        [0, -20, 0, 0],
        [-4, -12, -6, -8],
        [-8, -4, -6, -8],
        [-12, 0, -6, -6],
        [-20, 0, -10, 0],
        [20, 45, -5, 5],
        [10, 25, 20, 10],
      ],
      2: [
        [0, 0, -20, 0],
        [-6, -2, -16, -6],
        [-4, -10, -2, -10],
        [0, -6, -12, -6],
        [0, 0, 0, -30],
        [5, -5, 45, 20],
        [15, 10, 30, 10],
      ],
      3: [
        [0, 0, 0, -20],
        [-2, -10, -4, -14],
        [-10, -6, -4, -6],
        [-6, -6, -6, -6],
        [-10, -20, 0, 0],
        [-5, 20, 5, 45],
      ],
    };

    for (int p = 0; p < n; p++) {
      session.currentDeclarerIndex = p;
      final scores = debugScores[p]!;
      for (int c = 0; c < scores.length; c++) {
        session.addPlayedContract(contracts[c], contracts[c].name, scores[c], emptyDoubles);
      }
    }
    session.currentDeclarerIndex = n - 1;
    Navigator.push(context, slideFadeRoute(PickContractScreen(
        declarerName: session.currentDeclarer,
        availableContracts: session.getAvailableContractsForDeclarer(session.currentDeclarer),
        playerNames: names,
        session: session,
    )));
  }

  Widget _buildGameSummary(AppLocalizations l) {
    final session = _savedSession!;
    final n = session.playerNames.length;
    final totals = List.generate(n, (i) => session.getGrandTotal(i));
    int leaderIdx = 0;
    for (int i = 1; i < n; i++) {
      if (totals[i] > totals[leaderIdx]) leaderIdx = i;
    }

    int contractsPerPlayer;
    if (session.isShortGame && session.customContracts.isNotEmpty) {
      contractsPerPlayer = session.customContracts.length;
    } else if (session.isShortGame) {
      contractsPerPlayer = TypeOfGame.shortGameContracts.length;
    } else {
      contractsPerPlayer = TypeOfGame.contracts.length;
    }
    final totalContracts = n * contractsPerPlayer;
    final played = session.playedContracts.length;

    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(horizontal: 32),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: _resumeGame,
        child: Padding(
          padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              session.playerNames.join(' · '),
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: totalContracts > 0 ? played / totalContracts : 0,
                minHeight: 8,
                backgroundColor: Colors.grey[300],
              ),
            ),
            const SizedBox(height: 6),
            Text(
              l.contractsPlayed(played, totalContracts),
              style: TextStyle(fontSize: 13, color: Colors.grey[600]),
            ),
            if (played > 0) ...[
              const SizedBox(height: 8),
              Text(
                '🥇 ${l.currentLeader(session.playerNames[leaderIdx], totals[leaderIdx])}',
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ],
          ],
        ),
      ),
      ),
    );
  }

  List<Widget> _buildSuitWatermarks() {
    return [
      // ♠ top-left area
      Positioned(
        top: 40, left: -15,
        child: _suitWidget('♠', Colors.black, -0.3),
      ),
      // ♥ top-right area
      Positioned(
        top: 100, right: -10,
        child: _suitWidget('♥', Colors.red, 0.2),
      ),
      // ♦ bottom-left area
      Positioned(
        bottom: 80, left: 20,
        child: _suitWidget('♦', Colors.red, -0.15),
      ),
      // ♣ bottom-right area
      Positioned(
        bottom: 20, right: -5,
        child: _suitWidget('♣', Colors.black, 0.25),
      ),
    ];
  }

  Widget _suitWidget(String symbol, Color color, double rotation) {
    return Transform.rotate(
      angle: rotation,
      child: Opacity(
        opacity: 0.05,
        child: Text(
          symbol,
          style: TextStyle(fontSize: 80, color: color),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    if (_loading) return const Scaffold(body: Center(child: CircularProgressIndicator()));

    return Scaffold(
      appBar: AppBar(),
      body: Stack(
        children: [
          // Suit watermarks
          ..._buildSuitWatermarks(),
          // Main content
          Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // App icon
                  SvgPicture.asset(
                    'assets/App icon.svg',
                    width: 120,
                    height: 120,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Barbu Compagnon',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[800],
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 32),
                  if (_savedSession != null) ...[
                    _buildGameSummary(l),
                    const SizedBox(height: 20),
                    FilledButton.icon(
                      onPressed: _resumeGame,
                      icon: const Icon(Icons.play_arrow),
                      label: Text(l.resume),
                    ),
                    const SizedBox(height: 10),
                    OutlinedButton(onPressed: _newGame, child: Text(l.newGame)),
                  ] else
                    ElevatedButton(onPressed: _newGame, child: Text(l.startNewGame)),
                  if (kDebugMode) ...[
                    const SizedBox(height: 24),
                    TextButton(
                      onPressed: _launchDebugGame,
                      child: const Text('🐛 Debug: dernier contrat', style: TextStyle(color: Colors.red)),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
