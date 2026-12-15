import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:nona_sudoku/data/local/nona_database.dart';
import 'package:nona_sudoku/data/repositories/sudoku_repository.dart';
import 'package:nona_sudoku/data/services/connectivity_service.dart';
import 'package:nona_sudoku/data/services/sudoku_remote_service.dart';
import 'package:nona_sudoku/domain/models/sudoku_board.dart';
import 'package:nona_sudoku/domain/models/sudoku_difficulty.dart';
import 'package:nona_sudoku/domain/models/sudoku_game_state.dart';
import 'package:nona_sudoku/domain/services/sudoku_game_engine.dart';
import 'package:test/test.dart';

class _ToggleConnectivity implements ConnectivityService {
  _ToggleConnectivity(this.connected);
  bool connected;

  @override
  Future<bool> hasConnection() async => connected;

  @override
  Stream<bool> get onConnectivityChanged => const Stream<bool>.empty();
}

class _FakeRemoteDataSource implements SudokuRemoteDataSource {
  RemotePlayerProfile? profile;
  List<RemotePlayerStat> stats = <RemotePlayerStat>[];
  List<RemotePlayerBadge> badges = <RemotePlayerBadge>[];
  List<RemoteSavedGame> savedGames = <RemoteSavedGame>[];
  List<RemoteDailyCompletion> dailyCompletions = <RemoteDailyCompletion>[];

  int upsertCalls = 0;

  @override
  Future<RemotePlayerProfile?> fetchProfile(String userId) async => profile;

  @override
  Future<void> upsertProfile(RemotePlayerProfile p) async {
    upsertCalls++;
    profile = p;
  }

  @override
  Future<List<RemotePlayerStat>> fetchStats(String userId) async => stats;

  @override
  Future<void> upsertStats(List<RemotePlayerStat> s) async {
    upsertCalls++;
    stats = s;
  }

  @override
  Future<List<RemotePlayerBadge>> fetchBadges(String userId) async => badges;

  @override
  Future<void> upsertBadges(List<RemotePlayerBadge> b) async {
    upsertCalls++;
    badges = b;
  }

  @override
  Future<List<RemoteSavedGame>> fetchSavedGames(String userId) async =>
      savedGames;

  @override
  Future<void> upsertSavedGames(List<RemoteSavedGame> g) async {
    upsertCalls++;
    savedGames = g;
  }

  @override
  Future<List<RemoteDailyCompletion>> fetchDailyCompletions(
    String userId,
  ) async =>
      dailyCompletions;

  @override
  Future<void> upsertDailyCompletions(List<RemoteDailyCompletion> d) async {
    upsertCalls++;
    dailyCompletions = d;
  }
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

