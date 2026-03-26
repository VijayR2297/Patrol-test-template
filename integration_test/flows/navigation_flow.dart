import 'package:patrol/patrol.dart';

typedef NavigateStep = Future<void> Function();
typedef NavigationValidationStep = Future<void> Function();

/// Reusable wrapper for navigation that can be shared across features.
class NavigationFlow {
  const NavigationFlow._();

  /// Performs navigation and optionally verifies that the destination loaded.
  static Future<void> navigateTo({
    required PatrolIntegrationTester $,
    required NavigateStep performNavigation,
    NavigationValidationStep? verifyArrival,
  }) async {
    await performNavigation();

    if (verifyArrival != null) {
      await verifyArrival();
    }
  }
}
