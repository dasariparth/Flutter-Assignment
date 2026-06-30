import 'package:flutter/material.dart';

class Task15 extends StatelessWidget {
  Task15({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Asset Images & BoxFit')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Text('BoxFit.cover'),
            Container(
              height: 200,
              width: double.infinity,
              color: Colors.grey[300],
              child: Image.asset('assets/sample.png', fit: BoxFit.cover, errorBuilder: (context, error, stackTrace) => Icon(Icons.error)),
            ),
            Divider(),
            Text('BoxFit.contain'),
            Container(
              height: 200,
              width: double.infinity,
              color: Colors.grey[300],
              child: Image.asset('assets/sample.png', fit: BoxFit.contain, errorBuilder: (context, error, stackTrace) => Icon(Icons.broken_image)),
            ),
            Divider(),
            Text('BoxFit.fill'),
            Container(
              height: 200,
              width: double.infinity,
              color: Colors.grey[300],
              child: Image.asset('assets/sample.png', fit: BoxFit.fill, errorBuilder: (context, error, stackTrace) => Icon(Icons.image)),
            ),
          ],
        ),
      ),
    );
  }
}
