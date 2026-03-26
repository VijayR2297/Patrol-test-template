import '../config/env_config.dart';

/// Centralized logging utility for test framework.
class Logger {
  Logger._();

  static const String _prefix = '[PATROL]';

  /// Log informational messages
  static void info(String message) {
    if (EnvConfig.isDebug) {
      // ignore: avoid_print
      print('$_prefix [INFO] $message');
    }
  }

  /// Log warning messages
  static void warn(String message) {
    if (EnvConfig.isDebug) {
      // ignore: avoid_print
      print('$_prefix [WARN] $message');
    }
  }

  /// Log error messages
  static void error(String message, [dynamic error, StackTrace? stackTrace]) {
    // ignore: avoid_print
    print('$_prefix [ERROR] $message');
    if (error != null) {
      // ignore: avoid_print
      print('$_prefix [ERROR] Error: $error');
    }
    if (stackTrace != null && EnvConfig.isDebug) {
      // ignore: avoid_print
      print('$_prefix [ERROR] StackTrace: $stackTrace');
    }
  }

  /// Log debug messages (only in debug mode)
  static void debug(String message) {
    if (EnvConfig.isDebug) {
      // ignore: avoid_print
      print('$_prefix [DEBUG] $message');
    }
  }

  /// Log test start
  static void testStart(String testName) {
    info('Starting test: $testName');
  }

  /// Log test completion
  static void testEnd(String testName) {
    info('Completed test: $testName');
  }
}
