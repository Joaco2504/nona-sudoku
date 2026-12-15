/// Técnica lógica identificada para una pista educativa o mejor movimiento.
enum HintTechnique {
  correctMistake,
  nakedSingle,
  hiddenSingleBox,
  hiddenSingleRow,
  hiddenSingleCol,
  logicalDeduction,
}

/// Pista educativa generada por el motor lógico con explicación y celdas de apoyo.
class SudokuHint {
  const SudokuHint({
    required this.cellIndex,
    required this.digit,
    required this.technique,
    required this.titleEs,
    required this.explanationEs,
    required this.supportCellIndices,
  });

  final int cellIndex;
  final int digit;
  final HintTechnique technique;
  final String titleEs;
  final String explanationEs;

  /// Índices `0..80` de la fila, columna o bloque que respaldan la deducción.
  final List<int> supportCellIndices;

  int get row => cellIndex ~/ 9;
  int get col => cellIndex % 9;
}
