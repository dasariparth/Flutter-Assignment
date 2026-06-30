import 'package:flutter/material.dart';

class Task34 extends StatefulWidget {
  Task34({super.key});

  @override
  State<Task34> createState() => _Task34State();
}

class _Task34State extends State<Task34> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Animated Container')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: Duration(milliseconds: 500),
              width: _isExpanded ? 300 : 100,
              height: _isExpanded ? 200 : 100,
              color: _isExpanded ? Colors.orange : Colors.blue,
              alignment: Alignment.center,
              child: Text(
                _isExpanded ? 'Expanded!' : 'Small',
                style: TextStyle(color: Colors.white),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => setState(() => _isExpanded = !_isExpanded),
              child: Text('Toggle Size'),
            ),
          ],
        ),
      ),
    );
  }
}
