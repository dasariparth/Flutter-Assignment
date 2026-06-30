import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ThemeProvider with ChangeNotifier {
  bool _isDark = false;
  bool get isDark => _isDark;
  void toggleTheme() {
    _isDark = !_isDark;
    notifyListeners();
  }
}

class Task39 extends StatelessWidget {
  Task39({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: Consumer<ThemeProvider>(
        builder: (context, theme, child) => MaterialApp(
          theme: theme.isDark ? ThemeData.dark() : ThemeData.light(),
          home: Scaffold(
            appBar: AppBar(title: Text('Theme Switcher')),
            body: Center(
              child: SwitchListTile(
                title: Text('Dark Mode'),
                value: theme.isDark,
                onChanged: (_) => theme.toggleTheme(),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
