import '../models/sudoku_board.dart';
import '../models/sudoku_difficulty.dart';
import 'deterministic_random.dart';
import 'sudoku_generator.dart';

/// Generador determinístico de desafíos diarios por fecha calendario (`YYYY-MM-DD`).
/// Permite obtener exactamente el mismo tablero 100% offline.
class DailyChallengeGenerator {
  DailyChallengeGenerator({SudokuGenerator? generator})
    : _generator = generator ?? SudokuGenerator();

  final SudokuGenerator _generator;

  /// Selecciona una dificultad equilibrada para la fecha dada (Fácil a Experto).
  SudokuDifficulty difficultyForDate(DateTime date) {
    final rng = DeterministicRandom.fromDate(date);
    const pool = [
      SudokuDifficulty.easy,
      SudokuDifficulty.medium,
      SudokuDifficulty.medium,
      SudokuDifficulty.hard,
      SudokuDifficulty.hard,
      SudokuDifficulty.expert,
    ];
    return pool[rng.nextInt(pool.length)];
  }

  /// Genera el tablero diario y su dificultad asociada de forma determinística.
  ({SudokuDifficulty difficulty, SudokuBoard board, DateTime normalizedDate})
  generateForDate(DateTime date) {
    final normalized = DateTime(date.year, date.month, date.day);
    final rng = DeterministicRandom.fromDate(normalized);
    final difficulty = difficultyForDate(normalized);
    final seed = rng.nextInt(0x7FFFFFFF) ^ 0x4E4F4E41; // 'NONA'
    final board = _generator.generate(difficulty, seed: seed);
    return (
      difficulty: difficulty,
      board: board,
      normalizedDate: normalized,
    );
  }
}
