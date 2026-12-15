import 'dart:convert';

import 'package:drift/drift.dart';

import '../../domain/models/badge_definition.dart';
import '../../domain/models/progression_models.dart';
import '../../domain/models/sudoku_board.dart';
import '../../domain/models/sudoku_difficulty.dart';
import '../../domain/models/sudoku_game_state.dart';
import '../../domain/services/progression_engine.dart';
import '../config/supabase_env.dart';
import '../local/nona_database.dart';
import '../models/app_preferences.dart';
import '../models/core_models.dart';
import '../services/connectivity_service.dart';
import '../services/sudoku_remote_service.dart';
import 'account_merge_engine.dart';

/// Repositorio principal offline-first:
/// 1. Toda lectura y escritura va primero a Drift (`accountScope`).
/// 2. Si hay sesión autenticada (`accountScope != 'guest'`), encola en `sync_queue`
///    y sincroniza en segundo plano contra `sudoku.*` al haber conexión.
class SudokuRepository {
  SudokuRepository({
    required NonaDatabase database,
    this._remote,
    required this._connectivity,
    this._mergeEngine = const AccountMergeEngine(),
    this._progressionEngine = const ProgressionEngine(),
    String initialAccountScope = SupabaseEnv.guestAccountScope,
  })  : _db = database,
        _activeAccountScope = initialAccountScope;

  final NonaDatabase _db;
  final SudokuRemoteDataSource? _remote;
  final ConnectivityService _connectivity;
  final AccountMergeEngine _mergeEngine;
  final ProgressionEngine _progressionEngine;

  String _activeAccountScope;

  String get activeAccountScope => _activeAccountScope;
  bool get isGuestScope =>
      _activeAccountScope == SupabaseEnv.guestAccountScope;

  void setActiveAccountScope(String scope) {
    _activeAccountScope =
        scope.trim().isEmpty ? SupabaseEnv.guestAccountScope : scope.trim();
  }

  // --- Perfil y Preferencias ---

  Future<LocalPlayerProfile> getOrCreateProfile({DateTime? now}) {
    return _db.getOrCreateProfile(_activeAccountScope, now: now);
  }

  Future<AppPreferences> readPreferences() {
    return _db.readPreferences(_activeAccountScope);
  }

  Future<void> savePreferences(
    AppPreferences preferences, {
    DateTime? now,
  }) async {
    final ts = (now ?? DateTime.now()).toUtc();
    await _db.savePreferences(_activeAccountScope, preferences, now: ts);
    await _enqueueProfileSync(ts);
    await trySyncInBackground();
  }

  Future<void> updateDisplayName(String displayName, {DateTime? now}) async {
    final ts = (now ?? DateTime.now()).toUtc();
    final cleaned = displayName.trim();
    await _db.getOrCreateProfile(_activeAccountScope, now: ts);
    await _db.upsertProfile(
      LocalPlayerProfilesCompanion(
        accountScope: Value(_activeAccountScope),
        displayName: Value(cleaned.isEmpty ? null : cleaned),
        updatedAt: Value(ts),
      ),
    );
    await _enqueueProfileSync(ts);
    await trySyncInBackground();
  }

  Future<void> updateCachedSubscriptionEntitlement(
    SubscriptionEntitlement entitlement, {
    DateTime? now,
  }) async {
    final ts = (now ?? DateTime.now()).toUtc();
    await _db.getOrCreateProfile(_activeAccountScope, now: ts);
    await _db.upsertProfile(
      LocalPlayerProfilesCompanion(
        accountScope: Value(_activeAccountScope),
        subscriptionTier: Value(entitlement.tier),
        subscriptionExpiresAt: Value(entitlement.expiresAt),
        updatedAt: Value(ts),
      ),
    );
  }

