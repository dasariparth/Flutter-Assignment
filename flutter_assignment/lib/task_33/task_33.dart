import 'package:flutter/material.dart';

class Task33 extends StatelessWidget {
  Task33({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('FadeIn Image')),
      body: Center(
        child: FadeInImage.assetNetwork(
          placeholder: 'assets/sample.png', 
          image: 'https://picsum.photos/400/300?random=33',
          fadeInDuration: Duration(seconds: 2),
        ),
      ),
    );
  }
}
