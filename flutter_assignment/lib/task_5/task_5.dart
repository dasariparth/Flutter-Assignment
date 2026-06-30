import 'package:flutter/material.dart';

class Task5 extends StatelessWidget {
  Task5({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Row Layout')),
      body: Row(
        children: [
          Expanded(
            child: Container(color: Colors.red, height: 100),
          ),
          Expanded(
            flex: 2,
            child: Container(color: Colors.green, height: 100),
          ),
          Expanded(
            child: Container(color: Colors.blue, height: 100),
          ),
        ],
      ),
    );
  }
}
