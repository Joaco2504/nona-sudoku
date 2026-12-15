import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../config/supabase_env.dart';
import '../models/core_models.dart';
import 'core_rpc_service.dart';

/// Servicio de autenticación de Nona Sudoku.
///
/// Regla arquitectónica:
/// - Los invitados juegan 100% offline en Drift sin crear sesión anónima en `auth.users`.
/// - Solo se crea/inicia sesión en `auth.users` con correo/contraseña o Google.
class AuthService {
  AuthService({
    SupabaseClient? supabaseClient,
    this._coreRpcService,
    this._googleSignIn,
  })  : _supabase = supabaseClient;

  final SupabaseClient? _supabase;
  final CoreRpcService? _coreRpcService;
  final GoogleSignIn? _googleSignIn;
  bool _googleInitialized = false;

  AuthAccountState currentAccountState() {
    final user = _supabase?.auth.currentUser;
    if (user == null) {
      return const AuthAccountState.guest();
    }
    final providerStr = '${user.appMetadata['provider'] ?? ''}';
    final provider = providerStr == 'google'
        ? AuthProviderType.google
        : AuthProviderType.email;
    return AuthAccountState(
      provider: provider,
      userId: user.id,
      email: user.email,
    );
  }

  /// Registro explícito con correo y contraseña.
  Future<AuthAccountState> signUpWithEmail({
    required String email,
    required String password,
    String? displayName,
  }) async {
    final client = _requireSupabase();
    final response = await client.auth.signUp(
      email: email.trim(),
      password: password,
      data: displayName != null && displayName.trim().isNotEmpty
          ? <String, dynamic>{'full_name': displayName.trim()}
          : null,
    );

    final user = response.user ?? client.auth.currentUser;
    if (user == null) {
      throw StateError(
        'Registro pendiente de verificación de correo antes de iniciar sesión.',
      );
    }

    _coreRpcService?.resetThrottle();
    return AuthAccountState(
      provider: AuthProviderType.email,
      userId: user.id,
      email: user.email,
    );
  }

  /// Inicio de sesión con correo y contraseña.
  Future<AuthAccountState> signInWithEmail({
    required String email,
    required String password,
  }) async {
    final client = _requireSupabase();
    final response = await client.auth.signInWithPassword(
      email: email.trim(),
      password: password,
    );
    final user = response.user;
    if (user == null) {
      throw StateError('No se pudo obtener el usuario autenticado.');
    }
    _coreRpcService?.resetThrottle();
    return AuthAccountState(
      provider: AuthProviderType.email,
      userId: user.id,
      email: user.email,
    );
  }

  /// Inicio de sesión con Google usando `google_sign_in` v7 + `signInWithIdToken` de Supabase.
  Future<AuthAccountState> signInWithGoogle({
    String? webClientIdOverride,
  }) async {
    final client = _requireSupabase();
    final webClientId =
        (webClientIdOverride ?? SupabaseEnv.googleWebClientId).trim();
    if (webClientId.isEmpty) {
      throw StateError(
        'GOOGLE_WEB_CLIENT_ID no configurado en --dart-define.',
      );
    }

    final google = _googleSignIn ?? GoogleSignIn.instance;
    if (!_googleInitialized) {
      await google.initialize(serverClientId: webClientId);
      _googleInitialized = true;
    }

    final account = await google.authenticate();
    final idToken = account.authentication.idToken;
    if (idToken == null || idToken.isEmpty) {
      throw StateError('Google Sign-In no devolvió idToken válido.');
    }

    final authorization = await account.authorizationClient
        .authorizationForScopes(const <String>['email', 'profile']);

    final response = await client.auth.signInWithIdToken(
      provider: OAuthProvider.google,
      idToken: idToken,
      accessToken: authorization?.accessToken,
    );

    final user = response.user;
    if (user == null) {
      throw StateError('Supabase no devolvió sesión para Google Sign-In.');
    }

    _coreRpcService?.resetThrottle();
    return AuthAccountState(
      provider: AuthProviderType.google,
      userId: user.id,
      email: user.email,
    );
  }

  /// Cierra la sesión remota y vuelve limpiamente al scope local `'guest'`
  /// sin borrar ni mezclar datos guardados en Drift.
  Future<AuthAccountState> signOut() async {
    if (_supabase != null) {
      await _supabase.auth.signOut();
    }
    if (_googleInitialized) {
      final google = _googleSignIn ?? GoogleSignIn.instance;
      await google.signOut();
    }
    _coreRpcService?.resetThrottle();
    return const AuthAccountState.guest();
  }

  SupabaseClient _requireSupabase() {
    final client = _supabase;
    if (client == null) {
      throw StateError(
        'Supabase no está inicializado (faltan SUPABASE_URL y SUPABASE_ANON_KEY).',
      );
    }
    return client;
  }
}
