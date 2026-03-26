/// Injected text-entry step so the flow stays app-agnostic.
typedef EnterTextStep = Future<void> Function(String value);
typedef StepAction = Future<void> Function();
typedef ValidateStep = Future<void> Function();

/// Reusable login journey composed from screen-specific actions.
class LoginFlow {
  const LoginFlow._();

  /// Executes a generic login sequence and optionally validates success.
  ///
  /// The flow stays independent of app-specific selectors by accepting
  /// injected screen actions instead of directly manipulating widgets.
  static Future<void> login({
    required String username,
    required String password,
    required EnterTextStep enterUsername,
    required EnterTextStep enterPassword,
    required StepAction tapLogin,
    ValidateStep? verifyLoginSuccess,
  }) async {
    await enterUsername(username);
    await enterPassword(password);
    await tapLogin();

    if (verifyLoginSuccess != null) {
      await verifyLoginSuccess();
    }
  }
}
