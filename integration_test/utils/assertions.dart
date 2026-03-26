import 'package:flutter_test/flutter_test.dart';
import 'package:patrol/patrol.dart';

import 'logger.dart';

/// Custom assertion utilities for test validation.
class CustomAssertions {
  CustomAssertions._();

  /// Assert that an element exists
  static void elementExists(
    PatrolIntegrationTester $,
    Finder finder, {
    String? message,
  }) {
    final description = message ?? 'Element should exist';
    try {
      expect(finder, findsOneWidget, reason: description);
      Logger.info('✓ $description');
    } catch (e) {
      Logger.error('✗ $description', e);
      rethrow;
    }
  }

  /// Assert that an element does NOT exist
  static void elementNotExists(
    PatrolIntegrationTester $,
    Finder finder, {
    String? message,
  }) {
    final description = message ?? 'Element should not exist';
    try {
      expect(finder, findsNothing, reason: description);
      Logger.info('✓ $description');
    } catch (e) {
      Logger.error('✗ $description', e);
      rethrow;
    }
  }

  /// Assert text content
  static void textExists(
    PatrolIntegrationTester $,
    String text, {
    String? message,
  }) {
    final description = message ?? 'Text "$text" should exist';
    try {
      expect(find.text(text), findsOneWidget, reason: description);
      Logger.info('✓ $description');
    } catch (e) {
      Logger.error('✗ $description', e);
      rethrow;
    }
  }

  /// Assert text content NOT present
  static void textNotExists(
    PatrolIntegrationTester $,
    String text, {
    String? message,
  }) {
    final description = message ?? 'Text "$text" should not exist';
    try {
      expect(find.text(text), findsNothing, reason: description);
      Logger.info('✓ $description');
    } catch (e) {
      Logger.error('✗ $description', e);
      rethrow;
    }
  }

  /// Assert widget visibility
  static void isVisible(
    PatrolIntegrationTester $,
    Finder finder, {
    String? message,
  }) {
    final description = message ?? 'Element should be visible';
    try {
      expect(finder, findsOneWidget, reason: description);
      Logger.info('✓ $description');
    } catch (e) {
      Logger.error('✗ $description', e);
      rethrow;
    }
  }

  /// Assert custom condition
  static void condition(
    bool condition, {
    String message = 'Custom condition should be true',
  }) {
    try {
      expect(condition, isTrue, reason: message);
      Logger.info('✓ $message');
    } catch (e) {
      Logger.error('✗ $message', e);
      rethrow;
    }
  }
}
