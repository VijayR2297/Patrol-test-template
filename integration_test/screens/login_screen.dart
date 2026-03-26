import 'package:patrol/patrol.dart';

/// Generic login screen abstraction that wraps common login interactions.
///
/// The selectors are injected so the template stays reusable across projects
/// with different widget keys, labels, or finder strategies.
class LoginScreen {
  const LoginScreen({
    required this.$,
    required this.usernameField,
    required this.passwordField,
    required this.loginButton,
    this.successIndicator,
    this.errorIndicator,
  });

// NOTE:
// Using dynamic for selectors to keep the template flexible across projects.
// In real project implementations, this can be replaced with Finder or project's approach for stronger type safety.
  final PatrolIntegrationTester $;
  final dynamic usernameField;
  final dynamic passwordField;
  final dynamic loginButton;
  final dynamic successIndicator;
  final dynamic errorIndicator;

  /// Enters the username into the configured username field.
  Future<void> enterUsername(String value) async {
    await $.waitUntilVisible(usernameField);
    await $.enterText(usernameField, value);
  }

  /// Enters the password into the configured password field.
  Future<void> enterPassword(String value) async {
    await $.waitUntilVisible(passwordField);
    await $.enterText(passwordField, value);
  }

  /// Taps the configured login button.
  Future<void> tapLogin() async {
    await $.waitUntilVisible(loginButton);
    await $.tap(loginButton);
  }

  /// Waits until the post-login success indicator is visible.
  Future<void> waitForLoginSuccess() async {
    if (successIndicator == null) {
      throw StateError(
        'successIndicator must be provided to verify login success.',
      );
    }

    await $.waitUntilVisible(successIndicator);
  }

  /// Waits until the login error indicator is visible.
  Future<void> waitForLoginError() async {
    if (errorIndicator == null) {
      throw StateError(
        'errorIndicator must be provided to verify login error.',
      );
    }

    await $.waitUntilVisible(errorIndicator);
  }
}
