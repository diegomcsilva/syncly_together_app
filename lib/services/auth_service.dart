// lib/services/auth_service.dart

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'api_service.dart';


class AuthService extends ChangeNotifier {
  // Placeholder para autenticação (JWT/OAuth)
  String? _token;
  static const _storage = FlutterSecureStorage();
  static const _tokenKey = 'auth_token';
  bool get isLoggedIn => _token != null;
  String? get token => _token;

  Future<bool> login(String email, String password) async {
    final api = ApiService(baseUrl: 'http://localhost:4000');
    final response = await api.post('/auth/login', {
      'email': email,
      'password': password,
    });
    if (response.statusCode == 200) {
      final Map<String, dynamic> data = response.body.isNotEmpty ? jsonDecode(response.body) : {};
      _token = data['token'] as String?;
      if (_token != null) {
        await _storage.write(key: _tokenKey, value: _token);
      }
      notifyListeners();
      return _token != null;
    }
    return false;
  }

  Future<void> logout() async {
    _token = null;
    await _storage.delete(key: _tokenKey);
    notifyListeners();
  }

  Future<void> loadToken() async {
    _token = await _storage.read(key: _tokenKey);
    notifyListeners();
  }
}
