# Suivi des corrections avant publication

## 🔴 CRITIQUE

- [x] 1. **key.properties exposé** — Ajouter `android/key.properties` au `.gitignore`
- [ ] 2. **Release signing non configurée** — Configurer la signing config release dans `build.gradle.kts`
- [ ] 3. **print('DEBUG:') en production** — Supprimer tous les `print('DEBUG:` de `game_session.dart`, `pick_contract_screen.dart`, `results_table_screen.dart`, `game_result_screen.dart`

## 🟠 IMPORTANT

- [ ] 4. **Description pubspec.yaml** — Remplacer "A new Flutter project." par une vraie description
- [ ] 5. **BarbuModel inutilisé** — Supprimer le Provider et le fichier `barbu_model.dart` si non utilisé
- [ ] 6. **ensureInitialized() manquant** — Ajouter `WidgetsFlutterBinding.ensureInitialized()` dans `main()`
- [ ] 7. **Noms de joueurs dupliqués** — Ajouter une validation dans `player_names_screen.dart`
- [ ] 8. **withOpacity deprecated** — Remplacer par `withValues(alpha:)` dans `contract_selection_screen.dart` et `results_table_screen.dart`

## 🟡 RECOMMANDÉ

- [ ] 9. **Politique de confidentialité** — Créer une page/URL (obligatoire Play Store)
- [ ] 10. **Back stack** — Nettoyer la pile de navigation après chaque contrat
- [ ] 11. **Tests unitaires** — Au minimum tester `GameSession`
- [ ] 12. **Icône adaptive Android** — Vérifier la config `flutter_launcher_icons.yaml`
- [ ] 13. **ProGuard/R8** — Ajouter les rules si nécessaire
- [ ] 14. **Metadata stores** — Screenshots, feature graphic, description
