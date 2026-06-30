import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartItem {
  final String name;
  final double price;
  CartItem(this.name, this.price);
}

class CartProvider with ChangeNotifier {
  final List<CartItem> _items = [];
  List<CartItem> get items => _items;
  double get total => _items.fold(0, (sum, item) => sum + item.price);

  void add(CartItem item) {
    _items.add(item);
    notifyListeners();
  }
}

class Task38 extends StatelessWidget {
  Task38({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CartProvider(),
      child: Scaffold(
        appBar: AppBar(
          title: Text('Shopping Cart'),
          actions: [
            Consumer<CartProvider>(
              builder: (context, cart, child) => Center(
                child: Padding(
                  padding: EdgeInsets.only(right: 16.0),
                  child: Text('Total: \$${cart.total.toStringAsFixed(2)}'),
                ),
              ),
            ),
          ],
        ),
        body: ListView.builder(
          itemCount: 5,
          itemBuilder: (context, index) {
            final item = CartItem('Item $index', (index + 1) * 10.0);
            return ListTile(
              title: Text(item.name),
              subtitle: Text('\$${item.price}'),
              trailing: Consumer<CartProvider>(
                builder: (context, cart, child) => ElevatedButton(
                  onPressed: () => cart.add(item),
                  child: Text('Add'),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
