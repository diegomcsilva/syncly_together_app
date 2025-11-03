// lib/services/auth_service.dart

import 'package:flutter/material.dart';

class AuthService extends ChangeNotifier {
  // Placeholder para autenticação (JWT/OAuth)
  String? _token;
  bool get isLoggedIn => _token != null;

  Future<bool> login(String email, String password) async {
    // Simule chamada HTTP para backend
    await Future.delayed(const Duration(seconds: 1));
    _token = 'fake-token';
    notifyListeners();
    return true;
  }

  Future<void> logout() async {
    _token = null;
    notifyListeners();
  }
}
