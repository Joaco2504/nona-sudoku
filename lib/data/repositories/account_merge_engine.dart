import 'dart:math';

import '../../domain/services/progression_engine.dart';
import '../models/app_preferences.dart';
import '../services/sudoku_remote_service.dart';

/// Motor puro y determinístico para fusionar progreso local y remoto al vincular
/// una cuenta nueva o iniciar sesión en una existente.
class AccountMergeEngine {
  const AccountMergeEngine({
    this._progressionEngine = const ProgressionEngine(),
  });

  final ProgressionEngine _progressionEngine;

  RemotePlayerProfile mergeProfile({
    required String targetUserId,
    required RemotePlayerProfile local,
    RemotePlayerProfile? remote,
  }) {
    if (remote == null) {
      return RemotePlayerProfile(
        userId: targetUserId,
        displayName: local.displayName,
        avatarKey: local.avatarKey,
        xpTotal: local.xpTotal,
        level: max(
          local.level,
          _progressionEngine.levelFromTotalXp(local.xpTotal),
        ),
        loginStreak: local.loginStreak,
        lastLoginDate: local.lastLoginDate,
        preferences: local.preferences,
        updatedAt: local.updatedAt,
      );
    }

    final mergedXp = max(local.xpTotal, remote.xpTotal);
    final computedLevel = _progressionEngine.levelFromTotalXp(mergedXp);
    final mergedLevel = max(max(local.level, remote.level), computedLevel);
    final mergedStreak = max(local.loginStreak, remote.loginStreak);
    final mergedLastLogin = _latestIsoDate(
      local.lastLoginDate,
      remote.lastLoginDate,
    );

    final localNewer = _isFirstNewer(local.updatedAt, remote.updatedAt);
    final mergedDisplayName = localNewer
        ? _nonEmptyOrFallback(local.displayName, remote.displayName)
        : _nonEmptyOrFallback(remote.displayName, local.displayName);
    final mergedAvatarKey = localNewer
        ? _nonEmptyOrFallback(local.avatarKey, remote.avatarKey)
        : _nonEmptyOrFallback(remote.avatarKey, local.avatarKey);

    final mergedPrefs = localNewer
        ? _mergePreferences(primary: local.preferences, secondary: remote.preferences)
        : _mergePreferences(primary: remote.preferences, secondary: local.preferences);

    return RemotePlayerProfile(
      userId: targetUserId,
      displayName: mergedDisplayName,
      avatarKey: mergedAvatarKey,
      xpTotal: mergedXp,
      level: mergedLevel,
      loginStreak: mergedStreak,
      lastLoginDate: mergedLastLogin,
      preferences: mergedPrefs,
      updatedAt: DateTime.now().toUtc(),
    );
  }

  List<RemotePlayerStat> mergeStats({
    required String targetUserId,
    required List<RemotePlayerStat> localList,
    required List<RemotePlayerStat> remoteList,
  }) {
    final byDifficulty = <String, RemotePlayerStat>{};

    for (final s in remoteList) {
      byDifficulty[s.difficulty] = RemotePlayerStat(
        userId: targetUserId,
        difficulty: s.difficulty,
        gamesStarted: s.gamesStarted,
        gamesWon: s.gamesWon,
        gamesLost: s.gamesLost,
        bestTimeSeconds: _validPositiveInt(s.bestTimeSeconds),
        averageTimeSeconds: s.averageTimeSeconds,
        currentStreak: s.currentStreak,
        bestStreak: s.bestStreak,
        perfectGames: s.perfectGames,
      );
    }

    for (final local in localList) {
      final existing = byDifficulty[local.difficulty];
      if (existing == null) {
        byDifficulty[local.difficulty] = RemotePlayerStat(
          userId: targetUserId,
          difficulty: local.difficulty,
          gamesStarted: local.gamesStarted,
          gamesWon: local.gamesWon,
          gamesLost: local.gamesLost,
          bestTimeSeconds: _validPositiveInt(local.bestTimeSeconds),
          averageTimeSeconds: local.averageTimeSeconds,
          currentStreak: local.currentStreak,
          bestStreak: local.bestStreak,
          perfectGames: local.perfectGames,
        );
      } else {
        byDifficulty[local.difficulty] = RemotePlayerStat(
          userId: targetUserId,
          difficulty: local.difficulty,
          gamesStarted: max(existing.gamesStarted, local.gamesStarted),
          gamesWon: max(existing.gamesWon, local.gamesWon),
          gamesLost: max(existing.gamesLost, local.gamesLost),
          bestTimeSeconds: _leastPositive(
            existing.bestTimeSeconds,
            local.bestTimeSeconds,
          ),
          averageTimeSeconds: _mergeAverage(
            existing.averageTimeSeconds,
            local.averageTimeSeconds,
          ),
          currentStreak: max(existing.currentStreak, local.currentStreak),
          bestStreak: max(existing.bestStreak, local.bestStreak),
          perfectGames: max(existing.perfectGames, local.perfectGames),
        );
      }
    }

    return byDifficulty.values.toList();
  }

