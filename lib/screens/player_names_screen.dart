import 'package:flutter/material.dart';
import 'package:barbu_compagnon/l10n/app_localizations.dart';
import 'game_order_screen.dart';
import '../widgets/slide_fade_route.dart';

class PlayerNamesScreen extends StatefulWidget {
  const PlayerNamesScreen({super.key});

  @override
  State<PlayerNamesScreen> createState() => _PlayerNamesScreenState();
}

class _PlayerNamesScreenState extends State<PlayerNamesScreen> {
  final TextEditingController northController = TextEditingController();
  final TextEditingController southController = TextEditingController();
  final TextEditingController eastController = TextEditingController();
  final TextEditingController westController = TextEditingController();

  @override
  void initState() {
    super.initState();
    assert(() {
      northController.text = 'A';
      eastController.text = 'B';
      southController.text = 'C';
      westController.text = 'D';
      return true;
    }());
  }

  @override
  void dispose() {
    northController.dispose();
    southController.dispose();
    eastController.dispose();
    westController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l.enterPlayerNames)),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: SizedBox(
                width: 350,
                height: 350,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        color: Colors.green[200],
                        border: Border.all(color: Colors.brown, width: 3),
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    Positioned(
                      top: 10, left: 60, right: 60,
                      child: SizedBox(width: 120, child: TextField(controller: northController, textAlign: TextAlign.center, decoration: InputDecoration(labelText: l.north))),
                    ),
                    Positioned(
                      bottom: 10, left: 60, right: 60,
                      child: SizedBox(width: 120, child: TextField(controller: southController, textAlign: TextAlign.center, decoration: InputDecoration(labelText: l.south))),
                    ),
                    Positioned(
                      left: 10,
                      child: SizedBox(width: 80, child: TextField(controller: westController, textAlign: TextAlign.center, decoration: InputDecoration(labelText: l.west))),
                    ),
                    Positioned(
                      right: 10,
                      child: SizedBox(width: 80, child: TextField(controller: eastController, textAlign: TextAlign.center, decoration: InputDecoration(labelText: l.east))),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 24.0),
            child: ElevatedButton(
              onPressed: () {
                if (northController.text.trim().isEmpty ||
                    southController.text.trim().isEmpty ||
                    eastController.text.trim().isEmpty ||
                    westController.text.trim().isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.pleaseEnterAllNames)));
                  return;
                }
                final playerNames = [
                  northController.text.trim(),
                  eastController.text.trim(),
                  southController.text.trim(),
                  westController.text.trim(),
                ];
                if (playerNames.length != playerNames.toSet().length) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.duplicateNames)));
                  return;
                }
                Navigator.push(context, slideFadeRoute(GameOrderScreen(playerNames: playerNames)));
              },
              child: Text(l.continueLabel),
            ),
          ),
        ],
      ),
    );
  }
}