  Future<LoginStreakResult> claimDailyLoginBonus(DateTime today) async {
    final ts = today.toUtc();
    final profile = await _db.getOrCreateProfile(
      _activeAccountScope,
      now: ts,
    );
    final lastDate = profile.lastLoginDate != null
        ? DateTime.tryParse(profile.lastLoginDate!)
        : null;

    final result = _progressionEngine.claimDailyLoginBonus(
      currentStreak: profile.loginStreak,
      lastLoginDate: lastDate,
      today: today,
    );

    if (result.claimedToday) {
      final nextXp = profile.xpTotal + result.awardedXp;
      final nextLevel = _progressionEngine.levelFromTotalXp(nextXp);
      await _db.upsertProfile(
        LocalPlayerProfilesCompanion(
          accountScope: Value(_activeAccountScope),
          xpTotal: Value(nextXp),
          level: Value(nextLevel),
          loginStreak: Value(result.streak),
          lastLoginDate: Value(_formatIsoDate(result.lastLoginDate)),
          updatedAt: Value(ts),
        ),
      );
      await _enqueueProfileSync(ts);
      await trySyncInBackground();
    }

    return result;
  }

  // --- Partidas guardadas y completadas ---

  Future<void> saveGameState({
    required String gameId,
    required SudokuGameState state,
    DateTime? now,
  }) async {
    final ts = (now ?? DateTime.now()).toUtc();
    final notesJsonStr = jsonEncode(state.board.notesToJsonMap());
    final challengeDateStr = state.challengeDate != null
        ? _formatIsoDate(state.challengeDate!)
        : null;

    await _db.upsertSavedGame(
      LocalSavedGamesCompanion.insert(
        accountScope: _activeAccountScope,
        id: gameId,
        mode: state.mode.id,
        difficulty: state.difficulty.id,
        challengeDate: Value(challengeDateStr),
        puzzleGrid: state.board.puzzleGrid,
        solutionGrid: state.board.solutionGrid,
        currentGrid: state.board.currentGridString,
        notesJson: Value(notesJsonStr),
        mistakesCount: Value(state.mistakesCount),
        hintsUsed: Value(state.totalHintsUsed),
        freeHintsUsed: Value(state.freeHintsUsed),
        rewardedHintsUsed: Value(state.rewardedHintsUsed),
        elapsedSeconds: Value(state.elapsedSeconds),
        status: Value(state.status.id),
        clientUpdatedAt: Value(ts),
        updatedAt: Value(ts),
      ),
    );

    if (!isGuestScope) {
      final remoteGame = RemoteSavedGame(
        id: gameId,
        userId: _activeAccountScope,
        mode: state.mode.id,
        difficulty: state.difficulty.id,
        puzzleGrid: state.board.puzzleGrid,
        solutionGrid: state.board.solutionGrid,
        currentGrid: state.board.currentGridString,
        notesJson: state.board.notesToJsonMap(),
        mistakesCount: state.mistakesCount,
        hintsUsed: state.totalHintsUsed,
        elapsedSeconds: state.elapsedSeconds,
        status: state.status.id,
        clientUpdatedAt: ts,
      );
      await _db.enqueueSync(
        accountScope: _activeAccountScope,
        entityType: 'saved_game',
        entityKey: gameId,
        operation: 'upsert',
        payloadJson: jsonEncode(remoteGame.toUpsertMap()),
        clientUpdatedAt: ts,
        now: ts,
      );
      await trySyncInBackground();
    }
  }

  Future<({String gameId, SudokuGameState state})?> loadActiveGameState({
    SudokuGameConfig? overrideConfig,
  }) async {
    final saved = await _db.getActiveSavedGame(_activeAccountScope);
    if (saved == null) return null;

    final prefs = await readPreferences();
    final decodedNotes = _decodeJsonMap(saved.notesJson);
    final board = SudokuBoard.fromStrings(
      puzzleGrid: saved.puzzleGrid,
      solutionGrid: saved.solutionGrid,
      currentGrid: saved.currentGrid,
      notesJson: decodedNotes,
    );

    final state = SudokuGameState(
      mode: GameMode.fromId(saved.mode),
      difficulty: SudokuDifficulty.fromId(saved.difficulty),
      board: board,
      mistakesCount: saved.mistakesCount,
      freeHintsUsed: saved.freeHintsUsed,
      rewardedHintsUsed: saved.rewardedHintsUsed,
      elapsedSeconds: saved.elapsedSeconds,
      status: GameStatus.fromId(saved.status),
      config: overrideConfig ?? prefs.toGameConfig(),
      challengeDate: saved.challengeDate != null
          ? DateTime.tryParse(saved.challengeDate!)
          : null,
    );
    return (gameId: saved.id, state: state);
  }

