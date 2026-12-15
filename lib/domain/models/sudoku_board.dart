import 'sudoku_cell.dart';

/// Tablero completo 9x9 inmutable con enunciado, solución y notas por celda.
class SudokuBoard {
  SudokuBoard({
    required List<SudokuCell> cells,
    required this.puzzleGrid,
    required this.solutionGrid,
  }) : assert(cells.length == 81),
       assert(puzzleGrid.length == 81),
       assert(solutionGrid.length == 81),
       cells = List<SudokuCell>.unmodifiable(cells);

  /// Crea un tablero inicial a partir de cadenas de 81 dígitos (`0` = vacío).
  factory SudokuBoard.fromStrings({
    required String puzzleGrid,
    required String solutionGrid,
    String? currentGrid,
    Map<String, dynamic>? notesJson,
  }) {
    final activeGrid = currentGrid ?? puzzleGrid;
    assert(puzzleGrid.length == 81);
    assert(solutionGrid.length == 81);
    assert(activeGrid.length == 81);

    final parsedNotes = notesFromJsonMap(notesJson ?? const <String, dynamic>{});
    final builtCells = List<SudokuCell>.generate(81, (i) {
      final givenVal = int.parse(puzzleGrid[i]);
      final currentVal = int.parse(activeGrid[i]);
      return SudokuCell(
        index: i,
        value: currentVal,
        isGiven: givenVal != 0,
        notesMask: currentVal == 0 ? (parsedNotes[i] ?? 0) : 0,
      );
    });

    return SudokuBoard(
      cells: builtCells,
      puzzleGrid: puzzleGrid,
      solutionGrid: solutionGrid,
    );
  }

  final List<SudokuCell> cells;
  final String puzzleGrid;
  final String solutionGrid;

  SudokuCell cellAt(int index) => cells[index];

  int solutionAt(int index) => int.parse(solutionGrid[index]);

  /// Cadena de 81 caracteres con el estado actual del tablero.
  String get currentGridString => cells.map((c) => c.value).join();

  int get emptyCellsCount => cells.where((c) => c.isEmpty).length;

  /// Verdadero cuando todas las celdas coinciden exactamente con [solutionGrid].
  bool get isSolved {
    for (var i = 0; i < 81; i++) {
      if (cells[i].value != solutionAt(i)) return false;
    }
    return true;
  }

  /// Cantidad restante por colocar de cada dígito `1..9` respecto a la solución.
  Map<int, int> get remainingCounts {
    final counts = <int, int>{for (var d = 1; d <= 9; d++) d: 9};
    for (final cell in cells) {
      if (cell.value >= 1 && cell.value <= 9) {
        counts[cell.value] = (counts[cell.value]! - 1).clamp(0, 9);
      }
    }
    return Map<int, int>.unmodifiable(counts);
  }

  /// Serializa notas activas al formato `{"<cellIndex>": [1, 4, 7]}` compatible con `notes_json`.
  Map<String, List<int>> notesToJsonMap() {
    final map = <String, List<int>>{};
    for (final cell in cells) {
      if (cell.notesMask != 0) {
        map['${cell.index}'] = cell.notes;
      }
    }
    return map;
  }

  static Map<int, int> notesFromJsonMap(Map<String, dynamic> raw) {
    final result = <int, int>{};
    for (final entry in raw.entries) {
      final index = int.tryParse(entry.key);
      if (index == null || index < 0 || index >= 81) continue;
      final list = entry.value;
      if (list is List) {
        var mask = 0;
        for (final item in list) {
          final digit = item is int ? item : int.tryParse('$item');
          if (digit != null && digit >= 1 && digit <= 9) {
            mask |= 1 << (digit - 1);
          }
        }
        if (mask != 0) result[index] = mask;
      }
    }
    return result;
  }

  SudokuBoard replaceCells(List<SudokuCell> updatedCells) {
    return SudokuBoard(
      cells: updatedCells,
      puzzleGrid: puzzleGrid,
      solutionGrid: solutionGrid,
    );
  }
}
