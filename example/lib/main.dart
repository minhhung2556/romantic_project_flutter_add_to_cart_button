import 'package:flutter_add_to_cart_button/flutter_add_to_cart_button.dart';
import 'package:material_ui/material_ui.dart';

void main() => runApp(const ExampleApp());

class ExampleApp extends StatelessWidget {
  const ExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Add To Cart Button',
      home: ExamplePage(),
    );
  }
}

class ExamplePage extends StatefulWidget {
  const ExamplePage({super.key});

  @override
  State<ExamplePage> createState() => _ExamplePageState();
}

class _ExamplePageState extends State<ExamplePage> {
  AddToCartButtonStateId _stateId = AddToCartButtonStateId.idle;

  void _onPressed(AddToCartButtonStateId id) {
    if (id == AddToCartButtonStateId.idle) {
      setState(() => _stateId = AddToCartButtonStateId.loading);
      Future.delayed(const Duration(seconds: 3), () {
        if (mounted) setState(() => _stateId = AddToCartButtonStateId.done);
      });
    } else if (id == AddToCartButtonStateId.done) {
      setState(() => _stateId = AddToCartButtonStateId.idle);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Add To Cart')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: AddToCartButton(
          trolley: Image.asset(
            'assets/ic_cart.png',
            width: 24,
            height: 24,
            color: Colors.white,
          ),
          text: const Text(
            'Add to cart',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: Colors.white),
            maxLines: 1,
            overflow: TextOverflow.fade,
          ),
          check: const SizedBox(
            width: 48,
            height: 48,
            child: Icon(Icons.check, color: Colors.white, size: 24),
          ),
          borderRadius: BorderRadius.circular(24),
          backgroundColor: Colors.deepOrangeAccent,
          onPressed: _onPressed,
          stateId: _stateId,
        ),
      ),
    );
  }
}
