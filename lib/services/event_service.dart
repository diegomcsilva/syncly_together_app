// event_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/event.dart';
import 'auth_service.dart';

class EventService {
  final String _baseUrl = 'http://localhost:4000';

  Future<List<Evento>> fetchEvents() async {
    final authService = AuthService();
    await authService.loadToken();
    final token = authService.token;
    if (token == null) {
      throw Exception('Token de autenticação não encontrado. Faça login novamente.');
    }
    final response = await http.get(
      Uri.parse('$_baseUrl/events'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      // Decodifica a string JSON
      final List<dynamic> jsonList = jsonDecode(response.body);
      
      // Mapeia a lista de JSONs para a lista de objetos Evento
      return jsonList.map((json) => Evento.fromJson(json)).toList();
    } else {
      // Lança uma exceção se a requisição falhar
      throw Exception('Falha ao carregar eventos. Status: ${response.statusCode}');
    }
  }
}