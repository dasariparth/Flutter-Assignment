import 'package:flutter/material.dart';

class Task7 extends StatelessWidget {
  Task7({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Image Grid')),
      body: GridView.builder(
        padding: EdgeInsets.all(8),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: 20,
        itemBuilder: (context, index) {
          return Image.network(
            'https://picsum.photos/200?random=$index',
            fit: BoxFit.cover,
          );
        },
      ),
    );
  }
}
