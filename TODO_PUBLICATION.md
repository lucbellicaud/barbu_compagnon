# Suivi des corrections avant publication

## 🔴 CRITIQUE

- [x] 1. **key.properties exposé** — Ajouter `android/key.properties` au `.gitignore`
- [x] 2. **Release signing non configurée** — Configurer la signing config release dans `build.gradle.kts`
- [x] 3. **print('DEBUG:') en production** — Supprimer tous les `print('DEBUG:` de `game_session.dart`, `pick_contract_screen.dart`, `results_table_screen.dart`, `game_result_screen.dart`, `bidding_phase_screen.dart`

## 🟠 IMPORTANT

- [x] 4. **Description pubspec.yaml** — Remplacer "A new Flutter project." par une vraie description
- [x] 5. **BarbuModel inutilisé** — Supprimé le Provider, le fichier `barbu_model.dart` et la dépendance `provider`
- [x] 6. **ensureInitialized() manquant** — Ajouter `WidgetsFlutterBinding.ensureInitialized()` dans `main()`
- [x] 7. **Noms de joueurs dupliqués** — Ajouter une validation dans `player_names_screen.dart`
- [x] 8. **withOpacity deprecated** — Remplacé par `withValues(alpha:)` + fix unused import, null check, toList (17→09 issues)

## 🟡 RECOMMANDÉ

- [x] 9. **Politique de confidentialité** — Créé `PRIVACY_POLICY.md` (FR/EN) — à héberger sur une URL publique pour le Play Store
- [x] 10. **Back stack** — Nettoyer la pile de navigation après chaque contrat
- [x] 11. **Tests unitaires** — 9 tests pour `GameSession` (state, scores, contrats, sérialisation, partie courte)
- [x] 12. **Icône adaptive Android** — Configé `flutter_launcher_icons.yaml` avec foreground + background blanc
- [x] 13. **ProGuard/R8** — Non nécessaire (Flutter gère R8 automatiquement, pas de plugins natifs complexes)
- [x] 14. **Metadata stores** — Screenshots (✓), feature graphic (✓), descriptions (✓) dans `STORE_DESCRIPTIONS.md`