  /// Registra el cierre de partida (victoria o derrota), actualiza stats,
  /// daily_completions, EXP/nivel e insignias en Drift y sincroniza en segundo plano.
  Future<({WinXpBreakdown? xpBreakdown, List<BadgeDefinition> unlockedBadges})>
  recordFinishedGame({
    required String gameId,
    required SudokuGameState state,
    DateTime? now,
  }) async {
    final ts = (now ?? DateTime.now()).toUtc();
    await saveGameState(gameId: gameId, state: state, now: ts);

    final isWin = state.status == GameStatus.won;
    final existingStat = await _db.getStat(
      _activeAccountScope,
      state.difficulty.id,
    );

    final prevStarted = existingStat?.gamesStarted ?? 0;
    final prevWon = existingStat?.gamesWon ?? 0;
    final prevLost = existingStat?.gamesLost ?? 0;
    final prevBestTime = existingStat?.bestTimeSeconds;
    final prevAvgTime = existingStat?.averageTimeSeconds;
    final prevStreak = existingStat?.currentStreak ?? 0;
    final prevBestStreak = existingStat?.bestStreak ?? 0;
    final prevPerfect = existingStat?.perfectGames ?? 0;
    final prevNoHint = existingStat?.noHintWins ?? 0;

    final nextWon = isWin ? prevWon + 1 : prevWon;
    final nextLost = state.status == GameStatus.lost ? prevLost + 1 : prevLost;
    final nextStreak = isWin ? prevStreak + 1 : 0;
    final nextBestStreak =
        nextStreak > prevBestStreak ? nextStreak : prevBestStreak;

    int? nextBestTime = prevBestTime;
    int? nextAvgTime = prevAvgTime;
    if (isWin && state.elapsedSeconds > 0) {
      if (nextBestTime == null || state.elapsedSeconds < nextBestTime) {
        nextBestTime = state.elapsedSeconds;
      }
      final prevTotalTime = (prevAvgTime ?? 0) * prevWon;
      nextAvgTime = ((prevTotalTime + state.elapsedSeconds) / nextWon).round();
    }

    final nextPerfect =
        (isWin && state.isPerfectGame) ? prevPerfect + 1 : prevPerfect;
    final nextNoHint =
        (isWin && state.totalHintsUsed == 0) ? prevNoHint + 1 : prevNoHint;

    await _db.upsertStat(
      LocalPlayerStatsCompanion.insert(
        accountScope: _activeAccountScope,
        difficulty: state.difficulty.id,
        gamesStarted: Value(prevStarted + 1),
        gamesWon: Value(nextWon),
        gamesLost: Value(nextLost),
        bestTimeSeconds: Value(nextBestTime),
        averageTimeSeconds: Value(nextAvgTime),
        currentStreak: Value(nextStreak),
        bestStreak: Value(nextBestStreak),
        perfectGames: Value(nextPerfect),
        noHintWins: Value(nextNoHint),
        updatedAt: Value(ts),
      ),
    );

    if (!isGuestScope) {
      final remoteStat = RemotePlayerStat(
        userId: _activeAccountScope,
        difficulty: state.difficulty.id,
        gamesStarted: prevStarted + 1,
        gamesWon: nextWon,
        gamesLost: nextLost,
        bestTimeSeconds: nextBestTime,
        averageTimeSeconds: nextAvgTime,
        currentStreak: nextStreak,
        bestStreak: nextBestStreak,
        perfectGames: nextPerfect,
      );
      await _db.enqueueSync(
        accountScope: _activeAccountScope,
        entityType: 'player_stat',
        entityKey: state.difficulty.id,
        operation: 'upsert',
        payloadJson: jsonEncode(remoteStat.toUpsertMap()),
        clientUpdatedAt: ts,
        now: ts,
      );
    }

    if (!isWin) {
      await trySyncInBackground();
      return (xpBreakdown: null, unlockedBadges: const <BadgeDefinition>[]);
    }

    var isFirstDailyForDate = false;
    if (state.mode == GameMode.daily && state.challengeDate != null) {
      final dateStr = _formatIsoDate(state.challengeDate!);
      final existingDaily = await _db.getDailyCompletion(
        _activeAccountScope,
        dateStr,
      );
      isFirstDailyForDate = existingDaily == null;

      final bestDailySeconds = existingDaily == null
          ? state.elapsedSeconds
          : (state.elapsedSeconds < existingDaily.elapsedSeconds
              ? state.elapsedSeconds
              : existingDaily.elapsedSeconds);
      final bestDailyMistakes = existingDaily == null
          ? state.mistakesCount
          : (state.mistakesCount < existingDaily.mistakesCount
              ? state.mistakesCount
              : existingDaily.mistakesCount);

      await _db.upsertDailyCompletion(
        LocalDailyCompletionsCompanion.insert(
          accountScope: _activeAccountScope,
          challengeDate: dateStr,
          elapsedSeconds: bestDailySeconds,
          mistakesCount: Value(bestDailyMistakes),
          completedAt: Value(existingDaily?.completedAt ?? ts),
        ),
      );

      if (!isGuestScope) {
        final remoteDaily = RemoteDailyCompletion(
          userId: _activeAccountScope,
          challengeDate: dateStr,
          elapsedSeconds: bestDailySeconds,
          mistakesCount: bestDailyMistakes,
          completedAt: existingDaily?.completedAt ?? ts,
        );
        await _db.enqueueSync(
          accountScope: _activeAccountScope,
          entityType: 'daily_completion',
          entityKey: dateStr,
          operation: 'upsert',
          payloadJson: jsonEncode(remoteDaily.toUpsertMap()),
          clientUpdatedAt: ts,
          now: ts,
        );
      }
    }

    final breakdown = _progressionEngine.calculateWinXp(
      difficulty: state.difficulty,
      isPerfectGame: state.isPerfectGame,
      mode: state.mode,
      isFirstDailyCompletionForDate: isFirstDailyForDate,
    );

    final profile = await _db.getOrCreateProfile(_activeAccountScope, now: ts);
    final nextXp = profile.xpTotal + breakdown.totalXp;
    final nextLevel = _progressionEngine.levelFromTotalXp(nextXp);
    await _db.upsertProfile(
      LocalPlayerProfilesCompanion(
        accountScope: Value(_activeAccountScope),
        xpTotal: Value(nextXp),
        level: Value(nextLevel),
        updatedAt: Value(ts),
      ),
    );
    await _enqueueProfileSync(ts);

    final unlocked = await _evaluateAndSaveBadges(ts);
    await trySyncInBackground();
    return (xpBreakdown: breakdown, unlockedBadges: unlocked);
  }

