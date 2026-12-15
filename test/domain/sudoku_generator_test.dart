import 'package:nona_sudoku/domain/models/sudoku_difficulty.dart';
import 'package:nona_sudoku/domain/services/daily_challenge_generator.dart';
import 'package:nona_sudoku/domain/services/sudoku_generator.dart';
import 'package:nona_sudoku/domain/services/sudoku_solver.dart';
import 'package:test/test.dart';

void main() {
  group('SudokuGenerator & DailyChallengeGenerator', () {
    const solver = SudokuSolver();
    final generator = SudokuGenerator(solver: solver);
    final dailyGenerator = DailyChallengeGenerator(generator: generator);

    for (final difficulty in SudokuDifficulty.values) {
      test(
        'genera tablero ${difficulty.labelEs} con solución única comprobada',
        () {
          final board = generator.generate(
            difficulty,
            seed: 1000 + difficulty.index,
          );

          final puzzleList = [
            for (var i = 0; i < 81; i++) int.parse(board.puzzleGrid[i]),
          ];
          final solutionList = [
            for (var i = 0; i < 81; i++) int.parse(board.solutionGrid[i]),
          ];
          final clues = puzzleList.where((v) => v != 0).length;

          expect(board.puzzleGrid.length, equals(81));
          expect(board.solutionGrid.length, equals(81));
          expect(clues, greaterThanOrEqualTo(difficulty.minClues));
          expect(clues, lessThanOrEqualTo(difficulty.maxClues));
          expect(solver.isValidCompleteGrid(solutionList), isTrue);
          expect(solver.hasUniqueSolution(puzzleList), isTrue);

          for (var i = 0; i < 81; i++) {
            if (puzzleList[i] != 0) {
              expect(puzzleList[i], equals(solutionList[i]));
            }
          }
        },
      );
    }

    test('desafío diario es determinístico por fecha calendario', () {
      final morning = dailyGenerator.generateForDate(
        DateTime(2026, 12, 15, 8, 15),
      );
      final night = dailyGenerator.generateForDate(
        DateTime(2026, 12, 15, 23, 59),
      );
      final nextDay = dailyGenerator.generateForDate(
        DateTime(2026, 12, 16, 10, 0),
      );

      expect(morning.difficulty, equals(night.difficulty));
      expect(morning.board.puzzleGrid, equals(night.board.puzzleGrid));
      expect(morning.board.solutionGrid, equals(night.board.solutionGrid));
      expect(
        morning.board.puzzleGrid,
        isNot(equals(nextDay.board.puzzleGrid)),
      );
    });
  });
}
