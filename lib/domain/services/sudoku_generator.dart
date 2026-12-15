import 'dart:math';

import '../models/sudoku_board.dart';
import '../models/sudoku_difficulty.dart';
import 'deterministic_random.dart';
import 'sudoku_solver.dart';

/// Generador de tableros de Sudoku 9x9 con unicidad de solución comprobada.
class SudokuGenerator {
  SudokuGenerator({this._solver = const SudokuSolver()});

  final SudokuSolver _solver;

  /// Genera un nuevo tablero para [difficulty] con solución única verificada.
  /// Si se provee [seed], la generación es completamente determinística.
  SudokuBoard generate(SudokuDifficulty difficulty, {int? seed}) {
    final rng = DeterministicRandom(seed ?? _entropySeed());

    List<int>? bestPuzzle;
    List<int>? bestSolution;
    var bestClues = 81;

    // Hasta 8 tableros completos y múltiples intentos de excavado para alcanzar el rango exacto.
    for (var boardAttempt = 0; boardAttempt < 8; boardAttempt++) {
      final solution = _generateSolvedGrid(rng);

      for (var digAttempt = 0; digAttempt < 4; digAttempt++) {
        final targetClues =
            difficulty.minClues +
            rng.nextInt(difficulty.maxClues - difficulty.minClues + 1);
        final puzzle = _digPuzzle(solution, targetClues, rng);
        final clueCount = puzzle.where((v) => v != 0).length;

        if (!_solver.hasUniqueSolution(puzzle)) continue;

        final inRange =
            clueCount >= difficulty.minClues &&
            clueCount <= difficulty.maxClues;

        // Para dificultad Fácil priorizamos tableros resolubles sin técnicas avanzadas.
        final difficultyFit = difficulty == SudokuDifficulty.easy
            ? _solver.isSolvableBySinglesOnly(puzzle)
            : true;

        if (inRange && difficultyFit) {
          return SudokuBoard.fromStrings(
            puzzleGrid: puzzle.join(),
            solutionGrid: solution.join(),
          );
        }

        if (bestPuzzle == null ||
            (clueCount - targetClues).abs() <
                (bestClues - targetClues).abs()) {
          bestPuzzle = puzzle;
          bestSolution = solution;
          bestClues = clueCount;
        }
      }
    }

    final finalPuzzle = bestPuzzle!;
    final finalSolution = bestSolution!;
    assert(_solver.hasUniqueSolution(finalPuzzle));
    return SudokuBoard.fromStrings(
      puzzleGrid: finalPuzzle.join(),
      solutionGrid: finalSolution.join(),
    );
  }

  List<int> _generateSolvedGrid(DeterministicRandom rng) {
    final grid = List<int>.filled(81, 0);

    // Rellena los tres bloques diagonales independientes de 3x3 para acelerar la generación.
    for (var box = 0; box < 9; box += 4) {
      final digits = [1, 2, 3, 4, 5, 6, 7, 8, 9];
      rng.shuffle(digits);
      final indices = _solver.boxIndices(box);
      for (var k = 0; k < 9; k++) {
        grid[indices[k]] = digits[k];
      }
    }

    final solved = _solver.solve(grid, random: rng);
    if (solved != null) {
      return List<int>.from(solved);
    }
    return _solver.solve(List<int>.filled(81, 0), random: rng)!;
  }

  List<int> _digPuzzle(
    List<int> solution,
    int targetClues,
    DeterministicRandom rng,
  ) {
    final puzzle = List<int>.from(solution);
    final indices = List<int>.generate(81, (i) => i);
    rng.shuffle(indices);

    var clues = 81;
    for (final idx in indices) {
      if (clues <= targetClues) break;
      final saved = puzzle[idx];
      if (saved == 0) continue;

      puzzle[idx] = 0;
      if (_solver.hasUniqueSolution(puzzle)) {
        clues--;
      } else {
        puzzle[idx] = saved;
      }
    }
    return puzzle;
  }

  static int _entropySeed() {
    final rand = Random();
    return DateTime.now().microsecondsSinceEpoch ^ rand.nextInt(0x7FFFFFFF);
  }
}
