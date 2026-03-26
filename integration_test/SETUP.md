# Patrol Template Setup

This template is designed to be merged into an existing Flutter project and
then adapted to that app's selectors, routes, and test bootstrap.

## 1. Add Dependencies

Add Patrol and any required test dependencies to your project's `pubspec.yaml`.

Typical example:

```yaml
dev_dependencies:
  flutter_test:
    sdk: flutter
  patrol: ^latest
```

Use the Patrol version already approved for your project.

## 2. Merge Template Structure

Copy or merge the `integration_test/` folder into the root of your Flutter
project.

## 3. Align Selectors With The Real App

Update placeholder selectors in the screen objects and tests, for example:

- `login_username_field`
- `login_password_field`
- `login_submit_button`
- `home_screen_identifier`

If your project uses a stricter selector strategy, replace generic `dynamic`
selector fields with the appropriate typed approach during integration.

## 4. Review Environment Configuration

The template uses `--dart-define` driven configuration in:

- `config/env_config.dart`
- `config/test_config.dart`

Example values:

```bash
--dart-define=ENVIRONMENT=staging
--dart-define=BASE_URL=https://api.staging.example.com
--dart-define=DEBUG_MODE=true
--dart-define=MAX_RETRIES=3
--dart-define=ENABLE_DETAILED_LOGS=true
```

## 5. Review Test Data

The `data/` folder contains generic starter files:

- `users.json`
- `auth.json`
- `api_responses.json`

Replace these values with project-safe test data before using them in real
environments.

## 6. Wire App Bootstrap

The smoke test template includes a placeholder for app startup. Update it
based on how your app boots for Patrol tests.

## 7. Add New Screens, Flows, And Tests

Suggested pattern:

- `screens/` for screen-level selectors and actions
- `flows/` for reusable multi-screen journeys
- `tests/` for executable Patrol specs
- `utils/` for stable shared helpers only

## 8. Artifacts

If your project writes screenshots or logs to artifact directories, add the
appropriate ignore rules in the app's `.gitignore`.
