import 'package:flutter/material.dart';
import 'package:barbu_compagnon/l10n/app_localizations.dart';

class NoPlayScreen extends StatelessWidget {
  final String contractName;
  final VoidCallback onAcceptNoPlay;
  final VoidCallback onPlayAnyway;

  const NoPlayScreen({
    super.key,
    required this.contractName,
    required this.onAcceptNoPlay,
    required this.onPlayAnyway,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    
    return Scaffold(
      appBar: AppBar(title: Text(l.noPlayAutoTitle)),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Icon(
              Icons.info_outline,
              size: 64,
              color: Colors.blue,
            ),
            const SizedBox(height: 24),
            Text(
              contractName,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              l.noPlayAutoContent,
              style: const TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 48),
            ElevatedButton(
              onPressed: onAcceptNoPlay,
              child: Text(l.continueBtn),
            ),
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: onPlayAnyway,
              child: Text(l.playAnyway),
            ),
          ],
        ),
      ),
    );
  }
}