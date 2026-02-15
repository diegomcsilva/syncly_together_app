// lib/core/network/api_endpoints.dart
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:syncly_together/services/api_service.dart';
import 'package:http/http.dart' as http;

class ApiEndpoints {
  // Inicializa o serviço com a URL do dotenv
  static final api = ApiService(
    baseUrl: dotenv.env['API_URL'] ?? 'http://localhost:4000'
  );

  // Método de Login
  static Future<http.Response> login(String email, String password) async {
    return await api.post('/auth/login', {
      'email': email,
      'password': password,
    });
  }

  // Método de Eventos - Os headers são injetados automaticamente pelo ApiService
  static Future<http.Response> listEvents(int month, int year) async {
    return await api.get('/events?month=$month&year=$year');
  }

  // Método de Criação de Evento
  static Future<http.Response> createEvent([Map<String, dynamic>? body]) async {
    return await api.post('/events', body);
  }

  static Future<http.Response> listMemories(int month, int year) async {
    return await api.get('/memories?month=$month&year=$year');
  }
}