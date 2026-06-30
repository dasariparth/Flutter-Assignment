import 'package:flutter/material.dart';

class Task28 extends StatelessWidget {
  Task28({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Horizontal Product List')),
      body: SizedBox(
        height: 250,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: 10,
          itemBuilder: (context, index) {
            return Container(
              width: 160,
              margin: EdgeInsets.all(8),
              child: Card(
                child: Column(
                  children: [
                    Image.network('https://picsum.photos/150/100?random=$index', fit: BoxFit.cover),
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Text('Product $index', style: TextStyle(fontWeight: FontWeight.bold)),
                          Text('\$99.00', style: TextStyle(color: Colors.green)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