  Future<List<BadgeDefinition>> _evaluateAndSaveBadges(DateTime ts) async {
    final profile = await _db.getOrCreateProfile(_activeAccountScope, now: ts);
    final allStats = await _db.getStatsForScope(_activeAccountScope);
    final existingBadges = await _db.getBadgesForScope(_activeAccountScope);
    final dailies = await _db.getDailyCompletionsForScope(_activeAccountScope);

    final statsMap = <SudokuDifficulty, DifficultyStatsSnapshot>{
      for (final s in allStats)
        SudokuDifficulty.fromId(s.difficulty): DifficultyStatsSnapshot(
          difficulty: SudokuDifficulty.fromId(s.difficulty),
          gamesStarted: s.gamesStarted,
          gamesWon: s.gamesWon,
          gamesLost: s.gamesLost,
          bestTimeSeconds: s.bestTimeSeconds,
          averageTimeSeconds: s.averageTimeSeconds,
          currentStreak: s.currentStreak,
          bestStreak: s.bestStreak,
          perfectGames: s.perfectGames,
          noHintWins: s.noHintWins,
        ),
    };

    final existingMap = <String, DateTime?>{
      for (final b in existingBadges) b.badgeKey: b.unlockedAt,
    };

    final completedMonths = _countCompletedMonths(dailies);
    final evaluation = _progressionEngine.evaluateBadges(
      PlayerProgressSnapshot(
        statsByDifficulty: statsMap,
        loginStreak: profile.loginStreak,
        completedMonthlyTrophyCount: completedMonths,
        existingBadges: existingMap,
      ),
      now: ts,
    );

    for (final badge in evaluation.badges) {
      await _db.upsertBadge(
        LocalPlayerBadgesCompanion.insert(
          accountScope: _activeAccountScope,
          badgeKey: badge.definition.key,
          progress: Value(badge.progress),
          unlockedAt: Value(badge.unlockedAt),
          updatedAt: Value(ts),
        ),
      );
      if (!isGuestScope) {
        final remoteBadge = RemotePlayerBadge(
          userId: _activeAccountScope,
          badgeKey: badge.definition.key,
          progress: badge.progress,
          unlockedAt: badge.unlockedAt,
        );
        await _db.enqueueSync(
          accountScope: _activeAccountScope,
          entityType: 'player_badge',
          entityKey: badge.definition.key,
          operation: 'upsert',
          payloadJson: jsonEncode(remoteBadge.toUpsertMap()),
          clientUpdatedAt: ts,
          now: ts,
        );
      }
    }

    return evaluation.newlyUnlocked;
  }

