// lib/services/api_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:syncly_together/services/auth_service.dart';
// Importe seu AuthService aqui

class ApiService {
  final String baseUrl;
  final AuthService _authService = AuthService(); // Instância para pegar o token

  ApiService({required this.baseUrl});

  Future<http.Response> post(String path, Map<String, dynamic>? body) async {
    final url = Uri.parse('$baseUrl$path');
    
    // Carrega o token antes da request
    await _authService.loadToken();
    final String? token = _authService.token;

    // Monta os headers dinamicamente
    final Map<String, String> headers = {
      'Content-Type': 'application/json',
    };

    // Se houver token, adiciona o Authorization
    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }

    return http.post(
      url, 
      body: body != null ? jsonEncode(body) : null,
      headers: headers
    );
  }

  Future<http.Response> get(String path) async {
    final url = Uri.parse('$baseUrl$path');
    
    // Carrega o token antes da request
    await _authService.loadToken();
    final String? token = _authService.token;

    // Monta os headers dinamicamente
    final Map<String, String> headers = {
      'Content-Type': 'application/json',
    };

    // Se houver token, adiciona o Authorization
    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }

    return http.get(
      url,
      headers: headers,
    );
  }
}