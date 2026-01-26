import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Importante!
import 'package:syncly_together/providers/event_provider.dart';
import 'agenda_components.dart';

class AgendaFamiliarScreen extends StatefulWidget {
  static const String routeName = '/agenda_familiar';
  const AgendaFamiliarScreen({super.key});

  @override
  State<AgendaFamiliarScreen> createState() => _AgendaFamiliarScreenState();
}

class _AgendaFamiliarScreenState extends State<AgendaFamiliarScreen> {
    int _selectedIndex = 0;
  @override
  void initState() {
    super.initState();
    // 1. Dispara o carregamento inicial assim que a tela abre
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final now = DateTime.now();
      context.read<EventProvider>().loadEvents(now.month, now.year);
    });
  }

  void _handleDateSelection(DateTime newDate) {
    final provider = context.read<EventProvider>();

    // 2. Se o usuário mudar o mês no calendário, carregamos os novos dados
    if(newDate.month != provider.focusedDate.month || newDate.year != provider.focusedDate.year) {
      provider.loadEvents(newDate.month, newDate.year);
    }

    // 3. Atualiza a data focada no Provider
    provider.setFocusedDate(newDate);
  }

  Widget _buildEventList() {
    // 4. "Watch" faz o widget reconstruir sempre que o Provider der notifyListeners()
    final eventProvider = context.watch<EventProvider>();
    final filteredEvents = eventProvider.eventsOfSelectedDay;
    final selectedDate = eventProvider.focusedDate;

    if(eventProvider.isLoading) {
      return const Center(child: Padding(
        padding: EdgeInsets.all(20.0),
        child: CircularProgressIndicator()
      ));
    }

    if(filteredEvents.isEmpty) {
      final formattedDate = '${selectedDate.day}/${selectedDate.month}';
      return Center(
        child: Padding(
          padding: const EdgeInsets.only(top: 20.0),
          child: Text('Nenhum evento para o dia $formattedDate')
        )
      );
    }

    return AgendaEventList(eventos: filteredEvents);
  }

  @override
  Widget build(BuildContext context) {
    // Pegamos a data do provider para o calendário saber o que marcar
    final focusedDate = context.watch<EventProvider>().focusedDate;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(), // Mantém seu AppBar atual
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const SizedBox(height: 20),
            
            // 5. Calendário agora usa o estado do Provider
            AgendaCalendarView(
              selectedDate: focusedDate,
              onDaySelected: _handleDateSelection,
            ),

            const SizedBox(height: 30),

            // 6. Lista de eventos simplificada
            _buildEventList(),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
      floatingActionButton: _buildFloatingActionButton(),
    );
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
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
}