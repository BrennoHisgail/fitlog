/// Chaves do Supabase, lidas de `env.json` na hora de compilar:
///   flutter run --dart-define-from-file=env.json
///
/// O arquivo `env.json` fica fora do git; use `env.example.json` como modelo.
abstract final class Env {
  static const supabaseUrl = String.fromEnvironment('SUPABASE_URL');
  static const supabasePublishableKey = String.fromEnvironment(
    'SUPABASE_PUBLISHABLE_KEY',
  );

  static bool get supabaseConfigurado =>
      supabaseUrl.isNotEmpty && supabasePublishableKey.isNotEmpty;
}
