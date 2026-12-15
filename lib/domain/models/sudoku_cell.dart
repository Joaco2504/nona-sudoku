/// Representa una celda inmutable del tablero 9x9 de Sudoku.
class SudokuCell {
  const SudokuCell({
    required this.index,
    required this.value,
    required this.isGiven,
    this.notesMask = 0,
  });

  /// Índice lineal `0..80`.
  final int index;

  /// Valor actual (`0` = vacía, `1..9` = dígito colocado).
  final int value;

  /// Verdadero si pertenece al enunciado inicial (no editable).
  final bool isGiven;

  /// Máscara de bits para candidatos `1..9` en subgrilla 3x3 (`bit = 1 << (d - 1)`).
  final int notesMask;

  int get row => index ~/ 9;
  int get col => index % 9;
  int get box => (row ~/ 3) * 3 + (col ~/ 3);

  bool get isEmpty => value == 0;
  bool get isFilled => value != 0;

  bool hasNote(int digit) {
    if (digit < 1 || digit > 9) return false;
    return (notesMask & (1 << (digit - 1))) != 0;
  }

  /// Lista ordenada de notas activas `1..9`.
  List<int> get notes {
    final result = <int>[];
    for (var d = 1; d <= 9; d++) {
      if (hasNote(d)) result.add(d);
    }
    return List.unmodifiable(result);
  }

  SudokuCell copyWith({
    int? value,
    bool? isGiven,
    int? notesMask,
  }) {
    return SudokuCell(
      index: index,
      value: value ?? this.value,
      isGiven: isGiven ?? this.isGiven,
      notesMask: notesMask ?? this.notesMask,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is SudokuCell &&
            other.index == index &&
            other.value == value &&
            other.isGiven == isGiven &&
            other.notesMask == notesMask);
  }

  @override
  int get hashCode => Object.hash(index, value, isGiven, notesMask);
}
