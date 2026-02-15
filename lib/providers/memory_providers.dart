import 'package:flutter/material.dart';
import 'package:syncly_together/models/memory.dart';
import 'package:syncly_together/services/memory_service.dart';

class MemoryProvider with ChangeNotifier {
  Map<String, List<Memory>> _memoriesByMonth = {};
  List<Memory> _memoriesOfActiveMonth = [];

  bool _isLoading = false;

  bool get isLoading => _isLoading;
  List<Memory> get memoriesOfActiveMonth => _memoriesOfActiveMonth;
  Map<String, List<Memory>> get memoriesByMonth => _memoriesByMonth;
  

  Future<void> loadMemories(int month, int year) async {
    // Implementar a lógica para carregar memórias
    final key = "$year-$month";
    
    _isLoading = true;
    notifyListeners();

    try {
      List<Memory> fetched = await MemoryService().fetchMemories(month, year);
      _memoriesByMonth[key] = fetched;

      print('_memoriesByMonth: $_memoriesByMonth');
    } catch (e) {
      debugPrint("Erro no Provider: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}