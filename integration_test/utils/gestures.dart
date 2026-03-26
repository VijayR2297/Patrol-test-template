import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patrol/patrol.dart';

import 'logger.dart';
import 'waits.dart';

/// User gesture and interaction utilities.
class Gestures {
  Gestures._();

  /// Tap an element
  static Future<void> tap(
    PatrolIntegrationTester $,
    Finder finder, {
    String? description,
  }) async {
    final desc = description ?? 'Tap element';
    Logger.debug(desc);

    await Waits.forElement($, finder, description: desc);
    await $.tap(finder);
  }

  /// Long press an element
  static Future<void> longPress(
    PatrolIntegrationTester $,
    Finder finder, {
    Duration duration = const Duration(milliseconds: 500),
    String? description,
  }) async {
    final desc = description ?? 'Long press element';
    Logger.debug(desc);

    await Waits.forElement($, finder, description: desc);
    await $.longPress(finder, duration: duration);
  }

  /// Double tap an element
  static Future<void> doubleTap(
    PatrolIntegrationTester $,
    Finder finder, {
    String? description,
  }) async {
    final desc = description ?? 'Double tap element';
    Logger.debug(desc);

    await Waits.forElement($, finder, description: desc);
    await $.doubleTap(finder);
  }

  /// Type text into a text field
  static Future<void> enterText(
    PatrolIntegrationTester $,
    Finder finder,
    String text, {
    String? description,
  }) async {
    final desc = description ?? 'Enter text: $text';
    Logger.debug(desc);

    await Waits.forElement($, finder, description: desc);
    await $.enterText(finder, text);
  }

  /// Clear text from a field
  static Future<void> clearText(
    PatrolIntegrationTester $,
    Finder finder, {
    String? description,
  }) async {
    final desc = description ?? 'Clear text field';
    Logger.debug(desc);

    await Waits.forElement($, finder, description: desc);
    await $.enterText(finder, '');
  }

  /// Scroll to an element
  static Future<void> scrollTo(
    PatrolIntegrationTester $,
    Finder finder, {
    Duration timeout = const Duration(seconds: 10),
    String? description,
  }) async {
    final desc = description ?? 'Scroll to element';
    Logger.debug(desc);

    await $.scrollUntilVisible(
      finder,
      delta: 100,
      settleBetweenScrolls: true,
      timeout: timeout,
    );
  }

  /// Scroll down
  static Future<void> scrollDown(
    PatrolIntegrationTester $, {
    int count = 1,
    String? description,
  }) async {
    final desc = description ?? 'Scroll down';
    Logger.debug(desc);

    for (int i = 0; i < count; i++) {
      await $.tester.drag(find.byType(Scrollable).first, const Offset(0, -300));
      await $.tester.pumpAndSettle();
    }
  }

  /// Scroll up
  static Future<void> scrollUp(
    PatrolIntegrationTester $, {
    int count = 1,
    String? description,
  }) async {
    final desc = description ?? 'Scroll up';
    Logger.debug(desc);

    for (int i = 0; i < count; i++) {
      await $.tester.drag(find.byType(Scrollable).first, const Offset(0, 300));
      await $.tester.pumpAndSettle();
    }
  }

  /// Swipe (left/right/up/down)
  static Future<void> swipe(
    PatrolIntegrationTester $,
    Finder finder, {
    required SwipeDirection direction,
    Duration duration = const Duration(milliseconds: 500),
    String? description,
  }) async {
    final desc = description ?? 'Swipe ${direction.name}';
    Logger.debug(desc);

    await Waits.forElement($, finder, description: desc);
    await $.swipe(
      finder,
      direction: direction,
      duration: duration,
    );
  }

  /// Wait and tap combination
  static Future<void> waitAndTap(
    PatrolIntegrationTester $,
    Finder finder, {
    Duration? timeout,
    String? description,
  }) async {
    final desc = description ?? 'Wait and tap element';
    await Waits.forElement($, finder, timeout: timeout, description: desc);
    await tap($, finder, description: desc);
  }
}
