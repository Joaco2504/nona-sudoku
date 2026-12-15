import 'badge_definition.dart';
import 'sudoku_difficulty.dart';

/// Progreso calculado del jugador en la curva de niveles.
class LevelProgress {
  const LevelProgress({
    required this.level,
    required this.xpTotal,
    required this.xpIntoLevel,
    required this.xpRequiredForNext,
    required this.rankTitleEs,
  });

  final int level;
  final int xpTotal;
  final int xpIntoLevel;
  final int xpRequiredForNext;
  final String rankTitleEs;

  double get progressRatio => xpRequiredForNext <= 0
      ? 1.0
      : (xpIntoLevel / xpRequiredForNext).clamp(0.0, 1.0);
}

/// Desglose de EXP obtenida al ganar una partida.
class WinXpBreakdown {
  const WinXpBreakdown({
    required this.baseXp,
    required this.perfectBonusXp,
    required this.dailyBonusXp,
  });

  final int baseXp;
  final int perfectBonusXp;
  final int dailyBonusXp;

  int get totalXp => baseXp + perfectBonusXp + dailyBonusXp;
}

/// Resultado de reclamar el bono diario de conexión al abrir la app.
class LoginStreakResult {
  const LoginStreakResult({
    required this.streak,
    required this.lastLoginDate,
    required this.awardedXp,
    required this.claimedToday,
  });

  final int streak;
  final DateTime lastLoginDate;
  final int awardedXp;

  /// Verdadero si este llamado otorgó el bono por primera vez en el día calendario.
  final bool claimedToday;
}

/// Resumen de estadísticas acumuladas para una dificultad.
class DifficultyStatsSnapshot {
  const DifficultyStatsSnapshot({
    required this.difficulty,
    this.gamesStarted = 0,
    this.gamesWon = 0,
    this.gamesLost = 0,
    this.bestTimeSeconds,
    this.averageTimeSeconds,
    this.currentStreak = 0,
    this.bestStreak = 0,
    this.perfectGames = 0,
    this.noHintWins = 0,
  });

  final SudokuDifficulty difficulty;
  final int gamesStarted;
  final int gamesWon;
  final int gamesLost;
  final int? bestTimeSeconds;
  final int? averageTimeSeconds;
  final int currentStreak;
  final int bestStreak;
  final int perfectGames;
  final int noHintWins;
}

/// Instantánea del progreso global del jugador para evaluar insignias.
class PlayerProgressSnapshot {
  const PlayerProgressSnapshot({
    required this.statsByDifficulty,
    required this.loginStreak,
    required this.completedMonthlyTrophyCount,
    this.existingBadges = const <String, DateTime?>{},
  });

  final Map<SudokuDifficulty, DifficultyStatsSnapshot> statsByDifficulty;
  final int loginStreak;
  final int completedMonthlyTrophyCount;
  final Map<String, DateTime?> existingBadges;
}

class BadgeEvaluationResult {
  const BadgeEvaluationResult({
    required this.badges,
    required this.newlyUnlocked,
  });

  final List<BadgeProgress> badges;
  final List<BadgeDefinition> newlyUnlocked;
}
