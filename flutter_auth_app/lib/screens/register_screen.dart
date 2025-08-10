// lib/screens/register_screen.dart
import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class RegisterScreen extends StatefulWidget {
  @override State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _username = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _password2 = TextEditingController();
  final AuthService _auth = AuthService();
  bool _loading = false;

  void _submit() async {
    setState(()=>_loading=true);
    final res = await _auth.register(_username.text.trim(), _email.text.trim(), _password.text, _password2.text);
    setState(()=>_loading=false);
    if (res['statusCode'] == 201) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Registered — please login')));
      Navigator.pushReplacementNamed(context, '/');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: ${res['body']}')));
    }
  }

  @override Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Register')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(children: [
          TextField(controller: _username, decoration: InputDecoration(labelText: 'Username')),
          TextField(controller: _email, decoration: InputDecoration(labelText: 'Email')),
          TextField(controller: _password, decoration: InputDecoration(labelText: 'Password'), obscureText: true),
          TextField(controller: _password2, decoration: InputDecoration(labelText: 'Confirm Password'), obscureText: true),
          SizedBox(height: 20),
          _loading ? CircularProgressIndicator() : ElevatedButton(onPressed: _submit, child: Text('Register')),
          TextButton(onPressed: () => Navigator.pushReplacementNamed(context, '/'), child: Text('Back to login')),
        ]),
      ),
    );
  }
}
