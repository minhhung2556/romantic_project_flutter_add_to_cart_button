# Romantic Project - Flutter Add To Cart Button

An animated "Add to cart" button for eCommerce apps. A trolley rides along a dashed street while the item is being added, then the button turns into a check mark.

![Demo](./demo.gif)

## Features

- **Three states:** `idle`, `loading` and `done`, controlled by your app through `AddToCartButtonStateId`.
- **Animated trolley:** a trolley runs along a moving dashed street line during the `loading` state.
- **Bring your own widgets:** the trolley, the label and the check mark are any widgets you pass in.
- **Customizable:** colors, corner radius, animation duration and street line.

## Usage samples

The [example](https://pub.dev/packages/flutter_add_to_cart_button/example) shows the basic flow. The samples below cover options that the example does not show.

**Make the animation longer and change the street line**

```dart
AddToCartButton(
  trolley: const Icon(Icons.shopping_cart, color: Colors.white),
  text: const Text('Add to cart', style: TextStyle(color: Colors.white)),
  check: const Icon(Icons.check, color: Colors.white),
  duration: const Duration(seconds: 5),
  streetLineHeight: 3,
  streetLineDashWidth: 8,
  trolleyLeftMargin: 20,
  stateId: stateId,
  onPressed: (id) {},
)
```

**Drive the state from a real request**

```dart
onPressed: (id) async {
  if (id == AddToCartButtonStateId.idle) {
    setState(() => stateId = AddToCartButtonStateId.loading);
    await addItemToCart(); // your own API call
    setState(() => stateId = AddToCartButtonStateId.done);
  } else if (id == AddToCartButtonStateId.done) {
    setState(() => stateId = AddToCartButtonStateId.idle);
  }
},
```

## Customization

`AddToCartButton`

| Parameter | Type | Default | Description |
|---|---|---|---|
| `trolley` | `Widget` | required | The icon on the left side that runs along the street during the `loading` state. |
| `text` | `Widget` | required | The label in the center. It disappears during the `loading` state. |
| `check` | `Widget` | required | The widget shown in the `done` state. |
| `onPressed` | `Function(AddToCartButtonStateId id)` | required | Called with the current state when the button is pressed. Only the `idle` and `done` states report presses. |
| `stateId` | `AddToCartButtonStateId` | `idle` | The current state. Your app controls it. |
| `duration` | `Duration` | `3000 ms` | The duration of the animation from `loading` to `done`. |
| `borderRadius` | `BorderRadius?` | `null` | Corner radius of the button. `null` uses a radius of 24. |
| `backgroundColor` | `Color?` | `null` | Background color. `null` uses the theme color of the button. |
| `streetLineHeight` | `double` | `2` | Thickness of the street line. |
| `streetLineDashWidth` | `double` | `12` | Width of each dash of the street line. |
| `trolleyLeftMargin` | `double` | `12` | Space between the left edge of the button and the trolley. |

`AddToCartButtonStateId`

| Value | Description |
|---|---|
| `idle` | The normal button with the trolley on the left and the text in the center. |
| `loading` | The trolley runs along the street while the item is being added. |
| `done` | A circular button with the check widget. |

## Development environment

```
Flutter 3.50.1 (channel stable), Dart 3.14.0
```

Requires Flutter >= 3.47.0. This package uses [`material_ui`](https://pub.dev/packages/material_ui) instead of `package:flutter/material.dart`. If your app still imports `package:flutter/material.dart`, see the [migration guide](https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui).
