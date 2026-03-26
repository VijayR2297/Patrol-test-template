import 'dart:async';

import 'package:patrol/patrol.dart';

import '../config/test_config.dart';
import 'logger.dart';

/// Smart waiting utilities for common test scenarios.
class Waits {
  Waits._();

  /// Wait for a UI element to be visible
  static Future<void> forElement(
    PatrolIntegrationTester $,
    Finder finder, {
    Duration? timeout,
    String? description,
  }) async {
    final effectiveTimeout = timeout ?? TestConfig.getTimeout(TimeoutType.ui);
    final desc = description ?? 'Element to appear';

    Logger.debug('Waiting for: $desc');
    await $.pumpUntilVisible(finder, timeout: effectiveTimeout);
  }

  /// Wait for an element to disappear
  static Future<void> forElementToDisappear(
    PatrolIntegrationTester $,
    Finder finder, {
    Duration? timeout,
    String? description,
  }) async {
    final effectiveTimeout = timeout ?? TestConfig.getTimeout(TimeoutType.ui);
    final desc = description ?? 'Element to disappear';

    Logger.debug('Waiting for: $desc');
    await $.pumpUntilNotVisible(finder, timeout: effectiveTimeout);
  }

  /// Wait for a network request to complete (generic duration wait)
  static Future<void> forNetwork({
    Duration? timeout,
  }) async {
    final effectiveTimeout = timeout ?? TestConfig.getTimeout(TimeoutType.network);
    Logger.debug('Waiting for network response...');
    await Future.delayed(effectiveTimeout);
  }

  /// Wait for an animation to complete
  static Future<void> forAnimation({
    Duration? timeout,
  }) async {
    final effectiveTimeout = timeout ?? TestConfig.getTimeout(TimeoutType.animation);
    Logger.debug('Waiting for animation...');
    await Future.delayed(effectiveTimeout);
  }

  /// Wait for page to load completely
  static Future<void> forPageLoad(
    PatrolIntegrationTester $, {
    Duration? timeout,
  }) async {
    final effectiveTimeout = timeout ?? TestConfig.getTimeout(TimeoutType.pageLoad);
    Logger.debug('Waiting for page load...');
    await $.tester.pumpAndSettle(timeout: effectiveTimeout);
  }

  /// Custom wait with condition (polling)
  static Future<void> untilCondition(
    PatrolIntegrationTester $,
    bool Function() condition, {
    Duration timeout = const Duration(seconds: 10),
    Duration interval = const Duration(milliseconds: 100),
    String? description,
  }) async {
    final desc = description ?? 'Condition to be true';
    final stopwatch = Stopwatch()..start();

    while (!condition()) {
      if (stopwatch.elapsed > timeout) {
        throw TimeoutException('Timeout waiting for: $desc');
      }
      await $.tester.pump(interval);
      await Future.delayed(interval);
    }

    Logger.debug('Condition met: $desc');
  }
}
