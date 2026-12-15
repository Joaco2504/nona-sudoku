import 'package:nona_sudoku/domain/models/badge_definition.dart';
import 'package:nona_sudoku/domain/models/progression_models.dart';
import 'package:nona_sudoku/domain/models/sudoku_difficulty.dart';
import 'package:nona_sudoku/domain/models/sudoku_game_state.dart';
import 'package:nona_sudoku/domain/services/progression_engine.dart';
import 'package:test/test.dart';

void main() {
  group('ProgressionEngine', () {
    const engine = ProgressionEngine();

    test('curva de EXP al doble: 200 + 70 * (L - 1)', () {
      expect(engine.xpRequiredForNextLevel(1), equals(200));
      expect(engine.xpRequiredForNextLevel(2), equals(270));
      expect(engine.xpRequiredForNextLevel(3), equals(340));

      expect(engine.totalXpForLevel(1), equals(0));
      expect(engine.totalXpForLevel(2), equals(200));
      expect(engine.totalXpForLevel(3), equals(470));
      expect(engine.totalXpForLevel(6), equals(1700));
      expect(engine.totalXpForLevel(10), equals(4320));
      expect(engine.totalXpForLevel(15), equals(9170));
      expect(engine.totalXpForLevel(20), equals(15770));

      expect(engine.levelFromTotalXp(0), equals(1));
      expect(engine.levelFromTotalXp(199), equals(1));
      expect(engine.levelFromTotalXp(200), equals(2));
      expect(engine.levelFromTotalXp(469), equals(2));
      expect(engine.levelFromTotalXp(470), equals(3));
      expect(engine.levelFromTotalXp(15770), equals(20));

      final progress = engine.evaluateLevelProgress(250);
      expect(progress.level, equals(2));
      expect(progress.xpIntoLevel, equals(50));
      expect(progress.xpRequiredForNext, equals(270));
    });

    test('EXP por victoria, +35% partida perfecta y +40 desafío diario', () {
      final easyClassic = engine.calculateWinXp(
        difficulty: SudokuDifficulty.easy,
        isPerfectGame: false,
        mode: GameMode.classic,
      );
      expect(easyClassic.totalXp, equals(25));

      final mediumPerfect = engine.calculateWinXp(
        difficulty: SudokuDifficulty.medium,
        isPerfectGame: true,
        mode: GameMode.classic,
      );
      expect(mediumPerfect.baseXp, equals(50));
      expect(mediumPerfect.perfectBonusXp, equals(18)); // round(17.5) = 18
      expect(mediumPerfect.totalXp, equals(68));

      final hardDailyPerfect = engine.calculateWinXp(
        difficulty: SudokuDifficulty.hard,
        isPerfectGame: true,
        mode: GameMode.daily,
        isFirstDailyCompletionForDate: true,
      );
      expect(hardDailyPerfect.baseXp, equals(90));
      expect(hardDailyPerfect.perfectBonusXp, equals(32)); // round(31.5) = 32
      expect(hardDailyPerfect.dailyBonusXp, equals(40));
      expect(hardDailyPerfect.totalXp, equals(162));

      expect(
        engine
            .calculateWinXp(
              difficulty: SudokuDifficulty.extreme,
              isPerfectGame: false,
              mode: GameMode.classic,
            )
            .totalXp,
        equals(280),
      );
    });

    test('racha de conexión diaria: días 1..7+, idempotencia y reinicio', () {
      final day1 = engine.claimDailyLoginBonus(
        currentStreak: 0,
        lastLoginDate: null,
        today: DateTime(2026, 12, 1, 9, 0),
      );
      expect(day1.streak, equals(1));
      expect(day1.awardedXp, equals(15));
      expect(day1.claimedToday, isTrue);

      // Mismo día calendario no vuelve a premiar
      final sameDay = engine.claimDailyLoginBonus(
        currentStreak: day1.streak,
        lastLoginDate: day1.lastLoginDate,
        today: DateTime(2026, 12, 1, 22, 30),
      );
      expect(sameDay.claimedToday, isFalse);
      expect(sameDay.awardedXp, equals(0));
      expect(sameDay.streak, equals(1));

      // Días consecutivos 2 al 8
      final expectedBonuses = <int, int>{
        2: 25,
        3: 35,
        4: 45,
        5: 60,
        6: 75,
        7: 100,
        8: 100,
      };
      var streak = day1.streak;
      var lastDate = day1.lastLoginDate;
      for (var d = 2; d <= 8; d++) {
        final next = engine.claimDailyLoginBonus(
          currentStreak: streak,
          lastLoginDate: lastDate,
          today: DateTime(2026, 12, d, 10, 0),
        );
        expect(next.streak, equals(d));
        expect(next.awardedXp, equals(expectedBonuses[d]));
        expect(next.claimedToday, isTrue);
        streak = next.streak;
        lastDate = next.lastLoginDate;
      }

      // Saltar 1 día reinicia a Día 1 (+15)
      final reset = engine.claimDailyLoginBonus(
        currentStreak: streak,
        lastLoginDate: lastDate,
        today: DateTime(2026, 12, 10, 8, 0),
      );
      expect(reset.streak, equals(1));
      expect(reset.awardedXp, equals(15));
      expect(reset.claimedToday, isTrue);
    });

    test('desbloqueo progresivo por nivel y desafíos diarios desde Nv. 1', () {
      expect(engine.isDailyChallengeUnlocked(1), isTrue);

      expect(engine.isDifficultyUnlocked(SudokuDifficulty.easy, 1), isTrue);
      expect(engine.isDifficultyUnlocked(SudokuDifficulty.medium, 2), isFalse);
      expect(engine.isDifficultyUnlocked(SudokuDifficulty.medium, 3), isTrue);
      expect(engine.isDifficultyUnlocked(SudokuDifficulty.hard, 5), isFalse);
      expect(engine.isDifficultyUnlocked(SudokuDifficulty.hard, 6), isTrue);
      expect(engine.isDifficultyUnlocked(SudokuDifficulty.expert, 9), isFalse);
      expect(engine.isDifficultyUnlocked(SudokuDifficulty.expert, 10), isTrue);
      expect(engine.isDifficultyUnlocked(SudokuDifficulty.master, 14), isFalse);
      expect(engine.isDifficultyUnlocked(SudokuDifficulty.master, 15), isTrue);
      expect(
        engine.isDifficultyUnlocked(SudokuDifficulty.extreme, 19),
        isFalse,
      );
      expect(engine.isDifficultyUnlocked(SudokuDifficulty.extreme, 20), isTrue);

      // Ganar Medio sin errores desbloquea hasta Experto desde Nivel 1,
      // manteniendo Maestro (Nv.15) y Extremo (Nv.20) bloqueados por nivel.
      expect(
        engine.isDifficultyUnlocked(
          SudokuDifficulty.hard,
          1,
          hasZeroMistakeMediumWin: true,
        ),
        isTrue,
      );
      expect(
        engine.isDifficultyUnlocked(
          SudokuDifficulty.expert,
          1,
          hasZeroMistakeMediumWin: true,
        ),
        isTrue,
      );
      expect(
        engine.isDifficultyUnlocked(
          SudokuDifficulty.master,
          1,
          hasZeroMistakeMediumWin: true,
        ),
        isFalse,
      );
      expect(
        engine.isDifficultyUnlocked(
          SudokuDifficulty.extreme,
          1,
          hasZeroMistakeMediumWin: true,
        ),
        isFalse,
      );
    });

    test('evalúa y desbloquea las 12 insignias oficiales', () {
      const snapshot = PlayerProgressSnapshot(
        loginStreak: 7,
        completedMonthlyTrophyCount: 1,
        statsByDifficulty: {
          SudokuDifficulty.easy: DifficultyStatsSnapshot(
            difficulty: SudokuDifficulty.easy,
            gamesWon: 25,
            perfectGames: 6,
            bestTimeSeconds: 150,
          ),
          SudokuDifficulty.medium: DifficultyStatsSnapshot(
            difficulty: SudokuDifficulty.medium,
            gamesWon: 14,
            perfectGames: 4,
            noHintWins: 5,
            bestTimeSeconds: 320,
          ),
          SudokuDifficulty.hard: DifficultyStatsSnapshot(
            difficulty: SudokuDifficulty.hard,
            gamesWon: 5,
          ),
          SudokuDifficulty.expert: DifficultyStatsSnapshot(
            difficulty: SudokuDifficulty.expert,
            gamesWon: 5,
          ),
          SudokuDifficulty.extreme: DifficultyStatsSnapshot(
            difficulty: SudokuDifficulty.extreme,
            gamesWon: 1,
          ),
        },
      );

      final result = engine.evaluateBadges(snapshot, now: DateTime(2026, 12, 15));
      expect(result.badges.length, equals(12));
      expect(kNonaBadges.length, equals(12));
      expect(result.newlyUnlocked.length, equals(12));
      expect(result.badges.every((b) => b.isUnlocked), isTrue);
    });
  });
}
