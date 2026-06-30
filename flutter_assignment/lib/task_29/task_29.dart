import 'package:flutter/material.dart';

class Task29 extends StatelessWidget {
  Task29({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Stack Overlay')),
      body: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            Image.network('https://picsum.photos/400/300', fit: BoxFit.cover),
            Container(
              color: Colors.black.withOpacity(0.5),
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Text(
                'Overlay Text',
                style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
