import 'package:flutter/material.dart';
// Importar os novos componentes
import '../../models/event.dart';
import '../../services/event_service.dart';
import 'agenda_components.dart';
// Importar o modelo de dados, se estiver em outro arquivo
// import 'data.dart';

class AgendaFamiliarScreen extends StatefulWidget {
  static const String routeName = '/agenda_familiar';
  const AgendaFamiliarScreen({super.key});

  @override
  State<AgendaFamiliarScreen> createState() => _AgendaFamiliarScreenState();
}

class _AgendaFamiliarScreenState extends State<AgendaFamiliarScreen> {
  int _selectedIndex = 0;
  bool isCalendarSelected = true;

// 1. Variável para armazenar o futuro dos eventos
  late Future<List<Evento>> _eventsFuture;
  // Lista para armazenar TODOS os eventos carregados da API
  List<Evento> _allEvents = []; 
  
  // Variável de estado para a data selecionada (inicia com o dia de hoje)
  DateTime _selectedDate = DateTime.now();

  // Modifica o initState para chamar e armazenar TODOS os eventos
  @override
  void initState() {
    super.initState();
    _eventsFuture = _fetchAndStoreEvents(); 
  }

  // Função que carrega e armazena a lista completa de eventos
  Future<List<Evento>> _fetchAndStoreEvents() async {
    final fetchedEvents = await EventService().fetchEvents();
    setState(() {
      _allEvents = fetchedEvents; // Armazena a lista completa no estado
    });
    return fetchedEvents;
  }

  // Função de callback para atualizar a data selecionada
  void _handleDateSelection(DateTime newDate) {
    setState(() {
      _selectedDate = newDate;
      // O setState fará com que o build seja chamado novamente, 
      // e a lista de eventos será filtrada.
    });
  }

  // NOVA LÓGICA: Filtrar os eventos para o dia selecionado
  List<Evento> _getEventsForSelectedDay() {
    return _allEvents.where((evento) {
      // Compara se o ano, mês e dia do evento são iguais aos da data selecionada
      final isSameDay = evento.data.year == _selectedDate.year &&
                        evento.data.month == _selectedDate.month &&
                        evento.data.day == _selectedDate.day;
      return isSameDay;
    }).toList();
  }
  
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const SizedBox(height: 10),

            // 1. Componente Segmented Control
            AgendaSegmentedControl(
              isCalendarSelected: isCalendarSelected,
              onSelectionChanged: (bool newSelection) {
                setState(() {
                  isCalendarSelected = newSelection;
                });
              },
            ),

            const SizedBox(height: 20),
            
            // 2. Componente de Visualização do Calendário
            // 1. Passar o estado da data e a função de callback para o Calendar
            AgendaCalendarView(
              selectedDate: _selectedDate,
              onDaySelected: _handleDateSelection,
            ),

            const SizedBox(height: 30),

            // 3. Componente Lista de Eventos
            // 2. Usar FutureBuilder para esperar o carregamento inicial de TUDO
            _buildEventList(),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
      floatingActionButton: _buildFloatingActionButton(),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.menu, color: Colors.grey),
        onPressed: () {},
      ),
      title: const Text(
        'Agenda Familiar',
        style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
      ),
      centerTitle: true,
      actions: <Widget>[
        IconButton(
          icon: const Icon(Icons.filter_list, color: Colors.grey),
          onPressed: () {},
        ),
      ],
    );
  }
  
  // O código da BottomNavigationBar e FAB permanece aqui
  Widget _buildBottomNavigationBar() {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      selectedItemColor: Colors.blue,
      unselectedItemColor: Colors.grey,
      showUnselectedLabels: true,
      currentIndex: _selectedIndex,
      onTap: _onItemTapped,
      items: const <BottomNavigationBarItem>[
        BottomNavigationBarItem(icon: Icon(Icons.calendar_today_outlined), label: 'Agenda'),
        BottomNavigationBarItem(icon: Icon(Icons.book_outlined), label: 'Diário'),
        BottomNavigationBarItem(icon: Icon(Icons.people_alt_outlined), label: 'Família'),
        BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Perfil'),
      ],
    );
  }

  Widget _buildFloatingActionButton() {
    return FloatingActionButton(
      onPressed: () {},
      backgroundColor: Colors.orange.shade600,
      child: const Icon(Icons.add, color: Colors.white, size: 30),
    );
  }

  // O FutureBuilder agora lida com o estado de carregamento e passa a lista FILTRADA
  Widget _buildEventList() {
    return FutureBuilder<List<Evento>>(
      future: _eventsFuture, // Espera que a lista completa (_allEvents) esteja pronta
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Erro ao carregar eventos: ${snapshot.error}'));
        } else if (snapshot.hasData) {
          // Os dados carregaram: AQUI chamamos a função de FILTRO!
          final filteredEvents = _getEventsForSelectedDay();
          
          if (filteredEvents.isEmpty) {
            final formattedDate = '${_selectedDate.day}/${_selectedDate.month}';
            return Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 20.0),
                child: Text('Nenhum evento agendado para $formattedDate.'),
              ),
            );
          }
          
          // Retorna a lista de eventos SOMENTE com os itens filtrados
          return AgendaEventList(eventos: filteredEvents);
        } else {
          return const Center(child: Text('Carregando...'));
        }
      },
    );
  }
}