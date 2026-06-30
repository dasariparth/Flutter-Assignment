import 'package:flutter/material.dart';

class Task35 extends StatefulWidget {
  Task35({super.key});

  @override
  State<Task35> createState() => _Task35State();
}

class _Task35State extends State<Task35> {
  bool _isPulsing = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Pulsing Button')),
      body: Center(
        child: TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 1.0, end: _isPulsing ? 1.2 : 1.0),
          duration: Duration(milliseconds: 500),
          onEnd: () => setState(() => _isPulsing = !_isPulsing),
          builder: (context, scale, child) {
            return Transform.scale(
              scale: scale,
              child: ElevatedButton(
                onPressed: () {},
                child: Text('Pulsing Button'),
              ),
            );
          },
        ),
      ),
    );
  }
}
