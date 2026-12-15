import 'package:supabase_flutter/supabase_flutter.dart';

import '../config/supabase_env.dart';

class RemotePlayerProfile {
  const RemotePlayerProfile({
    required this.userId,
    this.displayName,
    this.avatarKey,
    this.xpTotal = 0,
    this.level = 1,
    this.loginStreak = 0,
    this.lastLoginDate,
    this.preferences = const <String, dynamic>{},
    this.updatedAt,
  });

  final String userId;
  final String? displayName;
  final String? avatarKey;
  final int xpTotal;
  final int level;
  final int loginStreak;
  final String? lastLoginDate;
  final Map<String, dynamic> preferences;
  final DateTime? updatedAt;

  Map<String, dynamic> toUpsertMap() {
    return <String, dynamic>{
      'user_id': userId,
      'display_name': displayName,
      'avatar_key': avatarKey,
      'xp_total': xpTotal,
      'level': level,
      'login_streak': loginStreak,
      'last_login_date': lastLoginDate,
      'preferences': preferences,
    };
  }

  factory RemotePlayerProfile.fromMap(Map<String, dynamic> map) {
    final rawPrefs = map['preferences'];
    final prefs = rawPrefs is Map<String, dynamic>
        ? rawPrefs
        : (rawPrefs is Map
            ? rawPrefs.map((k, v) => MapEntry('$k', v))
            : <String, dynamic>{});

    return RemotePlayerProfile(
      userId: '${map['user_id']}',
      displayName: map['display_name'] as String?,
      avatarKey: map['avatar_key'] as String?,
      xpTotal: (map['xp_total'] as int?) ?? 0,
      level: (map['level'] as int?) ?? 1,
      loginStreak: (map['login_streak'] as int?) ?? 0,
      lastLoginDate: map['last_login_date'] as String?,
      preferences: prefs,
      updatedAt: map['updated_at'] is String
          ? DateTime.tryParse(map['updated_at'] as String)
          : null,
    );
  }
}

class RemotePlayerStat {
  const RemotePlayerStat({
    required this.userId,
    required this.difficulty,
    this.gamesStarted = 0,
    this.gamesWon = 0,
    this.gamesLost = 0,
    this.bestTimeSeconds,
    this.averageTimeSeconds,
    this.currentStreak = 0,
    this.bestStreak = 0,
    this.perfectGames = 0,
    this.updatedAt,
  });

  final String userId;
  final String difficulty;
  final int gamesStarted;
  final int gamesWon;
  final int gamesLost;
  final int? bestTimeSeconds;
  final int? averageTimeSeconds;
  final int currentStreak;
  final int bestStreak;
  final int perfectGames;
  final DateTime? updatedAt;

  Map<String, dynamic> toUpsertMap() {
    return <String, dynamic>{
      'user_id': userId,
      'difficulty': difficulty,
      'games_started': gamesStarted,
      'games_won': gamesWon,
      'games_lost': gamesLost,
      'best_time_seconds': bestTimeSeconds,
      'average_time_seconds': averageTimeSeconds,
      'current_streak': currentStreak,
      'best_streak': bestStreak,
      'perfect_games': perfectGames,
    };
  }

  factory RemotePlayerStat.fromMap(Map<String, dynamic> map) {
    return RemotePlayerStat(
      userId: '${map['user_id']}',
      difficulty: '${map['difficulty']}',
      gamesStarted: (map['games_started'] as int?) ?? 0,
      gamesWon: (map['games_won'] as int?) ?? 0,
      gamesLost: (map['games_lost'] as int?) ?? 0,
      bestTimeSeconds: map['best_time_seconds'] as int?,
      averageTimeSeconds: map['average_time_seconds'] as int?,
      currentStreak: (map['current_streak'] as int?) ?? 0,
      bestStreak: (map['best_streak'] as int?) ?? 0,
      perfectGames: (map['perfect_games'] as int?) ?? 0,
      updatedAt: map['updated_at'] is String
          ? DateTime.tryParse(map['updated_at'] as String)
          : null,
    );
  }
}

class RemotePlayerBadge {
  const RemotePlayerBadge({
    required this.userId,
    required this.badgeKey,
    this.progress = 0,
    this.unlockedAt,
    this.updatedAt,
  });

