import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patrol/patrol.dart';

import '../core/patrol_test_wrapper.dart';
import '../core/test_metadata.dart';
import '../flows/login_flow.dart';
import '../screens/login_screen.dart';

/// Generic smoke test template for login.
///
/// Replace the placeholder widget keys and app bootstrap with real project
/// implementations after this template is merged into an actual Flutter app.
void main() {
  PatrolTestWrapper.run(
    metadata: const TestMetadata(
      id: 'SMOKE_LOGIN_001',
      title: 'User can log in with valid credentials',
      tags: <String>['smoke', 'login'],
      owner: 'qa',
    ),
    body: ($) async {
      // TODO(Integration): Launch the target app here if the project requires
      // explicit setup before interacting with the login screen.

      const username = 'test.user@example.com';
      const password = 'Password@123';

      final loginScreen = LoginScreen(
        $: $,
        usernameField: find.byKey(const Key('login_username_field')),
        passwordField: find.byKey(const Key('login_password_field')),
        loginButton: find.byKey(const Key('login_submit_button')),
        successIndicator: find.byKey(const Key('home_screen_identifier')),
      );

      await LoginFlow.login(
        username: username,
        password: password,
        enterUsername: loginScreen.enterUsername,
        enterPassword: loginScreen.enterPassword,
        tapLogin: loginScreen.tapLogin,
        verifyLoginSuccess: loginScreen.waitForLoginSuccess,
      );
    },
  );
}
