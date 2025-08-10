// lib/screens/login_screen.dart
import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class LoginScreen extends StatefulWidget {
  @override State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _username = TextEditingController();
  final _password = TextEditingController();
  final AuthService _auth = AuthService();
  bool _loading = false;

  void _submit() async {
    setState(()=>_loading=true);
    final ok = await _auth.login(_username.text.trim(), _password.text);
    setState(()=>_loading=false);
    if (ok) Navigator.pushReplacementNamed(context, '/home');
    else ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Login failed')));
  }

  @override Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(children: [
          TextField(controller: _username, decoration: InputDecoration(labelText: 'Email or Username')),
          TextField(controller: _password, decoration: InputDecoration(labelText: 'Password'), obscureText: true),
          SizedBox(height: 20),
          _loading ? CircularProgressIndicator() : ElevatedButton(onPressed: _submit, child: Text('Login')),
          TextButton(onPressed: () => Navigator.pushNamed(context, '/register'), child: Text('Create account')),
        ]),
      ),
    );
  }
}
