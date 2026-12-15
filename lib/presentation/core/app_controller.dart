import 'dart:async';

import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../data/config/supabase_env.dart';
import '../../data/local/nona_database.dart';
import '../../data/models/app_preferences.dart';
import '../../data/models/core_models.dart';
import '../../data/repositories/sudoku_repository.dart';
import '../../data/services/app_version_service.dart';
import '../../data/services/auth_service.dart';
import '../../data/services/connectivity_service.dart';
import '../../data/services/core_rpc_service.dart';
import '../../data/services/sudoku_remote_service.dart';
import '../../domain/models/badge_definition.dart';
import '../../domain/models/progression_models.dart';
import '../../domain/models/sudoku_difficulty.dart';
import '../../domain/models/sudoku_game_state.dart';
import '../../domain/services/daily_challenge_generator.dart';
import '../../domain/services/progression_engine.dart';
import '../../domain/services/sudoku_game_engine.dart';
import '../../domain/services/sudoku_generator.dart';

/// Controlador raíz de la aplicación que conecta `domain/` y `data/` con las 6 vistas.
class AppController extends ChangeNotifier {
  AppController({
    NonaDatabase? database,
    ConnectivityService? connectivityService,
    AppVersionService? appVersionService,
    CoreRpcService? coreRpcService,
    AuthService? authService,
    SudokuRemoteDataSource? remoteDataSource,
    DateTime Function()? clock,
    this.enableSupabaseInit = true,
  })  : _injectedDb = database,
        _ownsDb = database == null,
        _connectivity = connectivityService ?? PlusConnectivityService(),
        _versionService = appVersionService ?? const PackageInfoVersionService(),
        _injectedCoreRpc = coreRpcService,
        _injectedAuth = authService,
        _injectedRemote = remoteDataSource,
        _clock = clock ?? DateTime.now;

  final NonaDatabase? _injectedDb;
  final bool _ownsDb;
  final ConnectivityService _connectivity;
  final AppVersionService _versionService;
  final CoreRpcService? _injectedCoreRpc;
  final AuthService? _injectedAuth;
  final SudokuRemoteDataSource? _injectedRemote;
  final DateTime Function() _clock;
  final bool enableSupabaseInit;

  final SudokuGenerator _sudokuGenerator = SudokuGenerator();
  final DailyChallengeGenerator _dailyGenerator = DailyChallengeGenerator();
  final SudokuGameEngine gameEngine = const SudokuGameEngine();
  final ProgressionEngine progressionEngine = const ProgressionEngine();

  NonaDatabase? _db;
  SudokuRepository? _repository;
  AuthService? _authService;
  CoreRpcService? _coreRpcService;

  bool _isInitialized = false;
  bool _isBusy = false;
  String _appVersion = '1.0.0';

  AuthAccountState _account = const AuthAccountState.guest();
  AppPreferences _preferences = const AppPreferences();
  LocalPlayerProfile? _profile;
  List<LocalPlayerStat> _stats = const <LocalPlayerStat>[];
  List<LocalPlayerBadge> _badges = const <LocalPlayerBadge>[];
  List<LocalDailyCompletion> _dailyCompletions =
      const <LocalDailyCompletion>[];
  ({String gameId, SudokuGameState state})? _activeGame;

  LoginStreakResult? _todayLoginBonus;
  CoreActivityDecision? _gateDecision;
  ActiveBanner? _activeBanner;
  SubscriptionEntitlement _entitlement =
      const SubscriptionEntitlement(tier: 'free');
  bool _hasZeroMistakeMediumWin = false;

  bool get isInitialized => _isInitialized;
  bool get isBusy => _isBusy;
  String get appVersion => _appVersion;