  // --- Cola de sincronización en segundo plano ---

  Future<void> trySyncInBackground() async {
    if (isGuestScope || _remote == null) return;
    if (!await _connectivity.hasConnection()) return;
    await flushSyncQueue();
  }

  Future<int> flushSyncQueue() async {
    final remote = _remote;
    if (isGuestScope || remote == null) return 0;
    if (!await _connectivity.hasConnection()) return 0;

    final pending = await _db.getPendingSyncItems(_activeAccountScope);
    var syncedCount = 0;

    for (final item in pending) {
      try {
        final map = _decodeJsonMap(item.payloadJson);
        switch (item.entityType) {
          case 'player_profile':
            await remote.upsertProfile(RemotePlayerProfile.fromMap(map));
          case 'player_stat':
            await remote.upsertStats([RemotePlayerStat.fromMap(map)]);
          case 'player_badge':
            await remote.upsertBadges([RemotePlayerBadge.fromMap(map)]);
          case 'saved_game':
            await remote.upsertSavedGames([RemoteSavedGame.fromMap(map)]);
          case 'daily_completion':
            await remote.upsertDailyCompletions([
              RemoteDailyCompletion.fromMap(map),
            ]);
          default:
            break;
        }
        await _db.deleteSyncItem(item.id);
        syncedCount++;
      } catch (e) {
        await _db.recordSyncFailure(item.id, e.toString());
      }
    }

    return syncedCount;
  }

  // --- Vinculación y fusión determinística de cuentas ---

