
enum ContractType {
  barbu,        // Avoid King of Hearts
  hearts,       // Avoid hearts
  tricks,       // Avoid tricks
  queens,       // Avoid queens
  lastTwo,      // Avoid last two tricks
  domino,       // Avoid first and last trick
  trumps        // Take as many tricks as possible
}

class ContractRule {
  final String name;
  final String description;
  final int? pointsPerTrick;
  final int? pointsPerQueen;
  final int? pointsPerHeart;
  final int? pointsPerNonAceHeart;
  final int? pointsAceOfHearts;
  final int? pointsKingOfHearts;
  final int? pointsLastTrick;
  final int? pointsSecondLastTrick;
  final List<int>? dominoScores; // 1st, 2nd, 3rd, 4th out
  final String scoringNote;
  final bool isPositive;
  final int? totalNegativePoints;

  const ContractRule({
    required this.name,
    required this.description,
    this.pointsPerTrick,
    this.pointsPerQueen,
    this.pointsPerHeart,
    this.pointsPerNonAceHeart,
    this.pointsAceOfHearts,
    this.pointsKingOfHearts,
    this.pointsLastTrick,
    this.pointsSecondLastTrick,
    this.dominoScores,
    required this.scoringNote,
    required this.isPositive,
    this.totalNegativePoints,
  });
}

class TypeOfGame {
  static const List<ContractType> contracts = [
    ContractType.barbu,
    ContractType.hearts,
    ContractType.tricks,
    ContractType.queens,
    ContractType.lastTwo,
    ContractType.domino,
    ContractType.trumps,
  ];

  static const List<ContractType> shortGameContracts = [
    ContractType.hearts,
    ContractType.tricks,
    ContractType.queens,
    ContractType.trumps,
  ];

  static const List<ContractType> positiveContracts = [
    ContractType.trumps,
    ContractType.domino,
  ];

  static const List<ContractType> negativeContracts = [
    ContractType.barbu,
    ContractType.hearts,
    ContractType.tricks,
    ContractType.queens,
    ContractType.lastTwo,
  ];

  /// Calculate the balancing coefficient for positive contracts
  static double calculateBalancingCoefficient(List<ContractType> selectedContracts) {
    double totalNegative = 0;
    double totalPositive = 0;
    
    for (final contract in selectedContracts) {
      final rule = rules[contract]!;
      if (rule.isPositive) {
        if (contract == ContractType.trumps) {
          totalPositive += 65; // 13 tricks * 5 pts
        } else if (contract == ContractType.domino) {
          totalPositive += 65; // Sum: 45+20+5-5 = 65
        }
      } else {
        totalNegative += (rule.totalNegativePoints ?? 0).abs();
      }
    }
    
    return totalPositive > 0 ? totalNegative / totalPositive : 1.0;
  }

  /// Apply balancing coefficient to positive contract scores
  static int applyBalancingCoefficient(int baseScore, ContractType contractType, double coefficient) {
    if (rules[contractType]?.isPositive == true) {
      return (baseScore * coefficient).round();
    }
    return baseScore;
  }

  static const Map<ContractType, ContractRule> rules = {
    ContractType.barbu: ContractRule(
      name: 'Barbu',
      description: 'Avoid taking the King of Hearts.',
      pointsKingOfHearts: -20,
      scoringNote: 'Whoever takes the King of Hearts loses 20 points.',
      isPositive: false,
      totalNegativePoints: -20,
    ),
    ContractType.trumps: ContractRule(
      name: 'Trumps',
      description: 'Take as many tricks as possible.',
      pointsPerTrick: 5,
      scoringNote: 'Each trick taken is +5 points.',
      isPositive: true,
    ),
    ContractType.tricks: ContractRule(
      name: 'Misere',
      description: 'Avoid taking tricks.',
      pointsPerTrick: -2,
      scoringNote: 'Each trick taken is -2 points.',
      isPositive: false,
      totalNegativePoints: -26,
    ),
    ContractType.queens: ContractRule(
      name: 'No Queens',
      description: 'Avoid taking queens.',
      pointsPerQueen: -6,
      scoringNote: 'Each queen taken is -6 points.',
      isPositive: false,
      totalNegativePoints: -24,
    ),
    ContractType.lastTwo: ContractRule(
      name: 'No Last Two',
      description: 'Avoid taking the last two tricks.',
      pointsSecondLastTrick: -10,
      pointsLastTrick: -20,
      scoringNote: 'Second to last trick: -10 points. Last trick: -20 points.',
      isPositive: false,
      totalNegativePoints: -30,
    ),
    ContractType.hearts: ContractRule(
      name: 'No Hearts',
      description: 'Avoid taking hearts.',
      pointsAceOfHearts: -6,
      pointsPerNonAceHeart: -2,
      scoringNote: 'Ace of Hearts: -6 points. Each other heart: -2 points.',
      isPositive: false,
      totalNegativePoints: -30,
    ),
    ContractType.domino: ContractRule(
      name: 'Dominoes',
      description: 'Go out as early as possible.',
      dominoScores: [45, 20, 5, -5],
      scoringNote: '1st out: +45, 2nd: +20, 3rd: +5, 4th: -5.',
      isPositive: true,
    ),
  };
}
