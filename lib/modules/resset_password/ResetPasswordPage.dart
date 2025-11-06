import 'package:flutter/material.dart';

class ResetPasswordPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Reset Password"),
      ),
      body: Center(
        child: Text(
          "Here you will reset your password",
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
