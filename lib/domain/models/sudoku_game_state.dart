import 'sudoku_board.dart';
import 'sudoku_difficulty.dart';
import 'sudoku_move.dart';

enum GameMode {
  classic('classic'),
  daily('daily');

  const GameMode(this.id);
  final String id;

  static GameMode fromId(String id) {
    return GameMode.values.firstWhere(
      (m) => m.id == id,
      orElse: () => GameMode.classic,
    );
  }
}

enum GameStatus {
  inProgress('in_progress'),
  won('won'),
  lost('lost'),
  abandoned('abandoned');

  const GameStatus(this.id);
  final String id;

  static GameStatus fromId(String id) {
    return GameStatus.values.firstWhere(
      (s) => s.id == id,
      orElse: () => GameStatus.inProgress,
    );
  }
}

/// Preferencias de reglas del motor de juego.
class SudokuGameConfig {
  const SudokuGameConfig({
    this.autoClearNotes = true,
    this.autoCheckErrors = true,
    this.mistakeLimitEnabled = true,
    this.maxMistakes = 3,
  });

  final bool autoClearNotes;
  final bool autoCheckErrors;
  final bool mistakeLimitEnabled;
  final int maxMistakes;

  SudokuGameConfig copyWith({
    bool? autoClearNotes,
    bool? autoCheckErrors,
    bool? mistakeLimitEnabled,
    int? maxMistakes,
  }) {
    return SudokuGameConfig(
      autoClearNotes: autoClearNotes ?? this.autoClearNotes,
      autoCheckErrors: autoCheckErrors ?? this.autoCheckErrors,
      mistakeLimitEnabled: mistakeLimitEnabled ?? this.mistakeLimitEnabled,
      maxMistakes: maxMistakes ?? this.maxMistakes,
    );
  }
}

/// Estado completo e inmutable de una partida en curso o finalizada.
class SudokuGameState {
  SudokuGameState({
    required this.mode,
    required this.difficulty,
    required this.board,
    this.undoStack = const <BoardSnapshot>[],
    this.mistakesCount = 0,
    this.freeHintsUsed = 0,
    this.rewardedHintsUsed = 0,
    this.elapsedSeconds = 0,
    this.status = GameStatus.inProgress,
    this.config = const SudokuGameConfig(),
    this.challengeDate,
  });

  final GameMode mode;
  final SudokuDifficulty difficulty;
  final SudokuBoard board;
  final List<BoardSnapshot> undoStack;
  final int mistakesCount;
  final int freeHintsUsed;
  final int rewardedHintsUsed;
  final int elapsedSeconds;
  final GameStatus status;
  final SudokuGameConfig config;
  final DateTime? challengeDate;

  int get totalHintsUsed => freeHintsUsed + rewardedHintsUsed;
  bool get hasFreeHintAvailable => freeHintsUsed < 1;
  bool get canUndo => undoStack.isNotEmpty && status == GameStatus.inProgress;
  bool get isPerfectGame => mistakesCount == 0 && totalHintsUsed == 0;

  SudokuGameState copyWith({
    SudokuBoard? board,
    List<BoardSnapshot>? undoStack,
    int? mistakesCount,
    int? freeHintsUsed,
    int? rewardedHintsUsed,
    int? elapsedSeconds,
    GameStatus? status,
    SudokuGameConfig? config,
  }) {
    return SudokuGameState(
      mode: mode,
      difficulty: difficulty,
      board: board ?? this.board,
      undoStack: undoStack ?? this.undoStack,
      mistakesCount: mistakesCount ?? this.mistakesCount,
      freeHintsUsed: freeHintsUsed ?? this.freeHintsUsed,
      rewardedHintsUsed: rewardedHintsUsed ?? this.rewardedHintsUsed,
      elapsedSeconds: elapsedSeconds ?? this.elapsedSeconds,
      status: status ?? this.status,
      config: config ?? this.config,
      challengeDate: challengeDate,
    );
  }
}
