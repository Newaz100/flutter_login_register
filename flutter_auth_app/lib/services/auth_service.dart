// lib/services/auth_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthService {
  // Choose one:
  // Android emulator: 'http://10.0.2.2:8000'
  // Web (chrome):   'http://localhost:8000'
  // Real device:    'http://<your-pc-ip>:8000'  (runserver 0.0.0.0:8000)
  final String baseUrl = 'http://10.0.2.2:8000';

  final storage = FlutterSecureStorage();

  Future<Map<String, dynamic>> register(String username, String email, String password, String password2) async {
    final url = Uri.parse('$baseUrl/api/register/');
    final resp = await http.post(url,
      headers: {'Content-Type':'application/json'},
      body: jsonEncode({'username': username, 'email': email, 'password': password, 'password2': password2}),
    );
    return {'statusCode': resp.statusCode, 'body': resp.body};
  }

  Future<bool> login(String username, String password) async {
    final url = Uri.parse('$baseUrl/api/token/');
    final resp = await http.post(url,
      headers: {'Content-Type':'application/json'},
      body: jsonEncode({'username': username, 'password': password}),
    );
    if (resp.statusCode == 200) {
      final data = jsonDecode(resp.body);
      await storage.write(key: 'access', value: data['access']);
      await storage.write(key: 'refresh', value: data['refresh']);
      return true;
    }
    return false;
  }

  Future<Map<String, dynamic>?> getUser() async {
    final access = await storage.read(key: 'access');
    if (access == null) return null;
    final url = Uri.parse('$baseUrl/api/user/');
    final resp = await http.get(url, headers: {'Authorization':'Bearer $access'});
    if (resp.statusCode == 200) return jsonDecode(resp.body);
    return null;
  }

  Future<void> logout() async {
    await storage.delete(key: 'access');
    await storage.delete(key: 'refresh');
  }
}
