import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'models/users_provider.dart';
import 'screens/login_screens.dart';
import 'screens/Home_screens.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => UserProvider()..loadUser(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        "/login": (_) => LoginScreen(),
        "/home": (_) => HomeScreen(),
      },
      home: userProvider.isLoggedIn ? HomeScreen() : LoginScreen(),
    );
  }
}