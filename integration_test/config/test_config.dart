/// Common timeout categories used across framework actions and assertions.
enum TimeoutType {
  ui,
  network,
  animation,
  pageLoad,
}

/// Centralized test framework defaults resolved at launch time.
class TestConfig {
  TestConfig._();

  /// Default timeouts by operation type to keep waits consistent across tests.
  static const Map<TimeoutType, Duration> timeouts = {
    TimeoutType.ui: Duration(seconds: 10),
    TimeoutType.network: Duration(seconds: 30),
    TimeoutType.animation: Duration(milliseconds: 500),
    TimeoutType.pageLoad: Duration(seconds: 15),
  };

  static const int maxRetries = int.fromEnvironment(
    'MAX_RETRIES',
    defaultValue: 3,
  );

  static const String screenshotPath =
      'integration_test/artifacts/screenshots';

  static const String logsPath = 'integration_test/artifacts/logs';

  static const bool enableDetailedLogs = bool.fromEnvironment(
    'ENABLE_DETAILED_LOGS',
    defaultValue: true,
  );

  /// Looks up the timeout for a given operation and falls back to UI timeout.
  static Duration getTimeout(TimeoutType type) {
    return timeouts[type] ?? timeouts[TimeoutType.ui]!;
  }
}