  /// Al vincular el invitado o iniciar sesión con `userId`, fusiona el progreso local
  /// (`'guest'` + datos locales previos de `userId`) con los datos remotos en `sudoku.*`
  /// aplicando `GREATEST`, `LEAST`, unión de diarios y `client_updated_at`.
  Future<void> linkAndMergeGuestIntoAccount(
    String userId, {
    DateTime? now,
  }) async {
    final ts = (now ?? DateTime.now()).toUtc();
    const guestScope = SupabaseEnv.guestAccountScope;

    final guestProfile = await _readLocalAsRemoteProfile(guestScope, userId);
    final userLocalProfile = await _readLocalAsRemoteProfile(userId, userId);
    final guestStats = await _readLocalAsRemoteStats(guestScope, userId);
    final userLocalStats = await _readLocalAsRemoteStats(userId, userId);
    final guestBadges = await _readLocalAsRemoteBadges(guestScope, userId);
    final userLocalBadges = await _readLocalAsRemoteBadges(userId, userId);
    final guestGames = await _readLocalAsRemoteSavedGames(guestScope, userId);
    final userLocalGames = await _readLocalAsRemoteSavedGames(userId, userId);
    final guestDailies = await _readLocalAsRemoteDailies(guestScope, userId);
    final userLocalDailies = await _readLocalAsRemoteDailies(userId, userId);

    // 1. Pre-fusión determinística de los datos locales (guest + userId local)
    final localProfileMerged = _mergeEngine.mergeProfile(
      targetUserId: userId,
      local: guestProfile,
      remote: userLocalProfile,
    );
    final localStatsMerged = _mergeEngine.mergeStats(
      targetUserId: userId,
      localList: guestStats,
      remoteList: userLocalStats,
    );
    final localBadgesMerged = _mergeEngine.mergeBadges(
      targetUserId: userId,
      localList: guestBadges,
      remoteList: userLocalBadges,
    );
    final localGamesMerged = _mergeEngine.mergeSavedGames(
      targetUserId: userId,
      localList: guestGames,
      remoteList: userLocalGames,
    );
    final localDailiesMerged = _mergeEngine.mergeDailyCompletions(
      targetUserId: userId,
      localList: guestDailies,
      remoteList: userLocalDailies,
    );

    // 2. Obtener remoto si hay red disponible
    RemotePlayerProfile? remoteProfile;
    var remoteStats = <RemotePlayerStat>[];
    var remoteBadges = <RemotePlayerBadge>[];
    var remoteGames = <RemoteSavedGame>[];
    var remoteDailies = <RemoteDailyCompletion>[];
    var remoteLoaded = false;

    final remote = _remote;
    if (remote != null && await _connectivity.hasConnection()) {
      try {
        remoteProfile = await remote.fetchProfile(userId);
        remoteStats = await remote.fetchStats(userId);
        remoteBadges = await remote.fetchBadges(userId);
        remoteGames = await remote.fetchSavedGames(userId);
        remoteDailies = await remote.fetchDailyCompletions(userId);
        remoteLoaded = true;
      } catch (_) {
        remoteLoaded = false;
      }
    }

    // 3. Fusión final local + remoto
    final finalProfile = _mergeEngine.mergeProfile(
      targetUserId: userId,
      local: localProfileMerged,
      remote: remoteProfile,
    );
    final finalStats = _mergeEngine.mergeStats(
      targetUserId: userId,
      localList: localStatsMerged,
      remoteList: remoteStats,
    );
    final finalBadges = _mergeEngine.mergeBadges(
      targetUserId: userId,
      localList: localBadgesMerged,
      remoteList: remoteBadges,
    );
    final finalGames = _mergeEngine.mergeSavedGames(
      targetUserId: userId,
      localList: localGamesMerged,
      remoteList: remoteGames,
    );
    final finalDailies = _mergeEngine.mergeDailyCompletions(
      targetUserId: userId,
      localList: localDailiesMerged,
      remoteList: remoteDailies,
    );

    // 4. Persistir todo en Drift bajo el scope `userId` (sin contaminar `'guest'`)
    await _persistMergedScope(
      scope: userId,
      profile: finalProfile,
      stats: finalStats,
      badges: finalBadges,
      games: finalGames,
      dailies: finalDailies,
      ts: ts,
    );

    _activeAccountScope = userId;

    // 5. Subir resultado fusionado a `sudoku.*` o encolarlo si está offline
    if (remote != null && remoteLoaded) {
      try {
        await remote.upsertProfile(finalProfile);
        await remote.upsertStats(finalStats);
        await remote.upsertBadges(finalBadges);
        await remote.upsertSavedGames(finalGames);
        await remote.upsertDailyCompletions(finalDailies);
        return;
      } catch (_) {
        // Fallback a cola local si falla durante la subida
      }
    }

    await _enqueueAllForScope(
      scope: userId,
      profile: finalProfile,
      stats: finalStats,
      badges: finalBadges,
      games: finalGames,
      dailies: finalDailies,
      ts: ts,
    );
  }

