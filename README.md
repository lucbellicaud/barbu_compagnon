# Barbu Compagnon 🃏

Application compagnon pour le jeu de cartes **Barbu** (aussi appelé "Roi de Cœur"). Gère les scores, les enchères et le suivi de partie pour 4 joueurs.

## Fonctionnalités

- 🎮 Suivi complet d'une partie de Barbu (7 contrats × 4 joueurs)
- 📊 Tableau des scores en temps réel avec classement
- 🎯 Phase d'enchères (contres / surcontres)
- 🏆 Écran de fin de partie avec podium animé et confettis
- 🃏 Mode partie courte (4 contrats personnalisés avec coefficient d'équilibrage)
- 📖 Règles et conseils stratégiques intégrés pour chaque contrat
- 🌍 Disponible en français et anglais
- 💾 Sauvegarde automatique de la partie en cours

## Contrats supportés

| Contrat | Type | Description |
|---------|------|-------------|
| Barbu | Négatif | Éviter le Roi de Cœur (-20 pts) |
| Les cœurs | Négatif | Éviter les cœurs (-2 pts, As = -6 pts) |
| Misère | Négatif | Éviter les plis (-2 pts/pli) |
| Les dames | Négatif | Éviter les dames (-6 pts/dame) |
| Les deux der | Négatif | Éviter les 2 derniers plis (-10, -20 pts) |
| Ascenseur | Positif | Sortir en premier (+45, +20, +5, -5 pts) |
| Atout | Positif | Prendre un max de plis (+5 pts/pli) |

## Tech stack

- [Flutter](https://flutter.dev/) 3.9+
- Dart 3.9+
- Localisation via `flutter gen-l10n` (FR / EN)

## Démarrage rapide

```bash
flutter pub get
flutter gen-l10n
flutter run
```

## Licence

[MIT](LICENSE)
