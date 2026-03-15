import 'package:flutter/material.dart';
import 'package:barbu_compagnon/l10n/app_localizations.dart';
import '../models/type_of_game.dart';
import '../models/contract_labels_helper.dart';

class ContractSelectionScreen extends StatefulWidget {
  final List<String> playerNames;
  final String startingPlayer;
  final String orderType;
  final int mandatoryDoubles;
  final bool allowNoPlay;
  final bool allowTrumpsBidding;

  const ContractSelectionScreen({
    super.key,
    required this.playerNames,
    required this.startingPlayer,
    required this.orderType,
    required this.mandatoryDoubles,
    required this.allowNoPlay,
    required this.allowTrumpsBidding,
  });

  @override
  State<ContractSelectionScreen> createState() => _ContractSelectionScreenState();
}

class _ContractSelectionScreenState extends State<ContractSelectionScreen> {
  final Set<ContractType> selectedPositive = {ContractType.trumps};
  final Set<ContractType> selectedNegative = {ContractType.barbu, ContractType.lastTwo, ContractType.hearts};

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    
    return Scaffold(
      appBar: AppBar(title: Text(l.selectContractsTitle)),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(l.selectContractsContent, style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 24),
                  
                  Text(l.positiveContracts, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  ...TypeOfGame.positiveContracts.map((contract) => CheckboxListTile(
                    title: Row(
                      children: [
                        contractIconWidget(contract, 28),
                        const SizedBox(width: 8),
                        Text(contractName(contract, l)),
                      ],
                    ),
                    value: selectedPositive.contains(contract),
                    onChanged: (bool? value) {
                      setState(() {
                        if (value == true) {
                          selectedPositive.clear();
                          selectedPositive.add(contract);
                        } else {
                          selectedPositive.remove(contract);
                        }
                      });
                    },
                  )),
                  
                  const SizedBox(height: 24),
                  Text(l.negativeContracts, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  ...TypeOfGame.negativeContracts.map((contract) => CheckboxListTile(
                    title: Row(
                      children: [
                        contractIconWidget(contract, 28),
                        const SizedBox(width: 8),
                        Text(contractName(contract, l)),
                      ],
                    ),
                    value: selectedNegative.contains(contract),
                    onChanged: (bool? value) {
                      setState(() {
                        if (value == true) {
                          selectedNegative.add(contract);
                        } else {
                          selectedNegative.remove(contract);
                        }
                      });
                    },
                  )),
                  
                  const SizedBox(height: 24),
                  if (!_canProceed())
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.red.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.red.withValues(alpha: 0.3)),
                      ),
                      child: Text(
                        _getErrorMessage(l),
                        style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  if (_canProceed())
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.blue.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              l.balancingCoefficient(TypeOfGame.calculateBalancingCoefficient(
                                [...selectedNegative, ...selectedPositive]
                              ).toStringAsFixed(2)),
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.help_outline, size: 20),
                            onPressed: () => showDialog(
                              context: context,
                              builder: (ctx) => AlertDialog(
                                title: Text(l.coefficientExplanation),
                                content: Text(l.coefficientHelp),
                                actions: [TextButton(onPressed: () => Navigator.of(ctx).pop(), child: Text(l.ok))],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 100), // Space for fixed button
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(24.0),
            child: ElevatedButton(
              onPressed: _canProceed() ? () => _proceedToGame() : null,
              child: Text(l.startGame),
            ),
          ),
        ],
      ),
    );
  }

  bool _canProceed() {
    return selectedPositive.length == 1 && selectedNegative.length == 3;
  }

  String _getErrorMessage(AppLocalizations l) {
    if (selectedPositive.length != 1) {
      if (selectedPositive.isEmpty) {
        return l.mustSelectOnePositive;
      } else {
        return l.tooManyPositive(selectedPositive.length);
      }
    }
    if (selectedNegative.length != 3) {
      if (selectedNegative.length < 3) {
        return l.mustSelectThreeNegative;
      } else {
        return l.tooManyNegative(selectedNegative.length);
      }
    }
    return '';
  }

  void _proceedToGame() {
    final l = AppLocalizations.of(context)!;
    
    if (selectedPositive.length != 1) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l.mustSelectOnePositive))
      );
      return;
    }
    
    if (selectedNegative.length != 3) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l.mustSelectThreeNegative))
      );
      return;
    }

    final customContracts = [...selectedNegative, ...selectedPositive];
    
    // Navigate to game with custom contracts
    Navigator.pop(context, {
      'customContracts': customContracts,
    });
  }
}