  Future<void> _persistMergedScope({
    required String scope,
    required RemotePlayerProfile profile,
    required List<RemotePlayerStat> stats,
    required List<RemotePlayerBadge> badges,
    required List<RemoteSavedGame> games,
    required List<RemoteDailyCompletion> dailies,
    required DateTime ts,
  }) async {
    await _db.transaction(() async {
      await _db.upsertProfile(
        LocalPlayerProfilesCompanion.insert(
          accountScope: scope,
          displayName: Value(profile.displayName),
          avatarKey: Value(profile.avatarKey),
          xpTotal: Value(profile.xpTotal),
          level: Value(profile.level),
          loginStreak: Value(profile.loginStreak),
          lastLoginDate: Value(profile.lastLoginDate),
          preferencesJson: Value(jsonEncode(profile.preferences)),
          updatedAt: Value(ts),
        ),
      );

      for (final s in stats) {
        await _db.upsertStat(
          LocalPlayerStatsCompanion.insert(
            accountScope: scope,
            difficulty: s.difficulty,
            gamesStarted: Value(s.gamesStarted),
            gamesWon: Value(s.gamesWon),
            gamesLost: Value(s.gamesLost),
            bestTimeSeconds: Value(s.bestTimeSeconds),
            averageTimeSeconds: Value(s.averageTimeSeconds),
            currentStreak: Value(s.currentStreak),
            bestStreak: Value(s.bestStreak),
            perfectGames: Value(s.perfectGames),
            updatedAt: Value(ts),
          ),
        );
      }

      for (final b in badges) {
        await _db.upsertBadge(
          LocalPlayerBadgesCompanion.insert(
            accountScope: scope,
            badgeKey: b.badgeKey,
            progress: Value(b.progress),
            unlockedAt: Value(b.unlockedAt),
            updatedAt: Value(ts),
          ),
        );
      }

      for (final g in games) {
        await _db.upsertSavedGame(
          LocalSavedGamesCompanion.insert(
            accountScope: scope,
            id: g.id,
            mode: g.mode,
            difficulty: g.difficulty,
            puzzleGrid: g.puzzleGrid,
            solutionGrid: g.solutionGrid,
            currentGrid: g.currentGrid,
            notesJson: Value(jsonEncode(g.notesJson)),
            mistakesCount: Value(g.mistakesCount),
            hintsUsed: Value(g.hintsUsed),
            elapsedSeconds: Value(g.elapsedSeconds),
            status: Value(g.status),
            clientUpdatedAt: Value(g.clientUpdatedAt),
            updatedAt: Value(ts),
          ),
        );
      }

      for (final d in dailies) {
        await _db.upsertDailyCompletion(
          LocalDailyCompletionsCompanion.insert(
            accountScope: scope,
            challengeDate: d.challengeDate,
            elapsedSeconds: d.elapsedSeconds,
            mistakesCount: Value(d.mistakesCount),
            completedAt: Value(d.completedAt),
          ),
        );
      }
    });
  }

  Future<void> _enqueueAllForScope({
    required String scope,
    required RemotePlayerProfile profile,
    required List<RemotePlayerStat> stats,
    required List<RemotePlayerBadge> badges,
    required List<RemoteSavedGame> games,
    required List<RemoteDailyCompletion> dailies,
    required DateTime ts,
  }) async {
    await _db.enqueueSync(
      accountScope: scope,
      entityType: 'player_profile',
      entityKey: scope,
      operation: 'upsert',
      payloadJson: jsonEncode(profile.toUpsertMap()),
      clientUpdatedAt: ts,
      now: ts,
    );
    for (final s in stats) {
      await _db.enqueueSync(
        accountScope: scope,
        entityType: 'player_stat',
        entityKey: s.difficulty,
        operation: 'upsert',
        payloadJson: jsonEncode(s.toUpsertMap()),
        clientUpdatedAt: ts,
        now: ts,
      );
    }
    for (final b in badges) {
      await _db.enqueueSync(
        accountScope: scope,
        entityType: 'player_badge',
        entityKey: b.badgeKey,
        operation: 'upsert',
        payloadJson: jsonEncode(b.toUpsertMap()),
        clientUpdatedAt: ts,
        now: ts,
      );
    }
    for (final g in games) {
      await _db.enqueueSync(
        accountScope: scope,
        entityType: 'saved_game',
        entityKey: g.id,
        operation: 'upsert',
        payloadJson: jsonEncode(g.toUpsertMap()),
        clientUpdatedAt: g.clientUpdatedAt,
        now: ts,
      );
    }
    for (final d in dailies) {
      await _db.enqueueSync(
        accountScope: scope,
        entityType: 'daily_completion',
        entityKey: d.challengeDate,
        operation: 'upsert',
        payloadJson: jsonEncode(d.toUpsertMap()),
        clientUpdatedAt: ts,
        now: ts,
      );
    }
  }

  Future<void> _enqueueProfileSync(DateTime ts) async {
    if (isGuestScope) return;
    final profile = await _readLocalAsRemoteProfile(
      _activeAccountScope,
      _activeAccountScope,
    );
    await _db.enqueueSync(
      accountScope: _activeAccountScope,
      entityType: 'player_profile',
      entityKey: _activeAccountScope,
      operation: 'upsert',
      payloadJson: jsonEncode(profile.toUpsertMap()),
      clientUpdatedAt: ts,
      now: ts,
    );
  }

  Future<RemotePlayerProfile> _readLocalAsRemoteProfile(
    String scope,
    String targetUserId,
  ) async {
    final p = await _db.getProfile(scope);
    if (p == null) {
      return RemotePlayerProfile(userId: targetUserId);
    }
    return RemotePlayerProfile(
      userId: targetUserId,
      displayName: p.displayName,
      avatarKey: p.avatarKey,
      xpTotal: p.xpTotal,
      level: p.level,
      loginStreak: p.loginStreak,
      lastLoginDate: p.lastLoginDate,
      preferences: _decodeJsonMap(p.preferencesJson),
      updatedAt: p.updatedAt,
    );
  }