  List<RemotePlayerBadge> mergeBadges({
    required String targetUserId,
    required List<RemotePlayerBadge> localList,
    required List<RemotePlayerBadge> remoteList,
  }) {
    final byKey = <String, RemotePlayerBadge>{};

    for (final b in remoteList) {
      byKey[b.badgeKey] = RemotePlayerBadge(
        userId: targetUserId,
        badgeKey: b.badgeKey,
        progress: b.progress,
        unlockedAt: b.unlockedAt,
      );
    }

    for (final local in localList) {
      final existing = byKey[local.badgeKey];
      if (existing == null) {
        byKey[local.badgeKey] = RemotePlayerBadge(
          userId: targetUserId,
          badgeKey: local.badgeKey,
          progress: local.progress,
          unlockedAt: local.unlockedAt,
        );
      } else {
        byKey[local.badgeKey] = RemotePlayerBadge(
          userId: targetUserId,
          badgeKey: local.badgeKey,
          progress: max(existing.progress, local.progress),
          unlockedAt: _earliestDateTime(existing.unlockedAt, local.unlockedAt),
        );
      }
    }

    return byKey.values.toList();
  }

  List<RemoteDailyCompletion> mergeDailyCompletions({
    required String targetUserId,
    required List<RemoteDailyCompletion> localList,
    required List<RemoteDailyCompletion> remoteList,
  }) {
    final byDate = <String, RemoteDailyCompletion>{};

    for (final d in remoteList) {
      byDate[d.challengeDate] = RemoteDailyCompletion(
        userId: targetUserId,
        challengeDate: d.challengeDate,
        elapsedSeconds: d.elapsedSeconds,
        mistakesCount: d.mistakesCount,
        completedAt: d.completedAt,
      );
    }

    for (final local in localList) {
      final existing = byDate[local.challengeDate];
      if (existing == null) {
        byDate[local.challengeDate] = RemoteDailyCompletion(
          userId: targetUserId,
          challengeDate: local.challengeDate,
          elapsedSeconds: local.elapsedSeconds,
          mistakesCount: local.mistakesCount,
          completedAt: local.completedAt,
        );
      } else {
        byDate[local.challengeDate] = RemoteDailyCompletion(
          userId: targetUserId,
          challengeDate: local.challengeDate,
          elapsedSeconds: _leastNonNegative(
            existing.elapsedSeconds,
            local.elapsedSeconds,
          ),
          mistakesCount: min(existing.mistakesCount, local.mistakesCount),
          completedAt: existing.completedAt.isBefore(local.completedAt)
              ? existing.completedAt
              : local.completedAt,
        );
      }
    }

    return byDate.values.toList();
  }

  List<RemoteSavedGame> mergeSavedGames({
    required String targetUserId,
    required List<RemoteSavedGame> localList,
    required List<RemoteSavedGame> remoteList,
  }) {
    final byId = <String, RemoteSavedGame>{};

    for (final g in remoteList) {
      byId[g.id] = RemoteSavedGame(
        id: g.id,
        userId: targetUserId,
        mode: g.mode,
        difficulty: g.difficulty,
        puzzleGrid: g.puzzleGrid,
        solutionGrid: g.solutionGrid,
        currentGrid: g.currentGrid,
        notesJson: g.notesJson,
        mistakesCount: g.mistakesCount,
        hintsUsed: g.hintsUsed,
        elapsedSeconds: g.elapsedSeconds,
        status: g.status,
        clientUpdatedAt: g.clientUpdatedAt,
      );
    }

    for (final local in localList) {
      final existing = byId[local.id];
      if (existing == null ||
          local.clientUpdatedAt.isAfter(existing.clientUpdatedAt)) {
        byId[local.id] = RemoteSavedGame(
          id: local.id,
          userId: targetUserId,
          mode: local.mode,
          difficulty: local.difficulty,
          puzzleGrid: local.puzzleGrid,
          solutionGrid: local.solutionGrid,
          currentGrid: local.currentGrid,
          notesJson: local.notesJson,
          mistakesCount: local.mistakesCount,
          hintsUsed: local.hintsUsed,
          elapsedSeconds: local.elapsedSeconds,
          status: local.status,
          clientUpdatedAt: local.clientUpdatedAt,
        );
      }
    }

    return byId.values.toList();
  }

  static String? _latestIsoDate(String? a, String? b) {
    if (a == null || a.isEmpty) return b;
    if (b == null || b.isEmpty) return a;
    return a.compareTo(b) >= 0 ? a : b;
  }

  static bool _isFirstNewer(DateTime? a, DateTime? b) {
    if (a == null) return false;
    if (b == null) return true;
    return a.isAfter(b);
  }

  static String? _nonEmptyOrFallback(String? primary, String? fallback) {
    if (primary != null && primary.trim().isNotEmpty) return primary;
    if (fallback != null && fallback.trim().isNotEmpty) return fallback;
    return null;
  }

  static Map<String, dynamic> _mergePreferences({
    required Map<String, dynamic> primary,
    required Map<String, dynamic> secondary,
  }) {
    if (primary.isEmpty && secondary.isEmpty) {
      return const AppPreferences().toJson();
    }
    if (primary.isEmpty) return Map<String, dynamic>.from(secondary);
    return <String, dynamic>{...secondary, ...primary};
  }

  static int? _validPositiveInt(int? v) => (v != null && v > 0) ? v : null;

  static int? _leastPositive(int? a, int? b) {
    final va = _validPositiveInt(a);
    final vb = _validPositiveInt(b);
    if (va == null) return vb;
    if (vb == null) return va;
    return min(va, vb);
  }

  static int _leastNonNegative(int a, int b) {
    if (a <= 0) return b;
    if (b <= 0) return a;
    return min(a, b);
  }

  static int? _mergeAverage(int? a, int? b) {
    if (a == null || a <= 0) return (b != null && b > 0) ? b : null;
    if (b == null || b <= 0) return a;
    return ((a + b) / 2).round();
  }

  static DateTime? _earliestDateTime(DateTime? a, DateTime? b) {
    if (a == null) return b;
    if (b == null) return a;
    return a.isBefore(b) ? a : b;
  }
}
