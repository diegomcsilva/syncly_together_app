import 'package:flutter/material.dart';
import 'package:syncly_together/models/event.dart';
import 'package:syncly_together/services/event_service.dart';
import '../services/api_service.dart';

class EventProvider with ChangeNotifier {
  // O seu mapa global de eventos
  Map<String, List<Evento>> _eventsByMonth = {};
  List<Evento> _eventsOfActiveMonth = [];

  // Inicialize o focusedDate para evitar o erro de 'late initialization'
  DateTime _focusedDate = DateTime.now();
  bool _isLoading = false;

 // Getters Públicos
  Map<String, List<Evento>> get eventsByMonth => _eventsByMonth;
  List<Evento> get eventsOfActiveMonth => _eventsOfActiveMonth;
  DateTime get focusedDate => _focusedDate;
  bool get isLoading => _isLoading;
  List<Evento> get eventsOfSelectedDay {
    // Filtra a lista do mês ativo para pegar apenas o dia selecionado
    return _eventsOfActiveMonth.where((evento) {
      return evento.date.day == _focusedDate.day &&
            evento.date.month == _focusedDate.month &&
            evento.date.year == _focusedDate.year;
    }).toList();
  }

  // 1. Método para trocar o mês focado (Navegação entre meses)
  void setFocusedDate(DateTime date) {
    _focusedDate = date;
    _updateActiveMonthEvents(); // Atualiza a lista local baseada no cache
    notifyListeners();
  }

  // 2. Método interno para atualizar a lista ativa baseada no cache atual
  void _updateActiveMonthEvents() {
    final key = "${_focusedDate.year}-${_focusedDate.month}";
    _eventsOfActiveMonth = _eventsByMonth[key] ?? [];
  }

  // 3. Função para carregar dados
  Future<void> loadEvents(int month, int year) async {
    final key = "$year-$month";
    
    // Se já temos, apenas garantimos que a UI saiba qual é o ativo
    if (_eventsByMonth.containsKey(key)) {
      _updateActiveMonthEvents();
      notifyListeners();
      return;
    }

    _isLoading = true;
    notifyListeners();

    try {
      List<Evento> fetched = await EventService().fetchEvents(month, year);
      _eventsByMonth[key] = fetched;

      print('_eventsByMonth: $_eventsByMonth');
      print('key: $key');
      
      // Se os dados carregados forem do mês que o usuário está olhando agora
      if (_focusedDate.month == month && _focusedDate.year == year) {
        _eventsOfActiveMonth = fetched;
      }

      print('Eventos do mês ativo: $_eventsOfActiveMonth');
    } catch (e) {
      debugPrint("Erro no Provider: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Método para limpar cache se necessário (ex: Logout)
  void clearEvents() {
    _eventsByMonth.clear();
    _eventsOfActiveMonth = [];
    _focusedDate = DateTime.now();
    notifyListeners();
  }
}