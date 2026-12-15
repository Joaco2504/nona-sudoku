import 'deterministic_random.dart';

/// Solver de Sudoku basado en máscaras de bits y heurística MRV.
/// Verifica unicidad de solución, conflictos y candidatos por celda en Dart puro.
class SudokuSolver {
  const SudokuSolver();

  static final List<List<int>> _rowIndices = List<List<int>>.unmodifiable(
    List.generate(9, (r) => List<int>.unmodifiable(List.generate(9, (c) => r * 9 + c))),
  );

  static final List<List<int>> _colIndices = List<List<int>>.unmodifiable(
    List.generate(9, (c) => List<int>.unmodifiable(List.generate(9, (r) => r * 9 + c))),
  );

  static final List<List<int>> _boxIndices = List<List<int>>.unmodifiable(
    List.generate(9, (b) {
      final br = (b ~/ 3) * 3;
      final bc = (b % 3) * 3;
      return List<int>.unmodifiable([
        for (var dr = 0; dr < 3; dr++)
          for (var dc = 0; dc < 3; dc++) (br + dr) * 9 + (bc + dc),
      ]);
    }),
  );

  static final List<List<int>> _peerIndices = List<List<int>>.unmodifiable(
    List.generate(81, (idx) {
      final r = idx ~/ 9;
      final c = idx % 9;
      final b = (r ~/ 3) * 3 + (c ~/ 3);
      final set = <int>{
        ..._rowIndices[r],
        ..._colIndices[c],
        ..._boxIndices[b],
      }..remove(idx);
      final sorted = set.toList()..sort();
      return List<int>.unmodifiable(sorted);
    }),
  );

  List<int> rowIndices(int row) => _rowIndices[row];
  List<int> colIndices(int col) => _colIndices[col];
  List<int> boxIndices(int box) => _boxIndices[box];
  List<int> peerIndices(int cellIndex) => _peerIndices[cellIndex];

  /// Devuelve los índices de todas las celdas que presentan conflicto directo (duplicado en fila, columna o bloque).
  List<int> findConflictIndices(List<int> grid) {
    assert(grid.length == 81);
    final conflicts = <int>{};
    for (var i = 0; i < 81; i++) {
      final v = grid[i];
      if (v == 0) continue;
      for (final peer in _peerIndices[i]) {
        if (grid[peer] == v) {
          conflicts.add(i);
          conflicts.add(peer);
        }
      }
    }
    final result = conflicts.toList()..sort();
    return result;
  }

  /// Devuelve los índices de celdas hermanas que ya contienen [digit] respecto a [cellIndex].
  List<int> findConflictsForCell(List<int> grid, int cellIndex, int digit) {
    if (digit < 1 || digit > 9) return const <int>[];
    final result = <int>[];
    for (final peer in _peerIndices[cellIndex]) {
      if (grid[peer] == digit) {
        result.add(peer);
      }
    }
    return result;
  }

  /// Máscara de bits de candidatos legales para [cellIndex] en [grid].
  int candidatesMaskForCell(List<int> grid, int cellIndex) {
    if (grid[cellIndex] != 0) return 0;
    var used = 0;
    for (final peer in _peerIndices[cellIndex]) {
      final v = grid[peer];
      if (v >= 1 && v <= 9) {
        used |= 1 << (v - 1);
      }
    }
    return (~used) & 0x1FF;
  }

  /// Verifica si [grid] es una solución completa y válida de Sudoku 9x9.
  bool isValidCompleteGrid(List<int> grid) {
    if (grid.length != 81) return false;
    for (final v in grid) {
      if (v < 1 || v > 9) return false;
    }
    return findConflictIndices(grid).isEmpty;
  }

  /// Cuenta cuántas soluciones válidas tiene [grid], deteniéndose al alcanzar [limit].
  int countSolutions(List<int> grid, {int limit = 2}) {
    if (grid.length != 81) return 0;

    final rowMask = List<int>.filled(9, 0);
    final colMask = List<int>.filled(9, 0);
    final boxMask = List<int>.filled(9, 0);
    final work = List<int>.from(grid);

    for (var i = 0; i < 81; i++) {
      final v = work[i];
      if (v == 0) continue;
      if (v < 1 || v > 9) return 0;
      final bit = 1 << (v - 1);
      final r = i ~/ 9;
      final c = i % 9;
      final b = (r ~/ 3) * 3 + (c ~/ 3);
      if ((rowMask[r] & bit) != 0 ||
          (colMask[c] & bit) != 0 ||
          (boxMask[b] & bit) != 0) {
        return 0;
      }
      rowMask[r] |= bit;
      colMask[c] |= bit;
      boxMask[b] |= bit;
    }

    var count = 0;

    void search() {
      if (count >= limit) return;

      var bestIdx = -1;
      var bestMask = 0;
      var bestCount = 10;

      for (var i = 0; i < 81; i++) {
        if (work[i] != 0) continue;
        final r = i ~/ 9;
        final c = i % 9;
        final b = (r ~/ 3) * 3 + (c ~/ 3);
        final avail = (~(rowMask[r] | colMask[c] | boxMask[b])) & 0x1FF;
        final cCount = _bitCount(avail);
        if (cCount == 0) return;
        if (cCount < bestCount) {
          bestCount = cCount;
          bestIdx = i;
          bestMask = avail;
          if (cCount == 1) break;
        }
      }

      if (bestIdx == -1) {
        count++;
        return;
      }

      final r = bestIdx ~/ 9;
      final c = bestIdx % 9;
      final b = (r ~/ 3) * 3 + (c ~/ 3);

      var mask = bestMask;
      while (mask != 0) {
        final bit = mask & -mask;
        mask ^= bit;
        final digit = _bitToDigit(bit);

        work[bestIdx] = digit;
        rowMask[r] |= bit;
        colMask[c] |= bit;
        boxMask[b] |= bit;

        search();

        work[bestIdx] = 0;
        rowMask[r] ^= bit;
        colMask[c] ^= bit;
        boxMask[b] ^= bit;

        if (count >= limit) return;
      }
    }

    search();
    return count;
  }

