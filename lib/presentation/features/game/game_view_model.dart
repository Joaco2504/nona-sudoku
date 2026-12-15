import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../../../data/models/app_preferences.dart';
import '../../../domain/models/badge_definition.dart';
import '../../../domain/models/progression_models.dart';
import '../../../domain/models/sudoku_board.dart';
import '../../../domain/models/sudoku_game_state.dart';
import '../../../domain/models/sudoku_hint.dart';
import '../../../domain/models/sudoku_move.dart';
import '../../core/app_controller.dart';

class VictoryOutcome {
  const VictoryOutcome({
    required this.xpBreakdown,
    required this.unlockedBadges,
    required this.previousLevel,
    required this.newLevel,
  });

  final WinXpBreakdown? xpBreakdown;
  final List<BadgeDefinition> unlockedBadges;
  final int previousLevel;
  final int newLevel;

  bool get leveledUp => newLevel > previousLevel;
}

/// ViewModel de la pantalla Tablero 9x9: conecta el motor puro de `domain/`
/// con la persistencia offline-first de `AppController` / Drift.
class GameViewModel extends ChangeNotifier {
  GameViewModel({
    required this.controller,
    required this.gameId,
    required SudokuGameState initialState,
  }) : _state = initialState {
    controller.addListener(_onControllerUpdated);
    _startTimerIfActive();
  }

  final AppController controller;
  final String gameId;

  SudokuGameState _state;
  int? _selectedCellIndex;
  int? _lockedDigit;
  bool _notesMode = false;
  bool _isPaused = false;
  SudokuHint? _activeHint;

  int? _errorCellIndex;
  int _errorEventNonce = 0;

  List<int> _comboCellIndices = const <int>[];
  int _comboEventNonce = 0;

  VictoryOutcome? _victoryOutcome;
  Timer? _timer;
  bool _disposed = false;

  SudokuGameState get state => _state;
  AppPreferences get preferences => controller.preferences;
  int? get selectedCellIndex => _selectedCellIndex;
  int? get lockedDigit => _lockedDigit;
  bool get notesMode => _notesMode;
  bool get isPaused => _isPaused;
  SudokuHint? get activeHint => _activeHint;

  int? get errorCellIndex => _errorCellIndex;
  int get errorEventNonce => _errorEventNonce;
  List<int> get comboCellIndices => _comboCellIndices;
  int get comboEventNonce => _comboEventNonce;
  VictoryOutcome? get victoryOutcome => _victoryOutcome;

  List<int> get conflictIndices =>
      preferences.highlightDuplicates
          ? controller.gameEngine.currentConflicts(_state.board)
          : const <int>[];

  void _onControllerUpdated() {
    if (_disposed) return;
    final nextConfig = controller.preferences.toGameConfig();
    _state = _state.copyWith(config: nextConfig);
    if (!controller.preferences.isDigitFirst) {
      _lockedDigit = null;
    }
    notifyListeners();
  }

