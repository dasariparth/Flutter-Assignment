import 'package:flutter/material.dart';

class Task31 extends StatelessWidget {
  Task31({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Stack Card FAB')),
      body: Center(
        child: Container(
          width: 300,
          height: 200,
          child: Stack(
            children: [
              Card(
                elevation: 4,
                child: Container(
                  padding: EdgeInsets.all(16),
                  width: double.infinity,
                  height: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Card Title', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      SizedBox(height: 10),
                      Text('This is a card with a FAB positioned using Stack and Positioned.'),
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: 10,
                right: 10,
                child: FloatingActionButton(
                  mini: true,
                  onPressed: () {},
                  child: Icon(Icons.add),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
