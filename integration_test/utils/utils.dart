import 'dart:async';
import 'dart:math';

import 'logger.dart';

/// General-purpose utility functions for the test framework.
class Utils {
  Utils._();

  static final Random _random = Random();

  /// Generate a unique test ID with timestamp
  static String generateTestId(String prefix) {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    return '${prefix}_$timestamp';
  }

  /// Generate random string (useful for test data)
  static String randomString({int length = 10}) {
    const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
    final random = StringBuffer();
    for (int i = 0; i < length; i++) {
      random.write(chars[_random.nextInt(chars.length)]);
    }
    return random.toString();
  }

  /// Generate random email for test accounts
  static String generateRandomEmail({String domain = 'test.com'}) {
    return 'test_${randomString(6)}@$domain';
  }

  /// Retry a function with exponential backoff
  static Future<T> retryWithBackoff<T>(
    Future<T> Function() function, {
    int maxAttempts = 3,
    Duration initialDelay = const Duration(milliseconds: 100),
  }) async {
    int attempt = 1;
    Duration delay = initialDelay;

    while (true) {
      try {
        Logger.debug('Attempt $attempt/$maxAttempts');
        return await function();
      } catch (e) {
        if (attempt >= maxAttempts) {
          Logger.error('Max attempts reached', e);
          rethrow;
        }

        Logger.warn('Attempt $attempt failed, retrying after ${delay.inMilliseconds}ms');
        await Future.delayed(delay);
        delay = Duration(milliseconds: delay.inMilliseconds * 2);
        attempt++;
      }
    }
  }

  /// Measure execution time of a function
  static Future<T> measureTime<T>(
    String label,
    Future<T> Function() function,
  ) async {
    final stopwatch = Stopwatch()..start();
    try {
      final result = await function();
      stopwatch.stop();
      Logger.info('$label completed in ${stopwatch.elapsedMilliseconds}ms');
      return result;
    } catch (e) {
      stopwatch.stop();
      Logger.error('$label failed after ${stopwatch.elapsedMilliseconds}ms', e);
      rethrow;
    }
  }
}
