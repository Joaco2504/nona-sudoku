import '../models/badge_definition.dart';
import '../models/progression_models.dart';
import '../models/sudoku_difficulty.dart';
import '../models/sudoku_game_state.dart';

/// Motor puro de progresión: curva de EXP al doble, racha de conexión diaria,
/// desbloqueo progresivo de dificultades y evaluación de las 12 insignias.
class ProgressionEngine {
  const ProgressionEngine();

  /// Costo en EXP para subir del nivel [level] al nivel `[level] + 1`:
  /// `200 + 70 * (L - 1)`.
  int xpRequiredForNextLevel(int level) {
    assert(level >= 1);
    return 200 + 70 * (level - 1);
  }

  /// EXP mínima acumulada para alcanzar exactamente el nivel [level].
  int totalXpForLevel(int level) {
    if (level <= 1) return 0;
    final n = level - 1;
    return n * 200 + 35 * n * (n - 1);
  }

  /// Calcula el nivel correspondiente a [xpTotal].
  int levelFromTotalXp(int xpTotal) {
    if (xpTotal <= 0) return 1;
    var level = 1;
    while (xpTotal >= totalXpForLevel(level + 1)) {
      level++;
    }
    return level;
  }

  String rankTitleForLevel(int level) {
    if (level >= 40) return 'Gran Maestro Nona';
    if (level >= 25) return 'Maestro';
    if (level >= 15) return 'Analista';
    if (level >= 10) return 'Estratega';
    if (level >= 5) return 'Deductivo';
    return 'Aprendiz';
  }

  LevelProgress evaluateLevelProgress(int xpTotal) {
    final safeXp = xpTotal < 0 ? 0 : xpTotal;
    final level = levelFromTotalXp(safeXp);
    final levelStartXp = totalXpForLevel(level);
    return LevelProgress(
      level: level,
      xpTotal: safeXp,
      xpIntoLevel: safeXp - levelStartXp,
      xpRequiredForNext: xpRequiredForNextLevel(level),
      rankTitleEs: rankTitleForLevel(level),
    );
  }

  /// EXP ganada al completar una partida (base por dificultad +35% perfecta +40 desafío diario).
  WinXpBreakdown calculateWinXp({
    required SudokuDifficulty difficulty,
    required bool isPerfectGame,
    required GameMode mode,
    bool isFirstDailyCompletionForDate = true,
  }) {
    final baseXp = difficulty.winXp;
    final perfectBonusXp = isPerfectGame ? ((baseXp * 35) + 50) ~/ 100 : 0;
    final dailyBonusXp =
        (mode == GameMode.daily && isFirstDailyCompletionForDate) ? 40 : 0;
    return WinXpBreakdown(
      baseXp: baseXp,
      perfectBonusXp: perfectBonusXp,
      dailyBonusXp: dailyBonusXp,
    );
  }

  /// EXP correspondiente al día [streakDay] de racha de conexión diaria.
  int loginBonusForStreak(int streakDay) {
    if (streakDay <= 1) return 15;
    switch (streakDay) {
      case 2:
        return 25;
      case 3:
        return 35;
      case 4:
        return 45;
      case 5:
        return 60;
      case 6:
        return 75;
      default:
        return 100;
    }
  }

  /// Evalúa y reclama la racha de conexión diaria (1 vez por día calendario al abrir la app).
  LoginStreakResult claimDailyLoginBonus({
    required int currentStreak,
    required DateTime? lastLoginDate,
    required DateTime today,
  }) {
    final todayNormalized = DateTime.utc(today.year, today.month, today.day);
    if (lastLoginDate == null) {
      return LoginStreakResult(
        streak: 1,
        lastLoginDate: DateTime(today.year, today.month, today.day),
        awardedXp: loginBonusForStreak(1),
        claimedToday: true,
      );
    }

    final lastNormalized = DateTime.utc(
      lastLoginDate.year,
      lastLoginDate.month,
      lastLoginDate.day,
    );
    final diffDays = todayNormalized.difference(lastNormalized).inDays;

    if (diffDays == 0) {
      return LoginStreakResult(
        streak: currentStreak < 1 ? 1 : currentStreak,
        lastLoginDate: DateTime(today.year, today.month, today.day),
        awardedXp: 0,
        claimedToday: false,
      );
    }

    final nextStreak = diffDays == 1 ? (currentStreak + 1) : 1;
    return LoginStreakResult(
      streak: nextStreak,
      lastLoginDate: DateTime(today.year, today.month, today.day),
      awardedXp: loginBonusForStreak(nextStreak),
      claimedToday: true,
    );
  }

