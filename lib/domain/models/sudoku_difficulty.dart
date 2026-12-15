/// Niveles de dificultad oficiales de Nona Sudoku y sus reglas de progresión.
enum SudokuDifficulty {
  easy(
    id: 'easy',
    labelEs: 'Fácil',
    winXp: 25,
    requiredLevel: 1,
    minClues: 38,
    maxClues: 42,
  ),
  medium(
    id: 'medium',
    labelEs: 'Medio',
    winXp: 50,
    requiredLevel: 3,
    minClues: 32,
    maxClues: 36,
  ),
  hard(
    id: 'hard',
    labelEs: 'Difícil',
    winXp: 90,
    requiredLevel: 6,
    minClues: 28,
    maxClues: 31,
  ),
  expert(
    id: 'expert',
    labelEs: 'Experto',
    winXp: 140,
    requiredLevel: 10,
    minClues: 25,
    maxClues: 27,
  ),
  master(
    id: 'master',
    labelEs: 'Maestro',
    winXp: 200,
    requiredLevel: 15,
    minClues: 23,
    maxClues: 25,
  ),
  extreme(
    id: 'extreme',
    labelEs: 'Extremo',
    winXp: 280,
    requiredLevel: 20,
    minClues: 21,
    maxClues: 24,
  );

  const SudokuDifficulty({
    required this.id,
    required this.labelEs,
    required this.winXp,
    required this.requiredLevel,
    required this.minClues,
    required this.maxClues,
  });

  final String id;
  final String labelEs;
  final int winXp;
  final int requiredLevel;
  final int minClues;
  final int maxClues;

  /// Devuelve si esta dificultad es igual o superior a [other].
  bool isAtLeast(SudokuDifficulty other) => index >= other.index;

  static SudokuDifficulty fromId(String id) {
    return SudokuDifficulty.values.firstWhere(
      (d) => d.id == id,
      orElse: () => SudokuDifficulty.easy,
    );
  }
}
