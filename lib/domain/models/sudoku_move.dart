/// Tipos de unidad completada que disparan un combo visual.
enum ComboType {
  row,
  col,
  box,
  digit,
}

class SudokuCombo {
  const SudokuCombo({
    required this.type,
    required this.unitIndex,
  });

  final ComboType type;

  /// Fila `0..8`, columna `0..8`, bloque `0..8` o dígito `1..9`.
  final int unitIndex;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is SudokuCombo &&
            other.type == type &&
            other.unitIndex == unitIndex);
  }

  @override
  int get hashCode => Object.hash(type, unitIndex);
}

/// Snapshot completo del tablero para permitir deshacer ilimitado incluyendo notas auto-borradas.
class BoardSnapshot {
  const BoardSnapshot({
    required this.values,
    required this.notesMasks,
    required this.mistakesCount,
  });

  final List<int> values;
  final List<int> notesMasks;
  final int mistakesCount;
}

/// Resultado de aplicar un movimiento sobre el tablero.
class MoveFeedback {
  const MoveFeedback({
    required this.applied,
    this.isConflict = false,
    this.conflictIndices = const <int>[],
    this.isWrongAgainstSolution = false,
    this.clearedNoteCells = const <int>[],
    this.combos = const <SudokuCombo>[],
    this.isVictory = false,
    this.isGameOver = false,
  });

  final bool applied;
  final bool isConflict;
  final List<int> conflictIndices;
  final bool isWrongAgainstSolution;
  final List<int> clearedNoteCells;
  final List<SudokuCombo> combos;
  final bool isVictory;
  final bool isGameOver;
}
