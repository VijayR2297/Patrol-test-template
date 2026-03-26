/// Supported runtime environments for the test framework.
enum Environment {
  development,
  staging,
  production,
}

/// Centralized environment values resolved from `--dart-define`.
class EnvConfig {
  EnvConfig._();

  /// Base URL used by tests or supporting API helpers.
  static const String baseUrl = String.fromEnvironment(
    'BASE_URL',
    defaultValue: 'https://api.staging.example.com',
  );

  /// Shared API timeout for non-UI helpers that make backend calls.
  static const Duration apiTimeout = Duration(
    seconds: int.fromEnvironment('API_TIMEOUT_SECONDS', defaultValue: 30),
  );

  static const String _environmentString = String.fromEnvironment(
    'ENVIRONMENT',
    defaultValue: 'staging',
  );

  static const bool isDebugMode = bool.fromEnvironment(
    'DEBUG_MODE',
    defaultValue: true,
  );

  /// Resolves the current environment safely, defaulting to staging.
  static Environment get environment {
    return Environment.values.firstWhere(
      (env) => env.name == _environmentString.toLowerCase(),
      orElse: () => Environment.staging,
    );
  }

  static bool get isDebug => isDebugMode;

  static bool get isProduction => environment == Environment.production;

  static bool get isStaging => environment == Environment.staging;

  static bool get isDevelopment => environment == Environment.development;

  /// Uppercase label useful for logs and reports.
  static String get environmentName => environment.name.toUpperCase();
}