  /// Verdadero únicamente si el tablero tiene exactamente 1 solución válida.
  bool hasUniqueSolution(List<int> grid) => countSolutions(grid, limit: 2) == 1;

  /// Resuelve el tablero; devuelve `null` si no tiene solución.
  List<int>? solve(List<int> grid, {DeterministicRandom? random}) {
    if (grid.length != 81) return null;

    final rowMask = List<int>.filled(9, 0);
    final colMask = List<int>.filled(9, 0);
    final boxMask = List<int>.filled(9, 0);
    final work = List<int>.from(grid);

    for (var i = 0; i < 81; i++) {
      final v = work[i];
      if (v == 0) continue;
      if (v < 1 || v > 9) return null;
      final bit = 1 << (v - 1);
      final r = i ~/ 9;
      final c = i % 9;
      final b = (r ~/ 3) * 3 + (c ~/ 3);
      if ((rowMask[r] & bit) != 0 ||
          (colMask[c] & bit) != 0 ||
          (boxMask[b] & bit) != 0) {
        return null;
      }
      rowMask[r] |= bit;
      colMask[c] |= bit;
      boxMask[b] |= bit;
    }

    bool search() {
      var bestIdx = -1;
      var bestMask = 0;
      var bestCount = 10;

      for (var i = 0; i < 81; i++) {
        if (work[i] != 0) continue;
        final r = i ~/ 9;
        final c = i % 9;
        final b = (r ~/ 3) * 3 + (c ~/ 3);
        final avail = (~(rowMask[r] | colMask[c] | boxMask[b])) & 0x1FF;
        final cCount = _bitCount(avail);
        if (cCount == 0) return false;
        if (cCount < bestCount) {
          bestCount = cCount;
          bestIdx = i;
          bestMask = avail;
          if (cCount == 1) break;
        }
      }

      if (bestIdx == -1) return true;

      final digits = <int>[];
      var m = bestMask;
      while (m != 0) {
        final bit = m & -m;
        m ^= bit;
        digits.add(_bitToDigit(bit));
      }
      if (random != null && digits.length > 1) {
        random.shuffle(digits);
      }

      final r = bestIdx ~/ 9;
      final c = bestIdx % 9;
      final b = (r ~/ 3) * 3 + (c ~/ 3);

      for (final digit in digits) {
        final bit = 1 << (digit - 1);
        work[bestIdx] = digit;
        rowMask[r] |= bit;
        colMask[c] |= bit;
        boxMask[b] |= bit;

        if (search()) return true;

        work[bestIdx] = 0;
        rowMask[r] ^= bit;
        colMask[c] ^= bit;
        boxMask[b] ^= bit;
      }

      return false;
    }

    return search() ? List<int>.unmodifiable(work) : null;
  }

  /// Indica si el tablero puede resolverse usando únicamente técnicas de Singles (útil para calibrar Fácil).
  bool isSolvableBySinglesOnly(List<int> grid) {
    final work = List<int>.from(grid);
    var progress = true;
    while (progress) {
      progress = false;

      // Naked singles
      for (var i = 0; i < 81; i++) {
        if (work[i] != 0) continue;
        final mask = candidatesMaskForCell(work, i);
        if (mask == 0) return false;
        if (_bitCount(mask) == 1) {
          work[i] = _bitToDigit(mask);
          progress = true;
        }
      }
      if (progress) continue;

      // Hidden singles en filas, columnas y bloques
      for (final unitGroup in [_rowIndices, _colIndices, _boxIndices]) {
        for (final unit in unitGroup) {
          for (var d = 1; d <= 9; d++) {
            final bit = 1 << (d - 1);
            var alreadyPlaced = false;
            var targetIdx = -1;
            var count = 0;
            for (final idx in unit) {
              if (work[idx] == d) {
                alreadyPlaced = true;
                break;
              }
              if (work[idx] == 0 && (candidatesMaskForCell(work, idx) & bit) != 0) {
                targetIdx = idx;
                count++;
              }
            }
            if (!alreadyPlaced && count == 1 && targetIdx != -1) {
              work[targetIdx] = d;
              progress = true;
            }
          }
        }
      }
    }

    return !work.contains(0);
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
}
