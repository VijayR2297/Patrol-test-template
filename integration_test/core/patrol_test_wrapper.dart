import 'package:flutter_test/flutter_test.dart';
import 'package:patrol/patrol.dart';

import '../config/test_config.dart';
import 'test_metadata.dart';

typedef PatrolFrameworkBody = Future<void> Function(PatrolIntegrationTester $);

/// Standard entrypoint for Patrol tests in this framework.
class PatrolTestWrapper {
  const PatrolTestWrapper._();

  /// Applies shared metadata, logging, timeout, and failure handling.
  static void run({
    required TestMetadata metadata,
    required PatrolFrameworkBody body,
    Duration? timeout,
  }) {
    patrolTest(
      metadata.displayName,
      ($) async {
        if (TestConfig.enableDetailedLogs) {
          // ignore: avoid_print
          print('Running Test: ${metadata.displayName}');
        }

        try {
          await body($);
        } catch (_) {
          try {
            // Capture the state of the app without hiding the real failure.
            await $.takeScreenshot('${metadata.id}_failure');
          } catch (_) {
            // Keep the original test failure as the main signal.
          }
          rethrow;
        }
      },
      timeout: timeout ?? TestConfig.getTimeout(TimeoutType.pageLoad),
    );
  }
}
