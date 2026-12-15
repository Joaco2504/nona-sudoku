import '../models/sudoku_board.dart';
import '../models/sudoku_hint.dart';
import 'sudoku_solver.dart';

/// Motor de pistas educativas y análisis de mejor movimiento.
class SudokuHintEngine {
  const SudokuHintEngine({this._solver = const SudokuSolver()});

  final SudokuSolver _solver;

  /// Identifica el mejor movimiento lógico disponible y genera su explicación educativa.
  SudokuHint? findBestMove(SudokuBoard board) {
    if (board.isSolved) return null;

    final grid = [for (final c in board.cells) c.value];

    // 1. Si hay una celda completada por el jugador que contradice la solución, señalarla primero.
    for (var i = 0; i < 81; i++) {
      final cell = board.cells[i];
      if (!cell.isGiven && cell.value != 0 && cell.value != board.solutionAt(i)) {
        final correct = board.solutionAt(i);
        return SudokuHint(
          cellIndex: i,
          digit: correct,
          technique: HintTechnique.correctMistake,
          titleEs: 'Corregir número incorrecto',
          explanationEs:
              'En fila ${cell.row + 1}, columna ${cell.col + 1}, el ${cell.value} impide completar la solución única. El dígito correcto aquí es $correct.',
          supportCellIndices: _filledPeers(grid, i),
        );
      }
    }

    // 2. Naked Single (único candidato posible en la celda).
    for (var i = 0; i < 81; i++) {
      if (grid[i] != 0) continue;
      final mask = _solver.candidatesMaskForCell(grid, i);
      if (_bitCount(mask) == 1) {
        final digit = _bitToDigit(mask);
        final r = i ~/ 9;
        final c = i % 9;
        return SudokuHint(
          cellIndex: i,
          digit: digit,
          technique: HintTechnique.nakedSingle,
          titleEs: 'Candidato único en celda',
          explanationEs:
              'La celda (fila ${r + 1}, columna ${c + 1}) ya ve los otros ocho dígitos en su fila, columna o bloque, así que solo puede contener el $digit.',
          supportCellIndices: _filledPeers(grid, i),
        );
      }
    }

    // 3. Hidden Single en bloque 3x3.
    for (var b = 0; b < 9; b++) {
      final unit = _solver.boxIndices(b);
      final found = _findHiddenSingleInUnit(
        grid,
        unit,
        HintTechnique.hiddenSingleBox,
        'Candidato único en bloque',
        'En el bloque ${b + 1}, el dígito %d solo puede ubicarse en la fila %r, columna %c porque las demás celdas del bloque lo ven en sus filas o columnas.',
      );
      if (found != null) return found;
    }

    // 4. Hidden Single en fila.
    for (var r = 0; r < 9; r++) {
      final unit = _solver.rowIndices(r);
      final found = _findHiddenSingleInUnit(
        grid,
        unit,
        HintTechnique.hiddenSingleRow,
        'Candidato único en fila',
        'En la fila ${r + 1}, el dígito %d solo tiene una celda libre posible: columna %c.',
      );
      if (found != null) return found;
    }

    // 5. Hidden Single en columna.
    for (var c = 0; c < 9; c++) {
      final unit = _solver.colIndices(c);
      final found = _findHiddenSingleInUnit(
        grid,
        unit,
        HintTechnique.hiddenSingleCol,
        'Candidato único en columna',
        'En la columna ${c + 1}, el dígito %d solo cabe en la fila %r.',
      );
      if (found != null) return found;
    }

    // 6. Deducción lógica avanzada (celda con menor cantidad de candidatos MRV).
    var bestIdx = -1;
    var bestCount = 10;
    var bestMask = 0;
    for (var i = 0; i < 81; i++) {
      if (grid[i] != 0) continue;
      final mask = _solver.candidatesMaskForCell(grid, i);
      final count = _bitCount(mask);
      if (count > 0 && count < bestCount) {
        bestCount = count;
        bestIdx = i;
        bestMask = mask;
      }
    }
    if (bestIdx == -1) return null;

    final digit = board.solutionAt(bestIdx);
    final r = bestIdx ~/ 9;
    final c = bestIdx % 9;
    final candidatesList = _maskToDigits(bestMask).join(', ');
    return SudokuHint(
      cellIndex: bestIdx,
      digit: digit,
      technique: HintTechnique.logicalDeduction,
      titleEs: 'Deducción por eliminación',
      explanationEs:
          'La celda (fila ${r + 1}, columna ${c + 1}) está acotada a los candidatos {$candidatesList}. Por encadenamiento con el resto del tablero, la única opción consistente es $digit.',
      supportCellIndices: _filledPeers(grid, bestIdx),
    );
  }

  SudokuHint? _findHiddenSingleInUnit(
    List<int> grid,
    List<int> unit,
    HintTechnique technique,
    String title,
    String template,
  ) {
    for (var d = 1; d <= 9; d++) {
      final bit = 1 << (d - 1);
      var alreadyExists = false;
      var target = -1;
      var count = 0;
      for (final idx in unit) {
        if (grid[idx] == d) {
          alreadyExists = true;
          break;
        }
        if (grid[idx] == 0 && (_solver.candidatesMaskForCell(grid, idx) & bit) != 0) {
          target = idx;
          count++;
        }
      }
      if (!alreadyExists && count == 1 && target != -1) {
        final r = target ~/ 9;
        final c = target % 9;
        final text = template
            .replaceAll('%d', '$d')
            .replaceAll('%r', '${r + 1}')
            .replaceAll('%c', '${c + 1}');
        return SudokuHint(
          cellIndex: target,
          digit: d,
          technique: technique,
          titleEs: title,
          explanationEs: text,
          supportCellIndices: [
            for (final idx in unit)
              if (idx != target) idx,
          ],
        );
      }
    }
    return null;
  }

  List<int> _filledPeers(List<int> grid, int cellIndex) {
    return [
      for (final p in _solver.peerIndices(cellIndex))
        if (grid[p] != 0) p,
    ];
  }

  static int _bitCount(int v) {
    var count = 0;
    var x = v;
    while (x != 0) {
      x &= x - 1;
      count++;
    }
    return count;
  }

  static int _bitToDigit(int singleBit) {
    var d = 1;
    var x = singleBit;
    while (x > 1) {
      x >>= 1;
      d++;
    }
    return d;
  }

  static List<int> _maskToDigits(int mask) {
    return [
      for (var d = 1; d <= 9; d++)
        if ((mask & (1 << (d - 1))) != 0) d,
    ];
  }
}
