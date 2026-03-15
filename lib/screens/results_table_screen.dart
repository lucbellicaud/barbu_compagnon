import 'package:flutter/material.dart';
import 'package:barbu_compagnon/l10n/app_localizations.dart';
import '../models/game_session.dart';
import '../models/contract_labels_helper.dart';

class ResultsTableScreen extends StatefulWidget {
  final List<String> playerNames;
  final List<PlayedContract> playedContracts;
  final PlayedContract? highlightContract;

  const ResultsTableScreen({
    super.key,
    required this.playerNames,
    required this.playedContracts,
    this.highlightContract,
  });

  @override
  State<ResultsTableScreen> createState() => _ResultsTableScreenState();
}

class _ResultsTableScreenState extends State<ResultsTableScreen> {
  late final Set<String> _initiallyExpanded;

  @override
  void initState() {
    super.initState();
    _initiallyExpanded = widget.highlightContract != null
        ? {widget.highlightContract!.declarerName}
        : {};
  }

  @override
  Widget build(BuildContext context) {
    print('DEBUG: ResultsTableScreen - playedContracts: ${widget.playedContracts.map((c) => '${c.declarerName}-${c.contractType}').toList()}');
    
    // Group contracts by declarer
    Map<String, List<PlayedContract>> contractsByDeclarer = {};
    for (final contract in widget.playedContracts) {
      contractsByDeclarer.putIfAbsent(contract.declarerName, () => []).add(contract);
    }
    
    print('DEBUG: Contracts by declarer: ${contractsByDeclarer.map((k, v) => MapEntry(k, v.map((c) => c.contractType).toList()))}');

    // Calculate subtotals and grand totals
    Map<String, List<int>> subtotals = {};
    List<int> grandTotal = List.filled(widget.playerNames.length, 0);
    
    for (final declarer in widget.playerNames) {
      subtotals[declarer] = List.filled(widget.playerNames.length, 0);
      final contracts = contractsByDeclarer[declarer] ?? [];
      for (final contract in contracts) {
        for (int i = 0; i < widget.playerNames.length; i++) {
          subtotals[declarer]![i] += contract.scores[i];
          grandTotal[i] += contract.scores[i];
        }
      }
    }

    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.resultsTable)),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Text(AppLocalizations.of(context)!.contract, style: const TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      ...widget.playerNames.map((name) => Expanded(
                        flex: 1,
                        child: Center(child: Text(name, style: const TextStyle(fontWeight: FontWeight.bold))),
                      )),
                    ],
                  ),
                ),
                const Divider(height: 1),
                ...widget.playerNames.map((declarer) {
                  final contracts = contractsByDeclarer[declarer] ?? [];
                  return ExpansionTile(
                    initiallyExpanded: _initiallyExpanded.contains(declarer),
                    title: Text(AppLocalizations.of(context)!.declared(declarer), style: const TextStyle(fontWeight: FontWeight.bold)),
                    children: [
                      ...contracts.map((contract) {
                        final isHighlighted = widget.highlightContract != null &&
                            contract.contractType == widget.highlightContract!.contractType &&
                            contract.declarerName == widget.highlightContract!.declarerName;
                        return Container(
                          color: isHighlighted ? Colors.amber.withOpacity(0.25) : null,
                          padding: const EdgeInsets.symmetric(vertical: 2.0, horizontal: 4.0),
                          child: Row(
                            children: [
                              Expanded(
                                flex: 2,
                                child: Row(
                                  children: [
                                    contractIconWidget(contract.contractType, 24),
                                    const SizedBox(width: 4),
                                    Flexible(child: Text(contract.contractName)),
                                  ],
                                ),
                              ),
                              ...List.generate(widget.playerNames.length, (colIdx) {
                                final val = contract.scores[colIdx];
                                String display = val.toString();
                                // Show doubles indicator
                                if (colIdx != contract.declarerIndex && contract.doublesMatrix[colIdx][contract.declarerIndex] > 0) {
                                  display += ' *';
                                }
                                return Expanded(
                                  flex: 1,
                                  child: Center(child: Text(display)),
                                );
                              }),
                            ],
                          ),
                        );
                      }),
                      Container(
                        color: Colors.grey[100],
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 2.0, horizontal: 4.0),
                          child: Row(
                            children: [
                              Expanded(
                                flex: 2,
                                child: Text(AppLocalizations.of(context)!.subtotal, style: const TextStyle(fontWeight: FontWeight.bold)),
                              ),
                              ...List.generate(widget.playerNames.length, (colIdx) =>
                                Expanded(
                                  flex: 1,
                                  child: Center(child: Text(subtotals[declarer]![colIdx].toString(), style: const TextStyle(fontWeight: FontWeight.bold))),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                }),
                const SizedBox(height: 8),
              ],
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.amber[100],
              border: const Border(
                top: BorderSide(color: Colors.black26, width: 2),
              ),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Text(AppLocalizations.of(context)!.grandTotalLabel, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                ),
                ...List.generate(widget.playerNames.length, (colIdx) =>
                  Expanded(
                    flex: 1,
                    child: Center(child: Text(grandTotal[colIdx].toString(), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}