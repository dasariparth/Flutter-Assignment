import 'package:flutter/material.dart';

class Task12 extends StatefulWidget {
  Task12({super.key});

  @override
  State<Task12> createState() => _Task12State();
}

class _Task12State extends State<Task12> {
  bool _isDark = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _isDark ? Colors.black87 : Colors.white,
      appBar: AppBar(title: Text('Toggle Background')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Switch to change color',
              style: TextStyle(color: _isDark ? Colors.white : Colors.black),
            ),
            Switch(
              value: _isDark,
              onChanged: (value) {
                setState(() {
                  _isDark = value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
