/// Configuración de entorno leída exclusivamente mediante `--dart-define`.
/// No contiene secretos ni claves hardcodeadas; usar únicamente la clave pública anon.
abstract final class SupabaseEnv {
  static const String appId = 'sudoku';
  static const String sudokuSchema = 'sudoku';
  static const String coreSchema = 'core';
  static const String guestAccountScope = 'guest';

  static const String supabaseUrl = String.fromEnvironment('SUPABASE_URL');
  static const String supabaseAnonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
  );
  static const String googleWebClientId = String.fromEnvironment(
    'GOOGLE_WEB_CLIENT_ID',
  );

  static bool get isSupabaseConfigured =>
      supabaseUrl.trim().isNotEmpty && supabaseAnonKey.trim().isNotEmpty;

  static bool get isGoogleSignInConfigured =>
      googleWebClientId.trim().isNotEmpty;
}
