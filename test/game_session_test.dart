import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:barbu_compagnon/models/game_session.dart';
import 'package:barbu_compagnon/models/type_of_game.dart';

GameSession _makeSession({
  List<String> names = const ['A', 'B', 'C', 'D'],
  bool isShortGame = false,
  List<ContractType> customContracts = const [],
}) {
  return GameSession(
    playerNames: names,
    orderType: 'one_player_all',
    startingPlayer: names[0],
    mandatoryDoubles: 2,
    isShortGame: isShortGame,
    customContracts: customContracts,
  );
}

List<List<int>> _emptyDoubles(int n) =>
    List.generate(n, (_) => List.filled(n, 0));

void main() {
  setUp(() {
    WidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
  });

  group('GameSession', () {
    test('initial state', () {
      final s = _makeSession();
      expect(s.currentDeclarer, 'A');
      expect(s.playedContracts, isEmpty);
      expect(s.isGameOver, false);
    });

    test('addPlayedContract stores contract', () {
      final s = _makeSession();
      s.addPlayedContract(
        ContractType.barbu, 'Barbu', [-20, 0, 0, 0], _emptyDoubles(4),
      );
      expect(s.playedContracts.length, 1);
      expect(s.playedContracts.first.contractType, ContractType.barbu);
      expect(s.playedContracts.first.declarerName, 'A');
    });

    test('getGrandTotal sums all contracts', () {
      final s = _makeSession();
      s.addPlayedContract(
        ContractType.barbu, 'Barbu', [-20, 0, 0, 0], _emptyDoubles(4),
      );
      s.addPlayedContract(
        ContractType.hearts, 'Hearts', [-8, -6, -14, -2], _emptyDoubles(4),
      );
      expect(s.getGrandTotal(0), -28);
      expect(s.getGrandTotal(2), -14);
    });

    test('getAvailableContractsForDeclarer excludes played', () {
      final s = _makeSession();
      final all = TypeOfGame.contracts;
      expect(s.getAvailableContractsForDeclarer('A'), all);

      s.addPlayedContract(
        ContractType.barbu, 'Barbu', [-20, 0, 0, 0], _emptyDoubles(4),
      );
      final available = s.getAvailableContractsForDeclarer('A');
      expect(available, isNot(contains(ContractType.barbu)));
      expect(available.length, all.length - 1);
    });

    test('advanceDeclarer moves to next when all contracts played', () {
      final s = _makeSession();
      for (final c in TypeOfGame.contracts) {
        s.addPlayedContract(c, c.name, [0, 0, 0, 0], _emptyDoubles(4));
      }
      s.advanceDeclarer();
      expect(s.currentDeclarer, 'B');
    });

    test('isGameOver true when all players finished', () {
      final s = _makeSession();
      for (int p = 0; p < 4; p++) {
        s.currentDeclarerIndex = p;
        for (final c in TypeOfGame.contracts) {
          s.addPlayedContract(c, c.name, [0, 0, 0, 0], _emptyDoubles(4));
        }
      }
      expect(s.isGameOver, true);
    });

    test('isGameOver false when contracts remain', () {
      final s = _makeSession();
      s.addPlayedContract(
        ContractType.barbu, 'Barbu', [0, 0, 0, 0], _emptyDoubles(4),
      );
      expect(s.isGameOver, false);
    });

    test('serialization roundtrip', () {
      final s = _makeSession();
      s.addPlayedContract(
        ContractType.barbu, 'Barbu', [-20, 0, 0, 0], _emptyDoubles(4),
      );
      s.addPlayedContract(
        ContractType.trumps, 'Trumps', [25, 15, 10, 15], _emptyDoubles(4),
      );

      final json = s.toJson();
      final restored = GameSession.fromJson(json);

      expect(restored.playerNames, s.playerNames);
      expect(restored.currentDeclarerIndex, s.currentDeclarerIndex);
      expect(restored.playedContracts.length, 2);
      expect(restored.getGrandTotal(0), s.getGrandTotal(0));
    });

    test('short game with custom contracts', () {
      final custom = [
        ContractType.barbu,
        ContractType.hearts,
        ContractType.tricks,
        ContractType.trumps,
      ];
      final s = _makeSession(isShortGame: true, customContracts: custom);
      expect(s.getAvailableContractsForDeclarer('A'), custom);
      expect(s.balancingCoefficient, isNot(1.0));
    });
  });
}
