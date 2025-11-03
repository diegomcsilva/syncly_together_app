// lib/screens/home/home_screen.dart

import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  static const routeName = '/home';
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Syncly Together')),
      body: Center(child: Text('Tela inicial - resumo da família e próximas atividades')),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: 'Agenda'),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Diário'),
        ],
        onTap: (i) {
          if (i == 1) Navigator.pushNamed(context, '/calendar');
          if (i == 2) Navigator.pushNamed(context, '/diary');
        },
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(child: Text('Família')),
            ListTile(title: const Text('Famílias'), onTap: () => Navigator.pushNamed(context, '/family')),
            ListTile(title: const Text('Configurações'), onTap: () {}),
          ],
        ),
      ),
    );
  }
}