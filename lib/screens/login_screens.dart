import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/users_provider.dart';

class LoginScreen extends StatelessWidget {
  final TextEditingController _controller = TextEditingController();

  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(labelText: "Nama pengguna"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                if (_controller.text.isNotEmpty) {
                  await Provider.of<UserProvider>(context, listen: false)
                      .login(_controller.text);
                  Navigator.pushReplacementNamed(context, "/home");
                }
              },
              child: Text("Masuk"),
            ),
          ],
        ),
      ),
    );
  }
}