  void _startTimerIfActive() {
    _timer?.cancel();
    if (_state.status != GameStatus.inProgress || _isPaused) return;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_disposed || _isPaused || _state.status != GameStatus.inProgress) {
        return;
      }
      _state = _state.copyWith(elapsedSeconds: _state.elapsedSeconds + 1);
      if (_state.elapsedSeconds % 10 == 0) {
        unawaited(_persistCurrent());
      }
      notifyListeners();
    });
  }

  void togglePause() {
    if (_state.status != GameStatus.inProgress) return;
    _isPaused = !_isPaused;
    if (_isPaused) {
      _timer?.cancel();
      unawaited(_persistCurrent());
    } else {
      _startTimerIfActive();
    }
    notifyListeners();
  }

  void toggleNotesMode() {
    if (_state.status != GameStatus.inProgress || _isPaused) return;
    _notesMode = !_notesMode;
    if (preferences.hapticsEnabled) {
      unawaited(HapticFeedback.selectionClick());
    }
    notifyListeners();
  }

  /// Alterna entre Celda primero y Dígito primero en sincronía con Configuración.
  Future<void> toggleInputMode() async {
    if (_state.status != GameStatus.inProgress || _isPaused) return;
    final nextMode = preferences.isDigitFirst ? 'cell_first' : 'digit_first';
    if (nextMode == 'cell_first') {
      _lockedDigit = null;
    }
    await controller.savePreferences(preferences.copyWith(inputMode: nextMode));
  }

  /// Reinicia el tablero actual desde sus fijos iniciales.
  Future<void> restartGame() async {
    _timer?.cancel();
    final freshBoard = SudokuBoard.fromStrings(
      puzzleGrid: _state.board.puzzleGrid,
      solutionGrid: _state.board.solutionGrid,
    );
    _state = SudokuGameState(
      mode: _state.mode,
      difficulty: _state.difficulty,
      board: freshBoard,
      config: _state.config,
      challengeDate: _state.challengeDate,
    );
    _selectedCellIndex = null;
    _lockedDigit = null;
    _notesMode = false;
    _isPaused = false;
    _activeHint = null;
    _errorCellIndex = null;
    _comboCellIndices = const <int>[];
    _victoryOutcome = null;
    await _persistCurrent();
    await controller.refreshAll();
    _startTimerIfActive();
    notifyListeners();
  }

  void clearActiveHint() {
    if (_activeHint == null) return;
    _activeHint = null;
    notifyListeners();
  }

  void selectCell(int index) {
    if (_isPaused || _state.status != GameStatus.inProgress) return;
    _selectedCellIndex = index;

    if (preferences.isDigitFirst && _lockedDigit != null) {
      final cell = _state.board.cellAt(index);
      if (!cell.isGiven && cell.isEmpty) {
        _applyDigitToCell(cellIndex: index, digit: _lockedDigit!);
        return;
      }
    }

    notifyListeners();
  }

  void tapKeypadDigit(int digit) {
    if (_isPaused || _state.status != GameStatus.inProgress) return;

    if (preferences.isDigitFirst) {
      _lockedDigit = _lockedDigit == digit ? null : digit;
      final selected = _selectedCellIndex;
      if (selected != null && _lockedDigit != null) {
        final cell = _state.board.cellAt(selected);
        if (!cell.isGiven && cell.isEmpty) {
          _applyDigitToCell(cellIndex: selected, digit: _lockedDigit!);
          return;
        }
      }
      notifyListeners();
      return;
    }

    final selected = _selectedCellIndex;
    if (selected == null) return;
    _applyDigitToCell(cellIndex: selected, digit: digit);
  }

  void _applyDigitToCell({
    required int cellIndex,
    required int digit,
  }) {
    if (_notesMode) {
      final before = _state;
      _state = controller.gameEngine.toggleNote(
        _state,
        cellIndex: cellIndex,
        digit: digit,
      );
      if (!identical(_state, before)) {
        if (preferences.hapticsEnabled) {
          unawaited(HapticFeedback.selectionClick());
        }
        unawaited(_persistCurrent());
        notifyListeners();
      }
      return;
    }

    final result = controller.gameEngine.placeDigit(
      _state,
      cellIndex: cellIndex,
      digit: digit,
    );
    if (!result.feedback.applied) return;

    _state = result.state;
    if (_activeHint?.cellIndex == cellIndex && !result.feedback.isWrongAgainstSolution) {
      _activeHint = null;
    }

    if (result.feedback.isConflict || result.feedback.isWrongAgainstSolution) {
      _errorCellIndex = cellIndex;
      _errorEventNonce++;
      if (preferences.hapticsEnabled) {
        unawaited(HapticFeedback.heavyImpact());
      }
    } else if (preferences.hapticsEnabled) {
      unawaited(HapticFeedback.lightImpact());
    }

    if (result.feedback.combos.isNotEmpty && preferences.highlightCombos) {
      _comboCellIndices = _collectComboIndices(
        result.feedback.combos,
        _state,
      );
      _comboEventNonce++;
    }

    _handlePostMoveStatus(result.feedback);
  }

  void eraseSelectedCell() {
    if (_isPaused || _state.status != GameStatus.inProgress) return;
    final selected = _selectedCellIndex;
    if (selected == null) return;

    final next = controller.gameEngine.clearCell(_state, cellIndex: selected);
    if (!identical(next, _state)) {
      _state = next;
      if (preferences.hapticsEnabled) {
        unawaited(HapticFeedback.selectionClick());
      }
      unawaited(_persistCurrent());
      notifyListeners();
    }
  }

  void undo() {
    if (_isPaused || !_state.canUndo) return;
    _state = controller.gameEngine.undo(_state);
    if (preferences.hapticsEnabled) {
      unawaited(HapticFeedback.selectionClick());
    }
    unawaited(_persistCurrent());
    notifyListeners();
  }

  /// Aplica 1 pista educativa gratuita o una pista extra tras anuncio bonificado.
  bool applyHint({required bool viaRewardedAd}) {
    if (_isPaused || _state.status != GameStatus.inProgress) return false;
    final applied = controller.gameEngine.applyEducationalHint(
      _state,
      viaRewardedAd: viaRewardedAd,
    );
    if (applied == null) return false;

    _state = applied.state;
    _activeHint = applied.hint;
    _selectedCellIndex = applied.hint.cellIndex;

    if (applied.feedback.combos.isNotEmpty && preferences.highlightCombos) {
      _comboCellIndices = _collectComboIndices(
        applied.feedback.combos,
        _state,
      );
      _comboEventNonce++;
    }

    _handlePostMoveStatus(applied.feedback);
    return true;
  }

  void _handlePostMoveStatus(MoveFeedback feedback) {
    if (_state.status == GameStatus.won) {
      _timer?.cancel();
      unawaited(_finalizeGame(isWin: true));
    } else if (_state.status == GameStatus.lost) {
      _timer?.cancel();
      unawaited(_finalizeGame(isWin: false));
    } else {
      unawaited(_persistCurrent());
    }
    notifyListeners();
  }

  Future<void> _finalizeGame({required bool isWin}) async {
    final prevLevel = controller.levelProgress.level;
    final outcome = await controller.repository.recordFinishedGame(
      gameId: gameId,
      state: _state,
    );
    await controller.refreshAll();
    if (_disposed) return;

    if (isWin) {
      _victoryOutcome = VictoryOutcome(
        xpBreakdown: outcome.xpBreakdown,
        unlockedBadges: outcome.unlockedBadges,
        previousLevel: prevLevel,
        newLevel: controller.levelProgress.level,
      );
    }
    notifyListeners();
  }

  Future<void> saveBeforeExit() async {
    _timer?.cancel();
    if (_state.status == GameStatus.inProgress) {
      await _persistCurrent();
      await controller.refreshAll();
    }
  }

  Future<void> _persistCurrent() {
    return controller.repository.saveGameState(gameId: gameId, state: _state);
  }

  List<int> _collectComboIndices(
    List<SudokuCombo> combos,
    SudokuGameState state,
  ) {
    final indices = <int>{};
    for (final combo in combos) {
      switch (combo.type) {
        case ComboType.row:
          for (var c = 0; c < 9; c++) {
            indices.add(combo.unitIndex * 9 + c);
          }
        case ComboType.col:
          for (var r = 0; r < 9; r++) {
            indices.add(r * 9 + combo.unitIndex);
          }
        case ComboType.box:
          final br = (combo.unitIndex ~/ 3) * 3;
          final bc = (combo.unitIndex % 3) * 3;
          for (var dr = 0; dr < 3; dr++) {
            for (var dc = 0; dc < 3; dc++) {
              indices.add((br + dr) * 9 + (bc + dc));
            }
          }
        case ComboType.digit:
          for (var i = 0; i < 81; i++) {
            if (state.board.cellAt(i).value == combo.unitIndex) {
              indices.add(i);
            }
          }
      }
    }
    return indices.toList()..sort();
  }

  @override
  void dispose() {
    _disposed = true;
    _timer?.cancel();
    controller.removeListener(_onControllerUpdated);
    super.dispose();
  }
}
