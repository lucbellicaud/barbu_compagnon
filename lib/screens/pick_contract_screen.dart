import 'package:flutter/material.dart';
import '../widgets/haptic.dart';
import 'package:barbu_compagnon/l10n/app_localizations.dart';
import '../models/type_of_game.dart';
import '../models/game_session.dart';
import '../models/contract_labels_helper.dart';
import 'bidding_phase_screen.dart';
import 'contract_help_screen.dart';
import '../widgets/slide_fade_route.dart';

class PickContractScreen extends StatelessWidget {
  final String declarerName;
  final List<ContractType> availableContracts;
  final List<String> playerNames;
  final GameSession session;

  const PickContractScreen({
    super.key,
    required this.declarerName,
    required this.availableContracts,
    required this.playerNames,
    required this.session,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    
    print('DEBUG: PickContractScreen - session has ${session.playedContracts.length} played contracts');
    print('DEBUG: PickContractScreen - available contracts: $availableContracts');
    
    return PopScope(
      canPop: session.playedContracts.isEmpty, // Allow normal back if contracts played
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        
        // Only show dialog if no contracts played yet (first contract)
        final shouldPop = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(l.exitContractTitle),
            content: Text(l.exitContractContent),
            actions: [
              TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: Text(l.cancel)),
              TextButton(onPressed: () => Navigator.of(ctx).pop(true), child: Text(l.yes)),
            ],
          ),
        );
        if (shouldPop == true && context.mounted) Navigator.pop(context);
      },
      child: Scaffold(
        appBar: AppBar(title: Text(l.pickContract)),
        body: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Progress indicator
              Builder(builder: (context) {
                int contractsPerPlayer;
                if (session.isShortGame && session.customContracts.isNotEmpty) {
                  contractsPerPlayer = session.customContracts.length;
                } else if (session.isShortGame) {
                  contractsPerPlayer = TypeOfGame.shortGameContracts.length;
                } else {
                  contractsPerPlayer = TypeOfGame.contracts.length;
                }
                final totalContracts = playerNames.length * contractsPerPlayer;
                final played = session.playedContracts.length;
                return Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                        value: totalContracts > 0 ? played / totalContracts : 0,
                        minHeight: 10,
                        backgroundColor: Colors.grey[300],
                        valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      l.progressLabel(played, totalContracts),
                      style: const TextStyle(fontSize: 13, color: Colors.grey),
                    ),
                  ],
                );
              }),
              const SizedBox(height: 16),
              Text(l.chooseContract(declarerName), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 24),
              ...availableContracts.map((contract) {
                return Card(
                  child: ListTile(
                    leading: contractIconWidget(contract, 28),
                    title: Row(
                      children: [
                        Expanded(child: Text(contractName(contract, l))),
                        IconButton(
                          icon: const Icon(Icons.help_outline),
                          tooltip: l.showRulesTips,
                          onPressed: () => Navigator.push(context, slideFadeRoute(
                            ContractHelpScreen(contractType: contract, contractName: contractName(contract, l)),
                          )),
                        ),
                      ],
                    ),
                    onTap: () {
                      Haptic.medium(context);
                      print('DEBUG: User selected contract: $contract');
                      final declarerIdx = playerNames.indexOf(declarerName);
                      final isPositive = TypeOfGame.rules[contract]?.isPositive ?? false;
                      Navigator.push(context, slideFadeRoute(BiddingPhaseScreen(
                          playerNames: playerNames,
                          declarerIndex: declarerIdx,
                          contractType: contract,
                          isPositive: isPositive,
                          session: session,
                      )));
                    },
                  ),
                );
              }).toList(),
            ],
          ),
        ),
      ),
    );
  }
}
