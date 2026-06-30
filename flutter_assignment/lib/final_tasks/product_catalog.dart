import 'package:flutter/material.dart';

class FinalProductCatalog extends StatelessWidget {
  FinalProductCatalog({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Product Catalog')),
      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              contentPadding: EdgeInsets.all(10),
              leading: Image.network('https://picsum.photos/100?random=$index', width: 60, height: 60, fit: BoxFit.cover),
              title: Text('Premium Item $index', style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('This is a high-quality product for you.'),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('\$${(index + 1) * 25}', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                  Icon(Icons.add_shopping_cart, size: 20),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
