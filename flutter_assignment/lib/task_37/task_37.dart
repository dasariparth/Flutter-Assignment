import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CounterProvider with ChangeNotifier {
  int _count = 0;
  int get count => _count;
  void increment() {
    _count++;
    notifyListeners();
  }
}

class Task37 extends StatelessWidget {
  Task37({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CounterProvider(),
      child: Scaffold(
        appBar: AppBar(title: Text('Provider Counter')),
        body: Center(
          child: Consumer<CounterProvider>(
            builder: (context, counter, child) => Text(
              '${counter.count}',
              style: TextStyle(fontSize: 48),
            ),
          ),
        ),
        floatingActionButton: Consumer<CounterProvider>(
          builder: (context, counter, child) => FloatingActionButton(
            onPressed: counter.increment,
            child: Icon(Icons.add),
          ),
        ),
      ),
    );
  }
}
