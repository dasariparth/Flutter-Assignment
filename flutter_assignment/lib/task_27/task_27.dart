import 'package:flutter/material.dart';

class Task27 extends StatelessWidget {
  Task27({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Custom List Style')),
      body: ListView.separated(
        itemCount: 15,
        separatorBuilder: (context, index) => Divider(),
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(child: Text('${index + 1}')),
            title: Text('List Item Title ${index + 1}'),
            subtitle: Text('Small description of the item'),
            trailing: IconButton(
              icon: Icon(Icons.delete, color: Colors.red),
              onPressed: () {},
            ),
          );
        },
      ),
    );
  }
}