  group('AccountMergeEngine & SyncQueue', () {
    late NonaDatabase db;
    late _FakeRemoteDataSource remote;
    late _ToggleConnectivity connectivity;
    late SudokuRepository repo;

    setUp(() {
      db = NonaDatabase.forTesting(NativeDatabase.memory());
      remote = _FakeRemoteDataSource();
      connectivity = _ToggleConnectivity(true);
      repo = SudokuRepository(
        database: db,
        remote: remote,
        connectivity: connectivity,
      );
    });

    tearDown(() async {
      await db.close();
    });

    test(
      'fusiona invitado y remoto: GREATEST rachas/EXP, LEAST tiempos, unión diarios y client_updated_at',
      () async {
        const uid = 'user-uid-1';
        final tOlder = DateTime.utc(2026, 12, 14, 10);
        final tNewer = DateTime.utc(2026, 12, 15, 18);

        // Datos locales de invitado
        await db.upsertProfile(
          LocalPlayerProfilesCompanion.insert(
            accountScope: 'guest',
            displayName: const Value('NonaGuest'),
            xpTotal: const Value(500),
            level: const Value(3),
            loginStreak: const Value(6),
            lastLoginDate: const Value('2026-12-15'),
          ),
        );
        await db.upsertStat(
          LocalPlayerStatsCompanion.insert(
            accountScope: 'guest',
            difficulty: 'easy',
            gamesStarted: const Value(8),
            gamesWon: const Value(7),
            bestTimeSeconds: const Value(145),
            currentStreak: const Value(5),
            bestStreak: const Value(5),
            perfectGames: const Value(3),
          ),
        );
        await db.upsertBadge(
          LocalPlayerBadgesCompanion.insert(
            accountScope: 'guest',
            badgeKey: 'first_win',
            progress: const Value(1),
            unlockedAt: Value(tOlder),
          ),
        );
        await db.upsertDailyCompletion(
          LocalDailyCompletionsCompanion.insert(
            accountScope: 'guest',
            challengeDate: '2026-12-14',
            elapsedSeconds: 210,
            completedAt: Value(tOlder),
          ),
        );
        await db.upsertSavedGame(
          LocalSavedGamesCompanion.insert(
            accountScope: 'guest',
            id: 'conflict-local-wins',
            mode: 'classic',
            difficulty: 'medium',
            puzzleGrid: puzzle,
            solutionGrid: solution,
            currentGrid: '534${puzzle.substring(3)}',
            elapsedSeconds: const Value(300),
            clientUpdatedAt: Value(tNewer),
          ),
        );
        await db.upsertSavedGame(
          LocalSavedGamesCompanion.insert(
            accountScope: 'guest',
            id: 'conflict-remote-wins',
            mode: 'classic',
            difficulty: 'hard',
            puzzleGrid: puzzle,
            solutionGrid: solution,
            currentGrid: puzzle,
            elapsedSeconds: const Value(50),
            clientUpdatedAt: Value(tOlder),
          ),
        );

        // Datos remotos de la cuenta
        remote.profile = RemotePlayerProfile(
          userId: uid,
          displayName: 'NonaRemote',
          xpTotal: 1700, // Nivel 6 en curva al doble
          level: 6,
          loginStreak: 3,
          lastLoginDate: '2026-12-13',
          updatedAt: tOlder,
        );
        remote.stats = [
          const RemotePlayerStat(
            userId: uid,
            difficulty: 'easy',
            gamesStarted: 12,
            gamesWon: 10,
            bestTimeSeconds: 180, // invitado tuvo 145 -> gana 145
            currentStreak: 2,
            bestStreak: 9, // remoto tuvo 9 -> gana 9
            perfectGames: 2,
          ),
          const RemotePlayerStat(
            userId: uid,
            difficulty: 'medium',
            gamesStarted: 4,
            gamesWon: 3,
            bestTimeSeconds: null, // ignorar nulos
          ),
        ];
        remote.badges = [
          RemotePlayerBadge(
            userId: uid,
            badgeKey: 'first_win',
            progress: 1,
            unlockedAt: tNewer,
          ),
          const RemotePlayerBadge(
            userId: uid,
            badgeKey: 'hard_conqueror',
            progress: 4,
          ),
        ];
        remote.dailyCompletions = [
          RemoteDailyCompletion(
            userId: uid,
            challengeDate: '2026-12-14',
            elapsedSeconds: 190, // menor tiempo para la misma fecha
            completedAt: tNewer,
          ),
          RemoteDailyCompletion(
            userId: uid,
            challengeDate: '2026-12-15',
            elapsedSeconds: 240,
            completedAt: tNewer,
          ),
        ];
        remote.savedGames = [
          RemoteSavedGame(
            id: 'conflict-local-wins',
            userId: uid,
            mode: 'classic',
            difficulty: 'medium',
            puzzleGrid: puzzle,
            solutionGrid: solution,
            currentGrid: puzzle,
            notesJson: const <String, dynamic>{},
            elapsedSeconds: 120,
            clientUpdatedAt: tOlder,
          ),
          RemoteSavedGame(
            id: 'conflict-remote-wins',
            userId: uid,
            mode: 'classic',
            difficulty: 'hard',
            puzzleGrid: puzzle,
            solutionGrid: solution,
            currentGrid: '5346${puzzle.substring(4)}',
            notesJson: const <String, dynamic>{},
            elapsedSeconds: 410,
            clientUpdatedAt: tNewer,
          ),
        ];

        await repo.linkAndMergeGuestIntoAccount(uid, now: tNewer);

        expect(repo.activeAccountScope, equals(uid));

        final mergedProfile = await db.getProfile(uid);
        expect(mergedProfile?.xpTotal, equals(1700));
        expect(mergedProfile?.level, equals(6));
        expect(mergedProfile?.loginStreak, equals(6));
        expect(mergedProfile?.lastLoginDate, equals('2026-12-15'));

        final easyStat = await db.getStat(uid, 'easy');
        expect(easyStat?.gamesWon, equals(10));
        expect(easyStat?.bestTimeSeconds, equals(145));
        expect(easyStat?.bestStreak, equals(9));
        expect(easyStat?.currentStreak, equals(5));
        expect(easyStat?.perfectGames, equals(3));

        final mediumStat = await db.getStat(uid, 'medium');
        expect(mediumStat?.bestTimeSeconds, isNull);

        final dailies = await db.getDailyCompletionsForScope(uid);
        expect(dailies.length, equals(2));
        final dec14 = dailies.firstWhere((d) => d.challengeDate == '2026-12-14');
        expect(dec14.elapsedSeconds, equals(190));

        final gLocalWins = await db.getSavedGameById(uid, 'conflict-local-wins');
        expect(gLocalWins?.elapsedSeconds, equals(300));
        final gRemoteWins =
            await db.getSavedGameById(uid, 'conflict-remote-wins');
        expect(gRemoteWins?.elapsedSeconds, equals(410));

        final badges = await db.getBadgesForScope(uid);
        expect(badges.length, equals(2));
        expect(
          badges.firstWhere((b) => b.badgeKey == 'first_win').unlockedAt?.toUtc(),
          equals(tOlder),
        );
      },
    );

    test(
      'encola cambios en sync_queue cuando está offline y los sincroniza al volver la red',
      () async {
        const uid = 'user-sync-1';
        const engine = SudokuGameEngine();
        repo.setActiveAccountScope(uid);

        connectivity.connected = false;
        final game = engine.startGame(
          mode: GameMode.classic,
          difficulty: SudokuDifficulty.easy,
          board: SudokuBoard.fromStrings(
            puzzleGrid: puzzle,
            solutionGrid: solution,
          ),
        );
        await repo.saveGameState(gameId: 'queued-game-1', state: game);
        await repo.updateDisplayName('OfflineSyncUser');

        final pendingBefore = await db.getPendingSyncItems(uid);
        expect(pendingBefore.length, equals(2));
        expect(remote.upsertCalls, equals(0));

        // Vuelve la conexión
        connectivity.connected = true;
        final flushed = await repo.flushSyncQueue();
        expect(flushed, equals(2));

        final pendingAfter = await db.getPendingSyncItems(uid);
        expect(pendingAfter, isEmpty);
        expect(remote.profile?.displayName, equals('OfflineSyncUser'));
        expect(remote.savedGames.first.id, equals('queued-game-1'));
      },
    );
  });
}
