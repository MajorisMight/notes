import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:notes/Services/auth.dart';
import 'register_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // String _errorMessage = '';
  // bool _isloggedin = false;

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  Future<void> signInwithEmailAndPassword() async {
    try {
      await AuthService().signIn(
        _emailController.text,
        _passwordController.text,
      );
      
    } on FirebaseAuthException catch (e) {
      if(!mounted) return;
      showError(e.message ?? 'Registration failed');
    }
  }

void showError(String message) {
  ScaffoldMessenger.of(context).clearSnackBars();
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      backgroundColor: Colors.red,
    ),
  );
}

  Future<void> registerwithEmailAndPassword() async {
    try {
      await AuthService().register(
        _emailController.text,
        _passwordController.text,
      );
      
    } on FirebaseAuthException catch (e) {
      if(!mounted) return;
      showError(e.message ?? 'Registration failed');
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Builder(
        builder: (context) {
          return Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              // mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: _emailController,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 10),
                TextField(
                  
                  controller: _passwordController,
                  decoration: const InputDecoration(
                    labelText: 'Password',
                    border: OutlineInputBorder(),

                  ),
                  obscureText: true,
                ),
                SizedBox(height: 20),
                SizedBox(
                  width: 200,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_emailController.text.isEmpty ||
                          _passwordController.text.isEmpty) {
                        
                          showError('Please enter both email and password.');
                        
                        return;
                      }
                      signInwithEmailAndPassword();
                    },
                    child: const Text('Login'),
                  ),
                ),
                SizedBox(height: 10),
                Divider(),
                SizedBox(height: 10),
                Text('New user? Register below'),
                SizedBox(height: 10),
                Container(
                  width: 200,
                  height: 50,
                  child: FilledButton(
                    onPressed: () {
                      
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const RegisterPage(),
                        ),
                      );
                    },
                    child: const Text('Register'),
                  ),
                ),
                // if (_errorMessage.isNotEmpty)
                //   Text(
                //     _errorMessage,
                //     style: const TextStyle(color: Colors.red),
                //   ),
                // if (_isloggedin)
                // const Text(
                //   'Successfully logged in!',
                //   style: TextStyle(color: Colors.green),
                // ),
              ],
            ),
          );
        }
      ),
    );
  }
}
