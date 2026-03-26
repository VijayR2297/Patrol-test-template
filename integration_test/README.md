## Patrol Framework Root

This folder is the root of the Patrol test framework template.

It is structured to separate reusable framework code from actual test cases:

- `config/` holds environment and test configuration like runtime environment,
  timeouts, retries, and framework paths.
- `core/` holds base setup, wrappers, metadata, and shared framework
  primitives used by all tests.
- `data/` holds static test data and payloads such as users, auth payloads,
  and reusable mock/API response samples.
- `flows/` holds reusable business flows across screens like login,
  navigation, onboarding, and other repeated user journeys.
- `screens/` holds screen-level helpers or page objects like login, home,
  navigation menu, and other app screens.
- `tests/` holds executable Patrol test specs.
- `utils/` holds generic helpers used across the framework.

This template is intended to be merged into a real Flutter project, so the
folder name matches Flutter's expected `integration_test/` convention.