  AuthAccountState get account => _account;
  AppPreferences get preferences => _preferences;
  LocalPlayerProfile? get profile => _profile;
  List<LocalPlayerStat> get stats => _stats;
  List<LocalPlayerBadge> get badges => _badges;
  List<LocalDailyCompletion> get dailyCompletions => _dailyCompletions;
  ({String gameId, SudokuGameState state})? get activeGame => _activeGame;
  LoginStreakResult? get todayLoginBonus => _todayLoginBonus;
  CoreActivityDecision? get gateDecision => _gateDecision;
  ActiveBanner? get activeBanner => _activeBanner;
  SubscriptionEntitlement get entitlement => _entitlement;

  bool get isAdFree => _entitlement.isAdFreeAt(_clock().toUtc());
  bool get hasZeroMistakeMediumWin => _hasZeroMistakeMediumWin;

  bool isDifficultyUnlocked(SudokuDifficulty difficulty) =>
      progressionEngine.isDifficultyUnlocked(
        difficulty,
        levelProgress.level,
        hasZeroMistakeMediumWin: _hasZeroMistakeMediumWin,
      );

  SudokuRepository get repository => _repository!;

  LevelProgress get levelProgress =>
      progressionEngine.evaluateLevelProgress(_profile?.xpTotal ?? 0);