  /// Indica si la dificultad está desbloqueada para el nivel actual del jugador
  /// o por haber ganado al menos 1 partida sin errores en Medio (hasta Experto).
  bool isDifficultyUnlocked(
    SudokuDifficulty difficulty,
    int playerLevel, {
    bool hasZeroMistakeMediumWin = false,
  }) {
    if (playerLevel >= difficulty.requiredLevel) return true;
    if (hasZeroMistakeMediumWin &&
        (difficulty == SudokuDifficulty.hard ||
            difficulty == SudokuDifficulty.expert)) {
      return true;
    }
    return false;
  }

  /// Los desafíos diarios están habilitados desde Nivel 1.
  bool isDailyChallengeUnlocked(int playerLevel) => playerLevel >= 1;

  /// Evalúa el progreso y desbloqueo de las 12 insignias oficiales.
  BadgeEvaluationResult evaluateBadges(
    PlayerProgressSnapshot snapshot, {
    DateTime? now,
  }) {
    final timestamp = now ?? DateTime.now();
    var totalWins = 0;
    var hardPlusWins = 0;
    var expertPlusWins = 0;
    var extremeWins = 0;
    var totalPerfectGames = 0;
    var mediumPlusNoHintWins = 0;
    int? bestEasyTime;
    int? bestMediumTime;

    for (final diff in SudokuDifficulty.values) {
      final stat = snapshot.statsByDifficulty[diff];
      if (stat == null) continue;
      totalWins += stat.gamesWon;
      totalPerfectGames += stat.perfectGames;

      if (diff.isAtLeast(SudokuDifficulty.hard)) {
        hardPlusWins += stat.gamesWon;
      }
      if (diff.isAtLeast(SudokuDifficulty.expert)) {
        expertPlusWins += stat.gamesWon;
      }
      if (diff == SudokuDifficulty.extreme) {
        extremeWins += stat.gamesWon;
      }
      if (diff.isAtLeast(SudokuDifficulty.medium)) {
        mediumPlusNoHintWins += stat.noHintWins;
      }
      if (diff == SudokuDifficulty.easy) {
        bestEasyTime = stat.bestTimeSeconds;
      }
      if (diff == SudokuDifficulty.medium) {
        bestMediumTime = stat.bestTimeSeconds;
      }
    }

    final badges = <BadgeProgress>[];
    final newlyUnlocked = <BadgeDefinition>[];

    for (final def in kNonaBadges) {
      final rawProgress = switch (def.key) {
        'first_win' => totalWins,
        'daily_streak_7' => snapshot.loginStreak,
        'monthly_trophy' => snapshot.completedMonthlyTrophyCount,
        'hard_conqueror' => hardPlusWins,
        'expert_solver' => expertPlusWins,
        'extreme_master' => extremeWins,
        'flawless_first' => totalPerfectGames,
        'flawless_10' => totalPerfectGames,
        'pure_logic_notes' => mediumPlusNoHintWins,
        'speed_easy' =>
          (bestEasyTime != null && bestEasyTime > 0 && bestEasyTime <= 180)
              ? 1
              : 0,
        'speed_medium' =>
          (bestMediumTime != null &&
                  bestMediumTime > 0 &&
                  bestMediumTime <= 360)
              ? 1
              : 0,
        'veteran_50' => totalWins,
        _ => 0,
      };

      final clamped = rawProgress.clamp(0, def.target);
      final previouslyUnlockedAt = snapshot.existingBadges[def.key];
      final metNow = clamped >= def.target;

      DateTime? unlockedAt = previouslyUnlockedAt;
      if (unlockedAt == null && metNow) {
        unlockedAt = timestamp;
        newlyUnlocked.add(def);
      }

      badges.add(
        BadgeProgress(
          definition: def,
          progress: unlockedAt != null ? def.target : clamped,
          unlockedAt: unlockedAt,
        ),
      );
    }

    return BadgeEvaluationResult(
      badges: List<BadgeProgress>.unmodifiable(badges),
      newlyUnlocked: List<BadgeDefinition>.unmodifiable(newlyUnlocked),
    );
  }
}
