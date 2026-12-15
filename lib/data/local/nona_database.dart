import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';

import '../models/app_preferences.dart';

part 'nona_database.g.dart';

/// Perfil local aislado por `accountScope` ('guest' o `user_id` de Supabase).
class LocalPlayerProfiles extends Table {
  TextColumn get accountScope => text()();
  TextColumn get displayName => text().nullable()();
  TextColumn get avatarKey => text().nullable()();
  IntColumn get xpTotal => integer().withDefault(const Constant(0))();
  IntColumn get level => integer().withDefault(const Constant(1))();
  IntColumn get loginStreak => integer().withDefault(const Constant(0))();
  TextColumn get lastLoginDate => text().nullable()();
  TextColumn get preferencesJson => text().withDefault(const Constant('{}'))();
  TextColumn get subscriptionTier =>
      text().withDefault(const Constant('free'))();
  DateTimeColumn get subscriptionExpiresAt => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {accountScope};
}

/// Estadísticas por dificultad aisladas por `accountScope`.
class LocalPlayerStats extends Table {
  TextColumn get accountScope => text()();
  TextColumn get difficulty => text()();
  IntColumn get gamesStarted => integer().withDefault(const Constant(0))();
  IntColumn get gamesWon => integer().withDefault(const Constant(0))();
  IntColumn get gamesLost => integer().withDefault(const Constant(0))();
  IntColumn get bestTimeSeconds => integer().nullable()();
  IntColumn get averageTimeSeconds => integer().nullable()();
  IntColumn get currentStreak => integer().withDefault(const Constant(0))();
  IntColumn get bestStreak => integer().withDefault(const Constant(0))();
  IntColumn get perfectGames => integer().withDefault(const Constant(0))();
  IntColumn get noHintWins => integer().withDefault(const Constant(0))();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {accountScope, difficulty};
}

/// Progreso de las 12 insignias aislado por `accountScope`.
class LocalPlayerBadges extends Table {
  TextColumn get accountScope => text()();
  TextColumn get badgeKey => text()();
  IntColumn get progress => integer().withDefault(const Constant(0))();
  DateTimeColumn get unlockedAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {accountScope, badgeKey};
}

/// Partidas guardadas (en progreso o finalizadas) aisladas por `accountScope`.
class LocalSavedGames extends Table {
  TextColumn get accountScope => text()();
  TextColumn get id => text()();
  TextColumn get mode => text()();
  TextColumn get difficulty => text()();
  TextColumn get challengeDate => text().nullable()();
  TextColumn get puzzleGrid => text()();
  TextColumn get solutionGrid => text()();
  TextColumn get currentGrid => text()();
  TextColumn get notesJson => text().withDefault(const Constant('{}'))();
  IntColumn get mistakesCount => integer().withDefault(const Constant(0))();
  IntColumn get hintsUsed => integer().withDefault(const Constant(0))();
  IntColumn get freeHintsUsed => integer().withDefault(const Constant(0))();
  IntColumn get rewardedHintsUsed => integer().withDefault(const Constant(0))();
  IntColumn get elapsedSeconds => integer().withDefault(const Constant(0))();
  TextColumn get status => text().withDefault(const Constant('in_progress'))();
  DateTimeColumn get clientUpdatedAt =>
      dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {accountScope, id};
}

/// Desafíos diarios completados aislados por `accountScope`.
class LocalDailyCompletions extends Table {
  TextColumn get accountScope => text()();
  TextColumn get challengeDate => text()();
  IntColumn get elapsedSeconds => integer()();
  IntColumn get mistakesCount => integer().withDefault(const Constant(0))();
  DateTimeColumn get completedAt =>
      dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {accountScope, challengeDate};
}

/// Cola local de operaciones pendientes hacia `sudoku.*` al recuperar conexión.
class SyncQueueEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get accountScope => text()();
  TextColumn get entityType => text()();
  TextColumn get entityKey => text()();
  TextColumn get operation => text()();
  TextColumn get payloadJson => text()();
  DateTimeColumn get clientUpdatedAt => dateTime()();
  IntColumn get retryCount => integer().withDefault(const Constant(0))();
  TextColumn get lastError => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

