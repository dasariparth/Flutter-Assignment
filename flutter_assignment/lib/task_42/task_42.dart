import 'package:flutter/material.dart';

class Task42 extends StatelessWidget {
  Task42({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Custom Progress Bar')),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('70% Progress'),
              SizedBox(height: 10),
              ProgressBar(percentage: 0.7),
              SizedBox(height: 30),
              Text('30% Progress'),
              SizedBox(height: 10),
              ProgressBar(percentage: 0.3, color: Colors.orange),
            ],
          ),
        ),
      ),
    );
  }
}

class ProgressBar extends StatelessWidget {
  final double percentage; 
  final Color color;

  ProgressBar({super.key, required this.percentage, this.color = Colors.blue});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 20,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(10),
      ),
      child: FractionallySizedBox(
        alignment: Alignment.centerLeft,
        widthFactor: percentage,
        child: Container(
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}