  Future<List<RemotePlayerStat>> _readLocalAsRemoteStats(
    String scope,
    String targetUserId,
  ) async {
    final rows = await _db.getStatsForScope(scope);
    return [
      for (final r in rows)
        RemotePlayerStat(
          userId: targetUserId,
          difficulty: r.difficulty,
          gamesStarted: r.gamesStarted,
          gamesWon: r.gamesWon,
          gamesLost: r.gamesLost,
          bestTimeSeconds: r.bestTimeSeconds,
          averageTimeSeconds: r.averageTimeSeconds,
          currentStreak: r.currentStreak,
          bestStreak: r.bestStreak,
          perfectGames: r.perfectGames,
          updatedAt: r.updatedAt,
        ),
    ];
  }

  Future<List<RemotePlayerBadge>> _readLocalAsRemoteBadges(
    String scope,
    String targetUserId,
  ) async {
    final rows = await _db.getBadgesForScope(scope);
    return [
      for (final r in rows)
        RemotePlayerBadge(
          userId: targetUserId,
          badgeKey: r.badgeKey,
          progress: r.progress,
          unlockedAt: r.unlockedAt,
          updatedAt: r.updatedAt,
        ),
    ];
  }

  Future<List<RemoteSavedGame>> _readLocalAsRemoteSavedGames(
    String scope,
    String targetUserId,
  ) async {
    final rows = await _db.getSavedGamesForScope(scope);
    return [
      for (final r in rows)
        RemoteSavedGame(
          id: r.id,
          userId: targetUserId,
          mode: r.mode,
          difficulty: r.difficulty,
          puzzleGrid: r.puzzleGrid,
          solutionGrid: r.solutionGrid,
          currentGrid: r.currentGrid,
          notesJson: _decodeJsonMap(r.notesJson),
          mistakesCount: r.mistakesCount,
          hintsUsed: r.hintsUsed,
          elapsedSeconds: r.elapsedSeconds,
          status: r.status,
          clientUpdatedAt: r.clientUpdatedAt,
        ),
    ];
  }

  Future<List<RemoteDailyCompletion>> _readLocalAsRemoteDailies(
    String scope,
    String targetUserId,
  ) async {
    final rows = await _db.getDailyCompletionsForScope(scope);
    return [
      for (final r in rows)
        RemoteDailyCompletion(
          userId: targetUserId,
          challengeDate: r.challengeDate,
          elapsedSeconds: r.elapsedSeconds,
          mistakesCount: r.mistakesCount,
          completedAt: r.completedAt,
        ),
    ];
  }

  static int _countCompletedMonths(List<LocalDailyCompletion> dailies) {
    final daysPerMonth = <String, Set<int>>{};
    for (final d in dailies) {
      final parsed = DateTime.tryParse(d.challengeDate);
      if (parsed == null) continue;
      final ym =
          '${parsed.year}-${parsed.month.toString().padLeft(2, '0')}';
      daysPerMonth.putIfAbsent(ym, () => <int>{}).add(parsed.day);
    }
    var completed = 0;
    for (final entry in daysPerMonth.entries) {
      final parts = entry.key.split('-');
      final year = int.parse(parts[0]);
      final month = int.parse(parts[1]);
      final daysInMonth = DateTime(year, month + 1, 0).day;
      if (entry.value.length >= daysInMonth) {
        completed++;
      }
    }
    return completed;
  }

  static String _formatIsoDate(DateTime date) {
    return '${date.year.toString().padLeft(4, '0')}-'
        '${date.month.toString().padLeft(2, '0')}-'
        '${date.day.toString().padLeft(2, '0')}';
  }

  static Map<String, dynamic> _decodeJsonMap(String raw) {
    if (raw.trim().isEmpty) return <String, dynamic>{};
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) return decoded;
      if (decoded is Map) {
        return decoded.map((k, v) => MapEntry('$k', v));
      }
    } catch (_) {
      // Ignora JSON inválido
    }
    return <String, dynamic>{};
  }
}
