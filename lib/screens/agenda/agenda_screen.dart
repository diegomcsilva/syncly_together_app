import 'package:flutter/material.dart';
import 'package:syncly_together/screens/agenda/widgets/agenda_body.dart';
import 'package:syncly_together/screens/agenda/widgets/memory_body.dart';

class AgendaFamiliarScreen extends StatefulWidget {
  static const String routeName = '/agenda_familiar';
  const AgendaFamiliarScreen({super.key});

  @override
  State<AgendaFamiliarScreen> createState() => _AgendaFamiliarScreenState();
}

class _AgendaFamiliarScreenState extends State<AgendaFamiliarScreen> {
  int _selectedIndex = 0;

  // As telas agora vêm de arquivos separados
  final List<Widget> _screens = [
    const AgendaBody(), 
    const MemoryBody(), // Importado de lib/screens/diario/diario_screen.dart
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: _screens[_selectedIndex],
      bottomNavigationBar: _buildBottomNavigationBar(),
      floatingActionButton: _buildFloatingActionButton(),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: Container(
        margin: const EdgeInsets.only(left: 16.0),
        child: Image.asset(
          'assets/images/logo_syncle_together.png', 
          width: 40, 
          height: 40,
          alignment: Alignment.center,
        ),
      ),
      title: const Text(
        'Agenda Familiar',
        style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
      ),
      centerTitle: true,
      // actions: <Widget>[
      //   IconButton(
      //     icon: const Icon(Icons.filter_list, color: Colors.grey),
      //     onPressed: () {},
      //   ),
      // ],
    );
  }

  void _onItemTapped(int index) {
  setState(() {
    _selectedIndex = index;
  });
}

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
        // BottomNavigationBarItem(icon: Icon(Icons.people_alt_outlined), label: 'Família'),
        // BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Perfil'),
      ],
    );
  }

  Widget _buildFloatingActionButton() {
    return FloatingActionButton(
      onPressed: _goToCreateEvent,
      backgroundColor: Colors.orange.shade600,
      child: const Icon(Icons.add, color: Colors.white, size: 30),
    );
  }

  void _goToCreateEvent() {
    Navigator.pushNamed(context, '/agenda/event/create');
  }
}

 
