// event_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/event.dart';
import 'auth_service.dart';
import 'package:syncly_together/core/network/api_endpoints.dart';

class EventService {
  Future<List<Evento>> fetchEvents(int month, int year) async {
    final response = await ApiEndpoints.listEvents(month, year);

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

  Future<bool> createEvent(Evento evento) async {
    final response = await ApiEndpoints.createEvent(evento.toJson());

    if (response.statusCode != 201) {
      throw Exception('Falha ao criar evento. Status: ${response.statusCode}');
    }

    return true;
  }
}