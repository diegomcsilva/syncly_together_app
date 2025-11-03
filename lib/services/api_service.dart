// lib/services/api_service.dart

import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl;
  ApiService({required this.baseUrl});

  Future<http.Response> post(String path, Map<String, dynamic> body) async {
    final url = Uri.parse('\$baseUrl\$path');
    return http.post(url, body: jsonEncode(body), headers: {'Content-Type': 'application/json'});
  }
}