@DriftDatabase(
  tables: [
    LocalPlayerProfiles,
    LocalPlayerStats,
    LocalPlayerBadges,
    LocalSavedGames,
    LocalDailyCompletions,
    SyncQueueEntries,
  ],
)
class NonaDatabase extends _$NonaDatabase {
  NonaDatabase([QueryExecutor? executor])
      : super(executor ?? _openConnection());

  NonaDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 1;

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'nona_sudoku_db',
      native: const DriftNativeOptions(
        databaseDirectory: getApplicationSupportDirectory,
      ),
    );
  }

  // --- Perfil y Preferencias ---

  Future<LocalPlayerProfile?> getProfile(String scope) {
    return (select(localPlayerProfiles)
          ..where((t) => t.accountScope.equals(scope)))
        .getSingleOrNull();
  }

  Future<LocalPlayerProfile> getOrCreateProfile(
    String scope, {
    DateTime? now,
  }) async {
    final existing = await getProfile(scope);
    if (existing != null) return existing;

    final ts = now ?? DateTime.now().toUtc();
    await into(localPlayerProfiles).insertOnConflictUpdate(
      LocalPlayerProfilesCompanion.insert(
        accountScope: scope,
        createdAt: Value(ts),
        updatedAt: Value(ts),
      ),
    );
    return (await getProfile(scope))!;
  }

  Future<void> upsertProfile(LocalPlayerProfilesCompanion entry) {
    return into(localPlayerProfiles).insertOnConflictUpdate(entry);
  }

  Future<AppPreferences> readPreferences(String scope) async {
    final profile = await getProfile(scope);
    if (profile == null) return const AppPreferences();
    return AppPreferences.fromJsonString(profile.preferencesJson);
  }

  Future<void> savePreferences(
    String scope,
    AppPreferences preferences, {
    DateTime? now,
  }) async {
    final ts = now ?? DateTime.now().toUtc();
    await getOrCreateProfile(scope, now: ts);
    await (update(localPlayerProfiles)
          ..where((t) => t.accountScope.equals(scope)))
        .write(
          LocalPlayerProfilesCompanion(
            preferencesJson: Value(preferences.toJsonString()),
            updatedAt: Value(ts),
          ),
        );
  }

  // --- Estadísticas ---

  Future<List<LocalPlayerStat>> getStatsForScope(String scope) {
    return (select(localPlayerStats)
          ..where((t) => t.accountScope.equals(scope)))
        .get();
  }

  Future<LocalPlayerStat?> getStat(String scope, String difficulty) {
    return (select(localPlayerStats)
          ..where(
            (t) =>
                t.accountScope.equals(scope) & t.difficulty.equals(difficulty),
          ))
        .getSingleOrNull();
  }

  Future<void> upsertStat(LocalPlayerStatsCompanion entry) {
    return into(localPlayerStats).insertOnConflictUpdate(entry);
  }

  // --- Insignias ---

  Future<List<LocalPlayerBadge>> getBadgesForScope(String scope) {
    return (select(localPlayerBadges)
          ..where((t) => t.accountScope.equals(scope)))
        .get();
  }

  Future<void> upsertBadge(LocalPlayerBadgesCompanion entry) {
    return into(localPlayerBadges).insertOnConflictUpdate(entry);
  }

  // --- Partidas guardadas ---

  Future<List<LocalSavedGame>> getSavedGamesForScope(String scope) {
    return localPlayerGamesQuery(scope).get();
  }

  SimpleSelectStatement<$LocalSavedGamesTable, LocalSavedGame>
  localPlayerGamesQuery(String scope) {
    return select(localSavedGames)
      ..where((t) => t.accountScope.equals(scope))
      ..orderBy([(t) => OrderingTerm.desc(t.clientUpdatedAt)]);
  }

  Future<LocalSavedGame?> getActiveSavedGame(String scope) {
    return (select(localSavedGames)
          ..where(
            (t) =>
                t.accountScope.equals(scope) & t.status.equals('in_progress'),
          )
          ..orderBy([(t) => OrderingTerm.desc(t.clientUpdatedAt)])
          ..limit(1))
        .getSingleOrNull();
  }

  Future<LocalSavedGame?> getSavedGameById(String scope, String gameId) {
    return (select(localSavedGames)
          ..where((t) => t.accountScope.equals(scope) & t.id.equals(gameId)))
        .getSingleOrNull();
  }

  Future<void> upsertSavedGame(LocalSavedGamesCompanion entry) {
    return into(localSavedGames).insertOnConflictUpdate(entry);
  }

  Future<bool> hasZeroMistakeWinForDifficulty(
    String scope,
    String difficulty,
  ) async {
    final row =
        await (select(localSavedGames)
              ..where(
                (t) =>
                    t.accountScope.equals(scope) &
                    t.difficulty.equals(difficulty) &
                    t.status.equals('won') &
                    t.mistakesCount.equals(0),
              )
              ..limit(1))
            .getSingleOrNull();
    return row != null;
  }

  // --- Desafíos diarios ---

  Future<List<LocalDailyCompletion>> getDailyCompletionsForScope(String scope) {
    return (select(localDailyCompletions)
          ..where((t) => t.accountScope.equals(scope))
          ..orderBy([(t) => OrderingTerm.desc(t.challengeDate)]))
        .get();
  }

  Future<LocalDailyCompletion?> getDailyCompletion(
    String scope,
    String challengeDate,
  ) {
    return (select(localDailyCompletions)
          ..where(
            (t) =>
                t.accountScope.equals(scope) &
                t.challengeDate.equals(challengeDate),
          ))
        .getSingleOrNull();
  }

  Future<void> upsertDailyCompletion(LocalDailyCompletionsCompanion entry) {
    return into(localDailyCompletions).insertOnConflictUpdate(entry);
  }

  // --- Cola de sincronización offline ---

  /// Encola o coalesce de forma idempotente una mutación pendiente para `(accountScope, entityType, entityKey)`.
  Future<void> enqueueSync({
    required String accountScope,
    required String entityType,
    required String entityKey,
    required String operation,
    required String payloadJson,
    required DateTime clientUpdatedAt,
    DateTime? now,
  }) async {
    await transaction(() async {
      await (delete(syncQueueEntries)..where(
            (t) =>
                t.accountScope.equals(accountScope) &
                t.entityType.equals(entityType) &
                t.entityKey.equals(entityKey),
          ))
          .go();

      await into(syncQueueEntries).insert(
        SyncQueueEntriesCompanion.insert(
          accountScope: accountScope,
          entityType: entityType,
          entityKey: entityKey,
          operation: operation,
          payloadJson: payloadJson,
          clientUpdatedAt: clientUpdatedAt,
          createdAt: Value(now ?? DateTime.now().toUtc()),
        ),
      );
    });
  }

  Future<List<SyncQueueEntry>> getPendingSyncItems(String scope) {
    return (select(syncQueueEntries)
          ..where((t) => t.accountScope.equals(scope))
          ..orderBy([(t) => OrderingTerm.asc(t.id)]))
        .get();
  }

  Future<void> deleteSyncItem(int id) {
    return (delete(syncQueueEntries)..where((t) => t.id.equals(id))).go();
  }

  Future<void> recordSyncFailure(int id, String errorMessage) async {
    final existing = await (select(syncQueueEntries)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    if (existing == null) return;
    await (update(syncQueueEntries)..where((t) => t.id.equals(id))).write(
      SyncQueueEntriesCompanion(
        retryCount: Value(existing.retryCount + 1),
        lastError: Value(errorMessage),
      ),
    );
  }
}
