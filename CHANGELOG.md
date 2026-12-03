## [2.0.0] - 04/12/2026

* **Breaking Changes**:
  * Requires Flutter 3.47.0 or newer and Dart 3.13.0 or newer.
  * Migrated from `package:flutter/material.dart` to the standalone [`material_ui`](https://pub.dev/packages/material_ui) package, following the [official migration guide](https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui). Apps must depend on `material_ui` (it is pulled in transitively).
* **Improvements**:
  * Verified with Flutter 3.50.1 (Dart 3.14.0).
  * `flutter analyze` reports no issues.
* **Tests**:
  * Added widget tests for `AddToCartButton`.
* **Example**:
  * Migrated to `material_ui`.

## [1.2.0] - 18/12/2024

* Upgrade Flutter version.
* Fix: [Trolley icon isn't showing](https://github.com/minhhung2556/romantic_project_flutter_add_to_cart_button/issues/1)

## [1.1.0] - 25/05/2022

* Migrate to flutter 3.0.1.

## [1.0.0+1] - 25/06/2021

* Fix demo gif.

## [1.0.0] - 16/06/2021

* First release version.
