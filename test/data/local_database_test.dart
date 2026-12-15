import 'package:drift/native.dart';
import 'package:nona_sudoku/data/local/nona_database.dart';
import 'package:nona_sudoku/data/models/app_preferences.dart';
import 'package:nona_sudoku/data/repositories/sudoku_repository.dart';
import 'package:nona_sudoku/data/services/connectivity_service.dart';
import 'package:nona_sudoku/domain/models/sudoku_board.dart';
import 'package:nona_sudoku/domain/models/sudoku_difficulty.dart';
import 'package:nona_sudoku/domain/models/sudoku_game_state.dart';
import 'package:nona_sudoku/domain/services/sudoku_game_engine.dart';
import 'package:test/test.dart';

class _OfflineConnectivity implements ConnectivityService {
  @override
  Future<bool> hasConnection() async => false;

  @override
  Stream<bool> get onConnectivityChanged => const Stream<bool>.empty();
}

void main() {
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

  group('NonaDatabase & SudokuRepository offline', () {
    late NonaDatabase db;
    late SudokuRepository repo;
    const engine = SudokuGameEngine();

    setUp(() {
      db = NonaDatabase.forTesting(NativeDatabase.memory());
      repo = SudokuRepository(
        database: db,
        connectivity: _OfflineConnectivity(),
      );
    });

    tearDown(() async {
      await db.close();
    });

    test(
      'persiste offline partida en curso con notas 3x3, preferencias y estadísticas',
      () async {
        const prefs = AppPreferences(
          themePreference: 'dark',
          soundEnabled: false,
          autoClearNotes: true,
          inputMode: 'digit_first',
          mistakeLimitEnabled: false,
        );
        await repo.savePreferences(prefs);

        final loadedPrefs = await repo.readPreferences();
        expect(loadedPrefs, equals(prefs));

        var game = engine.startGame(
          mode: GameMode.classic,
          difficulty: SudokuDifficulty.medium,
          board: SudokuBoard.fromStrings(
            puzzleGrid: puzzle,
            solutionGrid: solution,
          ),
          config: loadedPrefs.toGameConfig(),
        );
        game = engine.toggleNote(game, cellIndex: 2, digit: 4);
        game = engine.toggleNote(game, cellIndex: 2, digit: 2);
        game = engine.placeDigit(game, cellIndex: 3, digit: 6).state;
        game = game.copyWith(elapsedSeconds: 95);

        await repo.saveGameState(gameId: 'game-1', state: game);

        final restored = await repo.loadActiveGameState();
        expect(restored, isNotNull);
        expect(restored!.gameId, equals('game-1'));
        expect(restored.state.difficulty, equals(SudokuDifficulty.medium));
        expect(restored.state.elapsedSeconds, equals(95));
        expect(restored.state.board.cellAt(3).value, equals(6));
        expect(restored.state.board.cellAt(2).notes, equals([2, 4]));
        expect(restored.state.config.mistakeLimitEnabled, isFalse);

        // Finalizar partida offline y verificar estadísticas y EXP local
        final almostSolved = '${solution.substring(0, 80)}0';
        var finishGame = engine.startGame(
          mode: GameMode.classic,
          difficulty: SudokuDifficulty.easy,
          board: SudokuBoard.fromStrings(
            puzzleGrid: almostSolved,
            solutionGrid: solution,
          ),
        );
        finishGame = engine.placeDigit(finishGame, cellIndex: 80, digit: 9).state;
        finishGame = finishGame.copyWith(elapsedSeconds: 120);

        final outcome = await repo.recordFinishedGame(
          gameId: 'game-win',
          state: finishGame,
          now: DateTime.utc(2026, 12, 15, 14),
        );
        expect(outcome.xpBreakdown?.totalXp, equals(34)); // 25 + round(25*0.35)=9

        final stat = await db.getStat('guest', 'easy');
        expect(stat?.gamesWon, equals(1));
        expect(stat?.bestTimeSeconds, equals(120));
        expect(stat?.perfectGames, equals(1));

        // Invitado nunca encola operaciones en sync_queue
        final queue = await db.getPendingSyncItems('guest');
        expect(queue, isEmpty);
      },
    );

    test(
      'aísla estrictamente datos entre scope guest y un user_id autenticado',
      () async {
        await repo.updateDisplayName('Jugador Invitado');
        await repo.savePreferences(
          const AppPreferences(themePreference: 'dark', inputMode: 'digit_first'),
        );

        var guestGame = engine.startGame(
          mode: GameMode.classic,
          difficulty: SudokuDifficulty.easy,
          board: SudokuBoard.fromStrings(
            puzzleGrid: puzzle,
            solutionGrid: solution,
          ),
        );
        guestGame = engine.toggleNote(guestGame, cellIndex: 2, digit: 4);
        await repo.saveGameState(gameId: 'guest-game', state: guestGame);

        // Cambiar a un usuario autenticado distinto (sin fusión)
        repo.setActiveAccountScope('user-abc');
        final userProfile = await repo.getOrCreateProfile();
        final userPrefs = await repo.readPreferences();
        final userActiveGame = await repo.loadActiveGameState();
        final userStats = await db.getStatsForScope('user-abc');

        expect(userProfile.displayName, isNull);
        expect(userProfile.xpTotal, equals(0));
        expect(userPrefs.themePreference, equals('system'));
        expect(userPrefs.inputMode, equals('cell_first'));
        expect(userActiveGame, isNull);
        expect(userStats, isEmpty);

        await repo.updateDisplayName('Cuenta Google');
        await repo.savePreferences(
          const AppPreferences(themePreference: 'light'),
        );

        // Volver a guest: sus datos permanecen intactos y sin contaminación
        repo.setActiveAccountScope('guest');
        final restoredGuest = await db.getProfile('guest');
        final restoredGuestPrefs = await repo.readPreferences();
        final restoredGuestGame = await repo.loadActiveGameState();

        expect(restoredGuest?.displayName, equals('Jugador Invitado'));
        expect(restoredGuestPrefs.themePreference, equals('dark'));
        expect(restoredGuestGame?.gameId, equals('guest-game'));
      },
    );
  });
}
