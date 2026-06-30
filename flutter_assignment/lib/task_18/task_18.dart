import 'package:flutter/material.dart';

class Task18 extends StatefulWidget {
  Task18({super.key});

  @override
  State<Task18> createState() => _Task18State();
}

class _Task18State extends State<Task18> {
  String _category = 'General';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Feedback Form')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(decoration: InputDecoration(labelText: 'Name')),
            SizedBox(height: 10),
            TextField(decoration: InputDecoration(labelText: 'Comments'), maxLines: 3),
            SizedBox(height: 10),
            DropdownButton<String>(
              value: _category,
              isExpanded: true,
              items: ['General', 'Bug', 'Feature Request'].map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (newValue) {
                setState(() {
                  _category = newValue!;
                });
              },
            ),
            SizedBox(height: 20),
            ElevatedButton(onPressed: () {}, child: Text('Submit')),
          ],
        ),
      ),
    );
  }
}
