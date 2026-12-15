import 'package:nona_sudoku/domain/models/sudoku_board.dart';
import 'package:nona_sudoku/domain/models/sudoku_difficulty.dart';
import 'package:nona_sudoku/domain/models/sudoku_game_state.dart';
import 'package:nona_sudoku/domain/models/sudoku_move.dart';
import 'package:nona_sudoku/domain/services/sudoku_game_engine.dart';
import 'package:test/test.dart';

void main() {
  // Tablero clásico válido con solución única conocida.
  const puzzle =
      '530070000'
      '600195000'
      '098000060'
      '800060003'
      '400803001'
      '700020006'
      '060000280'
      '000419005'
      '000080079';
  const solution =
      '534678912'
      '672195348'
      '198342567'
      '859761423'
      '426853791'
      '713924856'
      '961537284'
      '287419635'
      '345286179';

  group('SudokuGameEngine', () {
    const engine = SudokuGameEngine();

    SudokuGameState createInitialState({
      SudokuGameConfig config = const SudokuGameConfig(),
    }) {
      return engine.startGame(
        mode: GameMode.classic,
        difficulty: SudokuDifficulty.easy,
        board: SudokuBoard.fromStrings(
          puzzleGrid: puzzle,
          solutionGrid: solution,
        ),
        config: config,
      );
    }

    test('notas 3x3 se activan/desactivan y se serializan con precisión', () {
      var state = createInitialState();
      // Celda (0, 2) -> índice 2, solución = 4
      state = engine.toggleNote(state, cellIndex: 2, digit: 4);
      state = engine.toggleNote(state, cellIndex: 2, digit: 2);
      expect(state.board.cellAt(2).notes, equals([2, 4]));

      final jsonMap = state.board.notesToJsonMap();
      expect(jsonMap['2'], equals([2, 4]));

      // Toggle off 2
      state = engine.toggleNote(state, cellIndex: 2, digit: 2);
      expect(state.board.cellAt(2).notes, equals([4]));
    });

    test(
      'auto-borra notas en fila, columna y bloque al colocar número válido y undo las restaura todas',
      () {
        var state = createInitialState();
        // Celda (0, 2) índice 2 (solución 4)
        // Pares afectados por dígito 4:
        // - Misma fila: (0, 3) índice 3
        // - Misma columna: (4, 2) índice 38
        // - Mismo bloque 0: (1, 1) índice 10
        // - Celda no relacionada: (8, 0) índice 72 (ni fila 0, ni col 2, ni bloque 0)
        state = engine.toggleNote(state, cellIndex: 3, digit: 4);
        state = engine.toggleNote(state, cellIndex: 3, digit: 6);
        state = engine.toggleNote(state, cellIndex: 38, digit: 4);
        state = engine.toggleNote(state, cellIndex: 10, digit: 4);
        state = engine.toggleNote(state, cellIndex: 72, digit: 4);

        final move = engine.placeDigit(state, cellIndex: 2, digit: 4);
        state = move.state;

        expect(move.feedback.applied, isTrue);
        expect(move.feedback.isWrongAgainstSolution, isFalse);
        expect(move.feedback.clearedNoteCells, containsAll([3, 38, 10]));
        expect(move.feedback.clearedNoteCells, isNot(contains(72)));

        expect(state.board.cellAt(3).hasNote(4), isFalse);
        expect(state.board.cellAt(3).hasNote(6), isTrue);
        expect(state.board.cellAt(38).hasNote(4), isFalse);
        expect(state.board.cellAt(10).hasNote(4), isFalse);
        expect(state.board.cellAt(72).hasNote(4), isTrue);

        // Undo ilimitado: restaura el tablero y TODAS las notas auto-borradas
        state = engine.undo(state);
        expect(state.board.cellAt(2).value, equals(0));
        expect(state.board.cellAt(3).hasNote(4), isTrue);
        expect(state.board.cellAt(3).hasNote(6), isTrue);
        expect(state.board.cellAt(38).hasNote(4), isTrue);
        expect(state.board.cellAt(10).hasNote(4), isTrue);

        // Deshacer pasos previos hasta vaciar pila
        for (var i = 0; i < 5; i++) {
          state = engine.undo(state);
        }
        expect(state.canUndo, isFalse);
        expect(state.board.cellAt(3).notesMask, equals(0));
      },
    );

    test(
      'detecta duplicados, errores contra solución y aplica límite opcional de 3 errores',
      () {
        var limited = createInitialState(
          config: const SudokuGameConfig(
            autoCheckErrors: true,
            mistakeLimitEnabled: true,
          ),
        );

        // Celda (0, 2) solución es 4; colocamos 5 (conflicto en fila 0 con celda 0)
        final r1 = engine.placeDigit(limited, cellIndex: 2, digit: 5);
        limited = r1.state;
        expect(r1.feedback.isConflict, isTrue);
        expect(r1.feedback.conflictIndices, contains(0));
        expect(r1.feedback.isWrongAgainstSolution, isTrue);
        expect(limited.mistakesCount, equals(1));
        expect(limited.status, equals(GameStatus.inProgress));

        final r2 = engine.placeDigit(limited, cellIndex: 3, digit: 2);
        limited = r2.state;
        expect(limited.mistakesCount, equals(2));

        final r3 = engine.placeDigit(limited, cellIndex: 5, digit: 1);
        limited = r3.state;
        expect(limited.mistakesCount, equals(3));
        expect(r3.feedback.isGameOver, isTrue);
        expect(limited.status, equals(GameStatus.lost));

        // Con límite desactivado no termina la partida al llegar a 3 errores
        var unlimited = createInitialState(
          config: const SudokuGameConfig(
            autoCheckErrors: true,
            mistakeLimitEnabled: false,
          ),
        );
        unlimited = engine.placeDigit(unlimited, cellIndex: 2, digit: 5).state;
        unlimited = engine.placeDigit(unlimited, cellIndex: 3, digit: 2).state;
        unlimited = engine.placeDigit(unlimited, cellIndex: 5, digit: 1).state;
        expect(unlimited.mistakesCount, equals(3));
        expect(unlimited.status, equals(GameStatus.inProgress));
      },
    );

    test(
      'detecta combos simultáneos (fila, columna, bloque y 9 dígitos) y victoria',
      () {
        // Tablero con una sola celda vacía en índice 80 (fila 8, col 8, bloque 8, dígito 9)
        final almostSolved =
            '${solution.substring(0, 80)}0';
        final state = engine.startGame(
          mode: GameMode.classic,
          difficulty: SudokuDifficulty.easy,
          board: SudokuBoard.fromStrings(
            puzzleGrid: almostSolved,
            solutionGrid: solution,
          ),
        );

        final res = engine.placeDigit(state, cellIndex: 80, digit: 9);
        expect(res.feedback.isVictory, isTrue);
        expect(res.state.status, equals(GameStatus.won));
        expect(
          res.feedback.combos,
          containsAll([
            const SudokuCombo(type: ComboType.row, unitIndex: 8),
            const SudokuCombo(type: ComboType.col, unitIndex: 8),
            const SudokuCombo(type: ComboType.box, unitIndex: 8),
            const SudokuCombo(type: ComboType.digit, unitIndex: 9),
          ]),
        );
      },
    );

    test(
      'otorga 1 pista educativa gratuita y exige vía bonificada para las siguientes',
      () {
        final state = createInitialState();

        // 1ª pista gratuita
        final first = engine.applyEducationalHint(state);
        expect(first, isNotNull);
        expect(first!.state.freeHintsUsed, equals(1));
        expect(first.state.hasFreeHintAvailable, isFalse);
        expect(first.hint.explanationEs, isNotEmpty);
        expect(
          first.hint.digit,
          equals(first.state.board.solutionAt(first.hint.cellIndex)),
        );

        // 2ª pista gratuita sin bonificado debe ser denegada
        final denied = engine.applyEducationalHint(first.state);
        expect(denied, isNull);

        // Con anuncio bonificado sí concede la pista extra
        final rewarded = engine.applyEducationalHint(
          first.state,
          viaRewardedAd: true,
        );
        expect(rewarded, isNotNull);
        expect(rewarded!.state.rewardedHintsUsed, equals(1));
        expect(rewarded.state.totalHintsUsed, equals(2));
      },
    );
  });
}
