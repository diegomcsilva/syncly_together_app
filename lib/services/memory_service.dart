import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:syncly_together/core/network/api_endpoints.dart';
import 'package:syncly_together/models/memory.dart';

class MemoryService {
  Future<List<Memory>> fetchMemories(int month, int year) async {
    final response = await ApiEndpoints.listMemories(month, year);

    if(response.statusCode == 200) {
      final List<dynamic> jsonList = jsonDecode(response.body);
      
      return jsonList.map((json) => Memory.fromJson(json)).toList();

    } else {
      throw Exception('Falha ao carregar memórias. Status: ${response.statusCode}');
    }
  }
}