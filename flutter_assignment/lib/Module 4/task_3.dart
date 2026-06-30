import 'package:flutter/material.dart';

class Module4Task3 extends StatefulWidget {
  const Module4Task3({super.key});

  @override
  State<Module4Task3> createState() => _Module4Task3State();
}

class _Module4Task3State extends State<Module4Task3> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = [
    Center(child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [Icon(Icons.home, size: 100, color: Colors.blue), Text('Home Page', style: TextStyle(fontSize: 24))],
    )),
    Center(child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [Icon(Icons.person, size: 100, color: Colors.green), Text('Profile Page', style: TextStyle(fontSize: 24))],
    )),
    Center(child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [Icon(Icons.settings, size: 100, color: Colors.orange), Text('Settings Page', style: TextStyle(fontSize: 24))],
    )),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bottom Navigation App')),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blue,
        onTap: _onItemTapped,
      ),
    );
  }
}
