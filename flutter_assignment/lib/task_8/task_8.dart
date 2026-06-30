import 'package:flutter/material.dart';

class Task8 extends StatelessWidget {
  Task8({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> names = ['Alice', 'Bob', 'Charlie', 'David', 'Eve'];

    return Scaffold(
      appBar: AppBar(title: Text('Name List')),
      body: ListView.builder(
        itemCount: names.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(names[index]),
            onTap: () {
              print('${names[index]} tapped');
            },
          );
        },
      ),
    );
  }
}
