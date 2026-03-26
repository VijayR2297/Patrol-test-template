import 'package:patrol/patrol.dart';

typedef FlowStep = Future<void> Function();

/// Minimal helper for composing ordered reusable steps into one flow.
class CommonFlows {
  const CommonFlows._();

  /// Runs steps in sequence to model a reusable multi-step journey.
  static Future<void> execute({
    required PatrolIntegrationTester $,
    required List<FlowStep> steps,
  }) async {
    for (final step in steps) {
      await step();
    }
  }
}
