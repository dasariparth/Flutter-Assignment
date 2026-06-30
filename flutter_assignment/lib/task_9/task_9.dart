import 'package:flutter/material.dart';

class Task9 extends StatelessWidget {
  Task9({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Calculator UI')),
      body: Column(
        children: [
          Container(
            alignment: Alignment.centerRight,
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 24),
            child: Text('0', style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold)),
          ),
          Divider(),
          Expanded(
            child: ListView(
              children: [
                _buildRow(['7', '8', '9', '/']),
                _buildRow(['4', '5', '6', 'x']),
                _buildRow(['1', '2', '3', '-']),
                _buildRow(['C', '0', '=', '+']),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRow(List<String> labels) {
    return Row(
      children: labels.map((label) => Expanded(
        child: Padding(
          padding: EdgeInsets.all(4.0),
          child: ElevatedButton(
            onPressed: () {},
            child: Text(label, style: TextStyle(fontSize: 20)),
          ),
        ),
      )).toList(),
    );
  }
}
