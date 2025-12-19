import 'package:flutter/material.dart';
import 'package:notes/pages/login_page.dart';
import 'package:notes/Services/auth.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:notes/pages/home_page.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: AuthService().authStateChanges,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasData) {
          return  MyHomePage();
        }

        return const LoginPage();
      },
    );
  }
}