  ThemeMode get themeMode {
    switch (_preferences.themePreference) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  /// Inicializa Supabase (si está configurado), Drift, racha diaria y RPC `core.record_activity`.
  Future<void> bootstrap() async {
    if (_isInitialized) return;

    SupabaseClient? supabaseClient;
    if (enableSupabaseInit && SupabaseEnv.isSupabaseConfigured) {
      try {
        final instance = await Supabase.initialize(
          url: SupabaseEnv.supabaseUrl,
          publishableKey: SupabaseEnv.supabaseAnonKey,
        );
        supabaseClient = instance.client;
      } catch (_) {
        try {
          supabaseClient = Supabase.instance.client;
        } catch (_) {
          supabaseClient = null;
        }
      }
    }

    try {
      _appVersion = await _versionService.getVersionName();
    } catch (_) {
      _appVersion = '1.0.0';
    }

    _db = _injectedDb ?? NonaDatabase();
    _coreRpcService = _injectedCoreRpc ??
        (supabaseClient != null
            ? CoreRpcService(
                gateway: SupabaseCoreRpcGateway(supabaseClient),
                clock: _clock,
              )
            : null);
    _authService = _injectedAuth ??
        AuthService(
          supabaseClient: supabaseClient,
          coreRpcService: _coreRpcService,
        );
    final remote = _injectedRemote ??
        (supabaseClient != null
            ? SupabaseSudokuRemoteDataSource(supabaseClient)
            : null);

    _account = _authService!.currentAccountState();
    _repository = SudokuRepository(
      database: _db!,
      remote: remote,
      connectivity: _connectivity,
      progressionEngine: progressionEngine,
      initialAccountScope: _account.accountScope,
    );

    await _loadLocalState();
    await _claimDailyLoginOnStart();

    _isInitialized = true;
    notifyListeners();

    if (_account.isAuthenticated) {
      unawaited(_syncRemoteSessionState());
    }
  }

  Future<void> _loadLocalState() async {
    final repo = _repository!;
    final db = _db!;
    final scope = repo.activeAccountScope;

    _profile = await repo.getOrCreateProfile(now: _clock());
    _preferences = await repo.readPreferences();
    _stats = await db.getStatsForScope(scope);
    _badges = await db.getBadgesForScope(scope);
    _dailyCompletions = await db.getDailyCompletionsForScope(scope);
    _activeGame = await repo.loadActiveGameState();

    final mediumPerfectWins = _stats
        .where(
          (s) => s.difficulty == SudokuDifficulty.medium.id && s.perfectGames > 0,
        )
        .isNotEmpty;
    _hasZeroMistakeMediumWin =
        mediumPerfectWins ||
        await db.hasZeroMistakeWinForDifficulty(
          scope,
          SudokuDifficulty.medium.id,
        );

    _entitlement = SubscriptionEntitlement(
      tier: _profile?.subscriptionTier ?? 'free',
      expiresAt: _profile?.subscriptionExpiresAt,
    );
  }

  Future<void> _claimDailyLoginOnStart() async {
    final bonus = await _repository!.claimDailyLoginBonus(_clock());
    if (bonus.claimedToday) {
      _todayLoginBonus = bonus;
      _profile = await _repository!.getOrCreateProfile(now: _clock());
      _badges = await _db!.getBadgesForScope(_repository!.activeAccountScope);
    }
  }

  Future<void> _syncRemoteSessionState() async {
    final core = _coreRpcService;
    if (core != null && _account.isAuthenticated) {
      final decision = await core.recordActivity(appVersion: _appVersion);
      _gateDecision = decision;

      final uid = _account.userId;
      if (uid != null) {
        final fetchedEntitlement = await core.fetchSubscriptionEntitlement(uid);
        if (fetchedEntitlement != null) {
          _entitlement = fetchedEntitlement;
          await _repository!.updateCachedSubscriptionEntitlement(
            fetchedEntitlement,
            now: _clock(),
          );
        }
      }

      if (!isAdFree) {
        _activeBanner = await core.getActiveBanner();
      } else {
        _activeBanner = null;
      }
      notifyListeners();
    }

    await _repository!.trySyncInBackground();
  }

  Future<void> refreshAll() async {
    if (!_isInitialized) return;
    await _loadLocalState();
    notifyListeners();
  }

  void dismissLoginBonusBanner() {
    if (_todayLoginBonus == null) return;
    _todayLoginBonus = null;
    notifyListeners();
  }

  Future<void> savePreferences(AppPreferences next) async {
    _preferences = next;
    if (_activeGame != null) {
      _activeGame = (
        gameId: _activeGame!.gameId,
        state: _activeGame!.state.copyWith(config: next.toGameConfig()),
      );
    }
    notifyListeners();
    await _repository!.savePreferences(next, now: _clock());
  }

  Future<void> updateDisplayName(String displayName) async {
    await _repository!.updateDisplayName(displayName, now: _clock());
    await _loadLocalState();
    notifyListeners();
  }

  /// Crea una nueva partida clásica (si está desbloqueada) y la guarda en Drift.
  Future<({String gameId, SudokuGameState state})> startClassicGame(
    SudokuDifficulty difficulty,
  ) async {
    final board = _sudokuGenerator.generate(difficulty);
    final state = gameEngine.startGame(
      mode: GameMode.classic,
      difficulty: difficulty,
      board: board,
      config: _preferences.toGameConfig(),
    );
    final gameId =
        'classic_${difficulty.id}_${_clock().microsecondsSinceEpoch}';
    await _repository!.saveGameState(
      gameId: gameId,
      state: state,
      now: _clock(),
    );
    _activeGame = (gameId: gameId, state: state);
    notifyListeners();
    return _activeGame!;
  }

  /// Crea o reanuda el desafío diario determinístico para [date].
  Future<({String gameId, SudokuGameState state})> startDailyGame(
    DateTime date,
  ) async {
    final normalized = DateTime(date.year, date.month, date.day);
    final dateStr =
        '${normalized.year.toString().padLeft(4, '0')}-'
        '${normalized.month.toString().padLeft(2, '0')}-'
        '${normalized.day.toString().padLeft(2, '0')}';
    final gameId = 'daily_$dateStr';

    final existing = await _db!.getSavedGameById(
      _repository!.activeAccountScope,
      gameId,
    );
    if (existing != null && existing.status == 'in_progress') {
      final loaded = await _repository!.loadActiveGameState(
        overrideConfig: _preferences.toGameConfig(),
      );
      if (loaded != null && loaded.gameId == gameId) {
        _activeGame = loaded;
        notifyListeners();
        return loaded;
      }
    }

    final daily = _dailyGenerator.generateForDate(normalized);
    final state = gameEngine.startGame(
      mode: GameMode.daily,
      difficulty: daily.difficulty,
      board: daily.board,
      config: _preferences.toGameConfig(),
      challengeDate: daily.normalizedDate,
    );
    await _repository!.saveGameState(
      gameId: gameId,
      state: state,
      now: _clock(),
    );
    _activeGame = (gameId: gameId, state: state);
    notifyListeners();
    return _activeGame!;
  }

  Future<void> signUpWithEmail({
    required String email,
    required String password,
    String? displayName,
  }) async {
    await _runAccountTransition(() async {
      final nextAccount = await _authService!.signUpWithEmail(
        email: email,
        password: password,
        displayName: displayName,
      );
      await _completeSignIn(nextAccount);
    });
  }

  Future<void> signInWithEmail({
    required String email,
    required String password,
  }) async {
    await _runAccountTransition(() async {
      final nextAccount = await _authService!.signInWithEmail(
        email: email,
        password: password,
      );
      await _completeSignIn(nextAccount);
    });
  }

  Future<void> signInWithGoogle() async {
    await _runAccountTransition(() async {
      final nextAccount = await _authService!.signInWithGoogle();
      await _completeSignIn(nextAccount);
    });
  }

  Future<void> signOut() async {
    await _runAccountTransition(() async {
      _account = await _authService!.signOut();
      _repository!.setActiveAccountScope(_account.accountScope);
      _gateDecision = null;
      _activeBanner = null;
      await _loadLocalState();
    });
  }

  Future<void> syncNow() async {
    await _repository!.flushSyncQueue();
    await _syncRemoteSessionState();
    await _loadLocalState();
    notifyListeners();
  }

  Future<void> trackBannerClick(String campaignId) async {
    await _coreRpcService?.trackAdEvent(
      campaignId: campaignId,
      eventType: 'click',
    );
  }

  Future<void> trackBannerImpression(String campaignId) async {
    await _coreRpcService?.trackAdEvent(
      campaignId: campaignId,
      eventType: 'impression',
    );
  }

  Future<void> _completeSignIn(AuthAccountState nextAccount) async {
    _account = nextAccount;
    final uid = nextAccount.userId;
    if (uid != null) {
      await _repository!.linkAndMergeGuestIntoAccount(uid, now: _clock());
    }
    await _loadLocalState();
    unawaited(_syncRemoteSessionState());
  }

  Future<void> _runAccountTransition(Future<void> Function() action) async {
    _isBusy = true;
    notifyListeners();
    try {
      await action();
    } finally {
      _isBusy = false;
      notifyListeners();
    }
  }

  List<BadgeProgress> evaluatedBadges() {
    final statsMap = <SudokuDifficulty, DifficultyStatsSnapshot>{
      for (final s in _stats)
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
      for (final b in _badges) b.badgeKey: b.unlockedAt,
    };

    final daysPerMonth = <String, Set<int>>{};
    for (final d in _dailyCompletions) {
      final parsed = DateTime.tryParse(d.challengeDate);
      if (parsed == null) continue;
      final ym =
          '${parsed.year}-${parsed.month.toString().padLeft(2, '0')}';
      daysPerMonth.putIfAbsent(ym, () => <int>{}).add(parsed.day);
    }
    var completedMonths = 0;
    for (final entry in daysPerMonth.entries) {
      final parts = entry.key.split('-');
      final daysInMonth =
          DateTime(int.parse(parts[0]), int.parse(parts[1]) + 1, 0).day;
      if (entry.value.length >= daysInMonth) completedMonths++;
    }

    return progressionEngine
        .evaluateBadges(
          PlayerProgressSnapshot(
            statsByDifficulty: statsMap,
            loginStreak: _profile?.loginStreak ?? 0,
            completedMonthlyTrophyCount: completedMonths,
            existingBadges: existingMap,
          ),
          now: _clock(),
        )
        .badges;
  }

  @override
  void dispose() {
    if (_ownsDb) {
      unawaited(_db?.close());
    }
    super.dispose();
  }
}
