// event_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/event.dart';

class EventService {
  final String _baseUrl = 'http://localhost:4000';
  final String _token = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MSwiZW1haWwiOiJwYWlAdGVzdGUuY29tIiwiaWF0IjoxNzYyMTA2NzE3LCJleHAiOjE3NjI3MTE1MTd9.GJVgHBJM6Dm3BWhPeMqVLa-5epMFVhkshsmGK5DplrQ'; // **SUBSTITUA PELO SEU TOKEN**

  Future<List<Evento>> fetchEvents() async {
    final response = await http.get(
      Uri.parse('$_baseUrl/events'),
      headers: {
        'Authorization': 'Bearer $_token', // Padrão comum para tokens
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