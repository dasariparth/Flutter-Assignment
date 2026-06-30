import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AuthProvider with ChangeNotifier {
  bool _isLoggedIn = false;
  bool get isLoggedIn => _isLoggedIn;

  void login() {
    _isLoggedIn = true;
    notifyListeners();
  }

  void logout() {
    _isLoggedIn = false;
    notifyListeners();
  }
}

class Task40 extends StatelessWidget {
  Task40({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AuthProvider(),
      child: Consumer<AuthProvider>(
        builder: (context, auth, child) => Scaffold(
          appBar: AppBar(title: Text('Auth Flow')),
          body: Center(
            child: auth.isLoggedIn
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Welcome, User!', style: TextStyle(fontSize: 24)),
                      ElevatedButton(onPressed: auth.logout, child: Text('Logout')),
                    ],
                  )
                : ElevatedButton(onPressed: auth.login, child: Text('Login')),
          ),
        ),
      ),
    );
  }
}
