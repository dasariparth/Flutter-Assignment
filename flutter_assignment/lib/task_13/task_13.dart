import 'package:flutter/material.dart';

class Task13 extends StatefulWidget {
  Task13({super.key});

  @override
  State<Task13> createState() => _Task13State();
}

class _Task13State extends State<Task13> {
  String _imageUrl = 'https://picsum.photos/400/300';

  void _changeImage() {
    setState(() {
      _imageUrl = 'https://picsum.photos/400/300?random=${DateTime.now().millisecondsSinceEpoch}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Change Image')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(_imageUrl, height: 300, width: 400, fit: BoxFit.cover),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _changeImage,
              child: Text('Change Image Source'),
            ),
          ],
        ),
      ),
    );
  }
}
