import 'package:flutter/material.dart';

class Task30 extends StatelessWidget {
  Task30({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Positioned Profile')),
      body: Column(
        children: [
          Container(
            height: 200,
            width: double.infinity,
            color: Colors.blue,
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Positioned(
                  bottom: -50,
                  child: CircleAvatar(
                    radius: 60,
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: 55,
                      backgroundImage: NetworkImage('https://picsum.photos/200'),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 60),
          Text('John Wick', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          Text('Retired Assassin', style: TextStyle(fontSize: 16, color: Colors.grey)),
        ],
      ),
    );
  }
}
