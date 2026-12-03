import 'package:flutter_add_to_cart_button/flutter_add_to_cart_button.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget _buildButton({
  AddToCartButtonStateId stateId = AddToCartButtonStateId.idle,
  required void Function(AddToCartButtonStateId) onPressed,
}) {
  return MaterialApp(
    home: Scaffold(
      body: Center(
        child: AddToCartButton(
          trolley: const Icon(Icons.shopping_cart),
          text: const Text('Add to cart'),
          check: const Icon(Icons.check),
          stateId: stateId,
          onPressed: onPressed,
        ),
      ),
    ),
  );
}

/// The trolley schedules a short `Future.delayed` when it is created, so the
/// tests let it fire before the widget tree is disposed.
Future<void> _flushTrolleyTimer(WidgetTester tester) =>
    tester.pump(const Duration(milliseconds: 20));

void main() {
  testWidgets('shows the text in the idle state', (tester) async {
    await tester.pumpWidget(_buildButton(onPressed: (_) {}));
    await _flushTrolleyTimer(tester);

    expect(find.text('Add to cart'), findsOneWidget);
    expect(find.byIcon(Icons.check), findsNothing);
  });

  testWidgets('reports the current state id when pressed', (tester) async {
    AddToCartButtonStateId? pressed;
    await tester.pumpWidget(_buildButton(onPressed: (id) => pressed = id));
    await _flushTrolleyTimer(tester);

    await tester.tap(find.byType(ElevatedButton));
    await tester.pump();

    expect(pressed, AddToCartButtonStateId.idle);
  });

  testWidgets('shows the check icon in the done state', (tester) async {
    await tester.pumpWidget(_buildButton(onPressed: (_) {}));
    await _flushTrolleyTimer(tester);
    await tester.pumpWidget(
      _buildButton(
        stateId: AddToCartButtonStateId.done,
        onPressed: (_) {},
      ),
    );
    await tester.pumpAndSettle(const Duration(seconds: 5));

    expect(find.byIcon(Icons.check), findsOneWidget);
  });
}