  final String userId;
  final String badgeKey;
  final int progress;
  final DateTime? unlockedAt;
  final DateTime? updatedAt;

  Map<String, dynamic> toUpsertMap() {
    return <String, dynamic>{
      'user_id': userId,
      'badge_key': badgeKey,
      'progress': progress,
      'unlocked_at': unlockedAt?.toUtc().toIso8601String(),
    };
  }

  factory RemotePlayerBadge.fromMap(Map<String, dynamic> map) {
    return RemotePlayerBadge(
      userId: '${map['user_id']}',
      badgeKey: '${map['badge_key']}',
      progress: (map['progress'] as int?) ?? 0,
      unlockedAt: map['unlocked_at'] is String
          ? DateTime.tryParse(map['unlocked_at'] as String)
          : null,
      updatedAt: map['updated_at'] is String
          ? DateTime.tryParse(map['updated_at'] as String)
          : null,
    );
  }
}

class RemoteSavedGame {
  const RemoteSavedGame({
    required this.id,
    required this.userId,
    required this.mode,
    required this.difficulty,
    required this.puzzleGrid,
    required this.solutionGrid,
    required this.currentGrid,
    required this.notesJson,
    this.mistakesCount = 0,
    this.hintsUsed = 0,
    this.elapsedSeconds = 0,
    this.status = 'in_progress',
    required this.clientUpdatedAt,
  });

  final String id;
  final String userId;
  final String mode;
  final String difficulty;
  final String puzzleGrid;
  final String solutionGrid;
  final String currentGrid;
  final Map<String, dynamic> notesJson;
  final int mistakesCount;
  final int hintsUsed;
  final int elapsedSeconds;
  final String status;
  final DateTime clientUpdatedAt;

  Map<String, dynamic> toUpsertMap() {
    return <String, dynamic>{
      'id': id,
      'user_id': userId,
      'mode': mode,
      'difficulty': difficulty,
      'puzzle_grid': puzzleGrid,
      'solution_grid': solutionGrid,
      'current_grid': currentGrid,
      'notes_json': notesJson,
      'mistakes_count': mistakesCount,
      'hints_used': hintsUsed,
      'elapsed_seconds': elapsedSeconds,
      'status': status,
      'client_updated_at': clientUpdatedAt.toUtc().toIso8601String(),
    };
  }

  factory RemoteSavedGame.fromMap(Map<String, dynamic> map) {
    final rawNotes = map['notes_json'];
    final notes = rawNotes is Map<String, dynamic>
        ? rawNotes
        : (rawNotes is Map
            ? rawNotes.map((k, v) => MapEntry('$k', v))
            : <String, dynamic>{});

    return RemoteSavedGame(
      id: '${map['id']}',
      userId: '${map['user_id']}',
      mode: '${map['mode']}',
      difficulty: '${map['difficulty']}',
      puzzleGrid: '${map['puzzle_grid']}',
      solutionGrid: '${map['solution_grid']}',
      currentGrid: '${map['current_grid']}',
      notesJson: notes,
      mistakesCount: (map['mistakes_count'] as int?) ?? 0,
      hintsUsed: (map['hints_used'] as int?) ?? 0,
      elapsedSeconds: (map['elapsed_seconds'] as int?) ?? 0,
      status: (map['status'] as String?) ?? 'in_progress',
      clientUpdatedAt: DateTime.parse('${map['client_updated_at']}').toUtc(),
    );
  }
}

class RemoteDailyCompletion {
  const RemoteDailyCompletion({
    required this.userId,
    required this.challengeDate,
    required this.elapsedSeconds,
    this.mistakesCount = 0,
    required this.completedAt,
  });

  final String userId;
  final String challengeDate;
  final int elapsedSeconds;
  final int mistakesCount;
  final DateTime completedAt;

  Map<String, dynamic> toUpsertMap() {
    return <String, dynamic>{
      'user_id': userId,
      'challenge_date': challengeDate,
      'elapsed_seconds': elapsedSeconds,
      'mistakes_count': mistakesCount,
      'completed_at': completedAt.toUtc().toIso8601String(),
    };
  }

