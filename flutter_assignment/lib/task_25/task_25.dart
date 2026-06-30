import 'package:flutter/material.dart';

class Task25 extends StatefulWidget {
  Task25({super.key});

  @override
  State<Task25> createState() => _Task25State();
}

class _Task25State extends State<Task25> {
  final List<String> _tasks = List.generate(10, (i) => 'Task ${i + 1}');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Swipe to Dismiss')),
      body: ListView.builder(
        itemCount: _tasks.length,
        itemBuilder: (context, index) {
          final item = _tasks[index];
          return Dismissible(
            key: Key(item),
            onDismissed: (direction) {
              setState(() {
                _tasks.removeAt(index);
              });
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$item dismissed')));
            },
            background: Container(color: Colors.red, alignment: Alignment.centerRight, child: Icon(Icons.delete, color: Colors.white)),
            child: ListTile(title: Text(item)),
          );
        },
      ),
    );
  }
}
