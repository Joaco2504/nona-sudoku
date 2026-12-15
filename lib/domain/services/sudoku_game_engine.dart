import '../models/sudoku_board.dart';
import '../models/sudoku_cell.dart';
import '../models/sudoku_difficulty.dart';
import '../models/sudoku_game_state.dart';
import '../models/sudoku_hint.dart';
import '../models/sudoku_move.dart';
import 'sudoku_hint_engine.dart';
import 'sudoku_solver.dart';

/// Motor puro de reglas de partida: movimientos, notas 3x3, auto-borrado,
/// deshacer ilimitado, errores, combos y pistas educativas.
class SudokuGameEngine {
  const SudokuGameEngine({
    this._solver = const SudokuSolver(),
    this._hintEngine = const SudokuHintEngine(),
  });

  final SudokuSolver _solver;
  final SudokuHintEngine _hintEngine;

  SudokuGameState startGame({
    required GameMode mode,
    required SudokuDifficulty difficulty,
    required SudokuBoard board,
    SudokuGameConfig config = const SudokuGameConfig(),
    DateTime? challengeDate,
  }) {
    return SudokuGameState(
      mode: mode,
      difficulty: difficulty,
      board: board,
      config: config,
      challengeDate: challengeDate,
    );
  }

  /// Coloca [digit] (`1..9`) en [cellIndex], ejecuta auto-borrado de notas y detecta errores/combos.
  ({SudokuGameState state, MoveFeedback feedback}) placeDigit(
    SudokuGameState state, {
    required int cellIndex,
    required int digit,
  }) {
    if (state.status != GameStatus.inProgress ||
        cellIndex < 0 ||
        cellIndex >= 81 ||
        digit < 1 ||
        digit > 9) {
      return (state: state, feedback: const MoveFeedback(applied: false));
    }

    final currentCell = state.board.cells[cellIndex];
    if (currentCell.isGiven || currentCell.value == digit) {
      return (state: state, feedback: const MoveFeedback(applied: false));
    }

    final snapshot = _captureSnapshot(state);
    final updatedCells = List<SudokuCell>.from(state.board.cells);
    updatedCells[cellIndex] = currentCell.copyWith(value: digit, notesMask: 0);

    final gridAfter = [for (final c in updatedCells) c.value];
    final conflicts = _solver.findConflictsForCell(gridAfter, cellIndex, digit);
    final isConflict = conflicts.isNotEmpty;
    final matchesSolution = digit == state.board.solutionAt(cellIndex);
    final isWrong = state.config.autoCheckErrors && !matchesSolution;

    var nextMistakes = state.mistakesCount;
    var nextStatus = state.status;
    if (isWrong) {
      nextMistakes++;
      if (state.config.mistakeLimitEnabled &&
          nextMistakes >= state.config.maxMistakes) {
        nextStatus = GameStatus.lost;
      }
    }

    // Borrado automático confiable de notas en fila, columna y bloque al colocar número válido.
    final clearedNoteCells = <int>[];
    final shouldAutoClear =
        state.config.autoClearNotes && !isConflict && !isWrong;
    if (shouldAutoClear) {
      final bit = 1 << (digit - 1);
      for (final peer in _solver.peerIndices(cellIndex)) {
        final peerCell = updatedCells[peer];
        if (peerCell.notesMask != 0 && (peerCell.notesMask & bit) != 0) {
          updatedCells[peer] = peerCell.copyWith(
            notesMask: peerCell.notesMask & ~bit,
          );
          clearedNoteCells.add(peer);
        }
      }
    }

    final nextBoard = state.board.replaceCells(updatedCells);
    final combos = _detectCombosForPlacement(
      board: nextBoard,
      cellIndex: cellIndex,
      digit: digit,
      isValidMove: !isConflict && !isWrong,
    );

    final isVictory = nextStatus == GameStatus.inProgress && nextBoard.isSolved;
    if (isVictory) {
      nextStatus = GameStatus.won;
    }

    final nextState = state.copyWith(
      board: nextBoard,
      undoStack: [...state.undoStack, snapshot],
      mistakesCount: nextMistakes,
      status: nextStatus,
    );

    return (
      state: nextState,
      feedback: MoveFeedback(
        applied: true,
        isConflict: isConflict,
        conflictIndices: conflicts,
        isWrongAgainstSolution: isWrong,
        clearedNoteCells: clearedNoteCells,
        combos: combos,
        isVictory: isVictory,
        isGameOver: nextStatus == GameStatus.lost,
      ),
    );
  }

  /// Borra el valor y/o las notas de [cellIndex] si no es fija.
  SudokuGameState clearCell(
    SudokuGameState state, {
    required int cellIndex,
  }) {
    if (state.status != GameStatus.inProgress ||
        cellIndex < 0 ||
        cellIndex >= 81) {
      return state;
    }
    final cell = state.board.cells[cellIndex];
    if (cell.isGiven || (cell.value == 0 && cell.notesMask == 0)) {
      return state;
    }

    final snapshot = _captureSnapshot(state);
    final updatedCells = List<SudokuCell>.from(state.board.cells);
    updatedCells[cellIndex] = cell.copyWith(value: 0, notesMask: 0);

    return state.copyWith(
      board: state.board.replaceCells(updatedCells),
      undoStack: [...state.undoStack, snapshot],
    );
  }