  factory RemoteDailyCompletion.fromMap(Map<String, dynamic> map) {
    return RemoteDailyCompletion(
      userId: '${map['user_id']}',
      challengeDate: '${map['challenge_date']}',
      elapsedSeconds: (map['elapsed_seconds'] as int?) ?? 0,
      mistakesCount: (map['mistakes_count'] as int?) ?? 0,
      completedAt: DateTime.parse('${map['completed_at']}').toUtc(),
    );
  }
}

/// Fuente de datos remota sobre el esquema `sudoku` en Supabase.
abstract interface class SudokuRemoteDataSource {
  Future<RemotePlayerProfile?> fetchProfile(String userId);
  Future<void> upsertProfile(RemotePlayerProfile profile);

  Future<List<RemotePlayerStat>> fetchStats(String userId);
  Future<void> upsertStats(List<RemotePlayerStat> stats);

  Future<List<RemotePlayerBadge>> fetchBadges(String userId);
  Future<void> upsertBadges(List<RemotePlayerBadge> badges);

  Future<List<RemoteSavedGame>> fetchSavedGames(String userId);
  Future<void> upsertSavedGames(List<RemoteSavedGame> games);

  Future<List<RemoteDailyCompletion>> fetchDailyCompletions(String userId);
  Future<void> upsertDailyCompletions(List<RemoteDailyCompletion> completions);
}

class SupabaseSudokuRemoteDataSource implements SudokuRemoteDataSource {
  const SupabaseSudokuRemoteDataSource(this._client);

  final SupabaseClient _client;

  SupabaseQueryBuilder _table(String name) =>
      _client.schema(SupabaseEnv.sudokuSchema).from(name);

  @override
  Future<RemotePlayerProfile?> fetchProfile(String userId) async {
    final row = await _table('player_profiles')
        .select()
        .eq('user_id', userId)
        .maybeSingle();
    if (row == null) return null;
    return RemotePlayerProfile.fromMap(row);
  }

  @override
  Future<void> upsertProfile(RemotePlayerProfile profile) async {
    await _table('player_profiles').upsert(
      profile.toUpsertMap(),
      onConflict: 'user_id',
    );
  }

  @override
  Future<List<RemotePlayerStat>> fetchStats(String userId) async {
    final rows = await _table('player_stats').select().eq('user_id', userId);
    return [for (final r in rows) RemotePlayerStat.fromMap(r)];
  }

  @override
  Future<void> upsertStats(List<RemotePlayerStat> stats) async {
    if (stats.isEmpty) return;
    await _table('player_stats').upsert(
      [for (final s in stats) s.toUpsertMap()],
      onConflict: 'user_id,difficulty',
    );
  }

  @override
  Future<List<RemotePlayerBadge>> fetchBadges(String userId) async {
    final rows = await _table('player_badges').select().eq('user_id', userId);
    return [for (final r in rows) RemotePlayerBadge.fromMap(r)];
  }

  @override
  Future<void> upsertBadges(List<RemotePlayerBadge> badges) async {
    if (badges.isEmpty) return;
    await _table('player_badges').upsert(
      [for (final b in badges) b.toUpsertMap()],
      onConflict: 'user_id,badge_key',
    );
  }

  @override
  Future<List<RemoteSavedGame>> fetchSavedGames(String userId) async {
    final rows = await _table('saved_games').select().eq('user_id', userId);
    return [for (final r in rows) RemoteSavedGame.fromMap(r)];
  }

  @override
  Future<void> upsertSavedGames(List<RemoteSavedGame> games) async {
    if (games.isEmpty) return;
    await _table('saved_games').upsert(
      [for (final g in games) g.toUpsertMap()],
      onConflict: 'id',
    );
  }

  @override
  Future<List<RemoteDailyCompletion>> fetchDailyCompletions(
    String userId,
  ) async {
    final rows =
        await _table('daily_completions').select().eq('user_id', userId);
    return [for (final r in rows) RemoteDailyCompletion.fromMap(r)];
  }

  @override
  Future<void> upsertDailyCompletions(
    List<RemoteDailyCompletion> completions,
  ) async {
    if (completions.isEmpty) return;
    await _table('daily_completions').upsert(
      [for (final c in completions) c.toUpsertMap()],
      onConflict: 'user_id,challenge_date',
    );
  }
}
