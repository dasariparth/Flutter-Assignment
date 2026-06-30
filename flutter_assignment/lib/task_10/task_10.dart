import 'package:flutter/material.dart';

class Task10 extends StatefulWidget {
  Task10({super.key});

  @override
  State<Task10> createState() => _Task10State();
}

class _Task10State extends State<Task10> {
  int _cartItemCount = 0;

  void _addToCart() {
    setState(() {
      _cartItemCount++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Shopping Cart'),
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(icon: Icon(Icons.shopping_cart), onPressed: null),
              Positioned(
                right: 8,
                top: 8,
                child: CircleAvatar(
                  radius: 10,
                  backgroundColor: Colors.red,
                  child: Text('$_cartItemCount', style: TextStyle(fontSize: 12, color: Colors.white)),
                ),
              ),
            ],
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Icon(Icons.shopping_bag),
            title: Text('Product $index'),
            trailing: ElevatedButton(
              onPressed: _addToCart,
              child: Text('Add to Cart'),
            ),
          );
        },
      ),
    );
  }
}