  /// Activa o desactiva la nota de [digit] en la grilla 3x3 de [cellIndex].
  SudokuGameState toggleNote(
    SudokuGameState state, {
    required int cellIndex,
    required int digit,
  }) {
    if (state.status != GameStatus.inProgress ||
        cellIndex < 0 ||
        cellIndex >= 81 ||
        digit < 1 ||
        digit > 9) {
      return state;
    }

    final cell = state.board.cells[cellIndex];
    if (cell.isGiven || cell.isFilled) {
      return state;
    }

    final snapshot = _captureSnapshot(state);
    final bit = 1 << (digit - 1);
    final nextMask = cell.notesMask ^ bit;

    final updatedCells = List<SudokuCell>.from(state.board.cells);
    updatedCells[cellIndex] = cell.copyWith(notesMask: nextMask);

    return state.copyWith(
      board: state.board.replaceCells(updatedCells),
      undoStack: [...state.undoStack, snapshot],
    );
  }

  /// Deshacer ilimitado: restaura valores y todas las notas (incluidas las auto-borradas).
  SudokuGameState undo(SudokuGameState state) {
    if (!state.canUndo) return state;

    final stack = List<BoardSnapshot>.from(state.undoStack);
    final last = stack.removeLast();

    final restoredCells = List<SudokuCell>.generate(81, (i) {
      final original = state.board.cells[i];
      return original.copyWith(
        value: last.values[i],
        notesMask: last.notesMasks[i],
      );
    });

    return state.copyWith(
      board: state.board.replaceCells(restoredCells),
      undoStack: stack,
    );
  }

  /// Solicita la pista educativa sin consumir aún anuncio bonificado si queda la 1 pista gratuita.
  /// Devuelve `null` si la partida terminó o si se requiere anuncio bonificado (`useRewarded = false` sin cuota).
  ({SudokuGameState state, SudokuHint hint, MoveFeedback feedback})?
  applyEducationalHint(
    SudokuGameState state, {
    bool viaRewardedAd = false,
  }) {
    if (state.status != GameStatus.inProgress) return null;

    if (!viaRewardedAd && !state.hasFreeHintAvailable) {
      return null;
    }

    final hint = _hintEngine.findBestMove(state.board);
    if (hint == null) return null;

    final result = placeDigit(
      state,
      cellIndex: hint.cellIndex,
      digit: hint.digit,
    );

    final nextState = result.state.copyWith(
      freeHintsUsed: viaRewardedAd ? state.freeHintsUsed : state.freeHintsUsed + 1,
      rewardedHintsUsed:
          viaRewardedAd ? state.rewardedHintsUsed + 1 : state.rewardedHintsUsed,
    );

    return (state: nextState, hint: hint, feedback: result.feedback);
  }

  /// Obtiene el mejor movimiento lógico actual sin modificar el tablero.
  SudokuHint? inspectBestMove(SudokuBoard board) => _hintEngine.findBestMove(board);

  /// Devuelve los índices de todas las celdas con conflictos en el estado actual.
  List<int> currentConflicts(SudokuBoard board) {
    final grid = [for (final c in board.cells) c.value];
    return _solver.findConflictIndices(grid);
  }

  BoardSnapshot _captureSnapshot(SudokuGameState state) {
    return BoardSnapshot(
      values: List<int>.unmodifiable([for (final c in state.board.cells) c.value]),
      notesMasks: List<int>.unmodifiable([
        for (final c in state.board.cells) c.notesMask,
      ]),
      mistakesCount: state.mistakesCount,
    );
  }

  List<SudokuCombo> _detectCombosForPlacement({
    required SudokuBoard board,
    required int cellIndex,
    required int digit,
    required bool isValidMove,
  }) {
    if (!isValidMove) return const <SudokuCombo>[];
    final combos = <SudokuCombo>[];
    final row = cellIndex ~/ 9;
    final col = cellIndex % 9;
    final box = (row ~/ 3) * 3 + (col ~/ 3);

    if (_isUnitCompleteAndCorrect(board, _solver.rowIndices(row))) {
      combos.add(SudokuCombo(type: ComboType.row, unitIndex: row));
    }
    if (_isUnitCompleteAndCorrect(board, _solver.colIndices(col))) {
      combos.add(SudokuCombo(type: ComboType.col, unitIndex: col));
    }
    if (_isUnitCompleteAndCorrect(board, _solver.boxIndices(box))) {
      combos.add(SudokuCombo(type: ComboType.box, unitIndex: box));
    }

    var digitCorrectCount = 0;
    for (var i = 0; i < 81; i++) {
      if (board.cells[i].value == digit && board.solutionAt(i) == digit) {
        digitCorrectCount++;
      }
    }
    if (digitCorrectCount == 9) {
      combos.add(SudokuCombo(type: ComboType.digit, unitIndex: digit));
    }

    return List<SudokuCombo>.unmodifiable(combos);
  }

  bool _isUnitCompleteAndCorrect(SudokuBoard board, List<int> indices) {
    for (final idx in indices) {
      final cell = board.cells[idx];
      if (cell.value == 0 || cell.value != board.solutionAt(idx)) {
        return false;
      }
    }
    return true;
  }
}
