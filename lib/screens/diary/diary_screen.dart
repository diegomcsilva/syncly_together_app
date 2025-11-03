
// lib/screens/diary/diary_screen.dart

import 'package:flutter/material.dart';

import 'card.dart';

class DiaryScreen extends StatelessWidget {
  static const routeName = '/diary';
  const DiaryScreen({Key? key}) : super(key: key);

  // Função auxiliar para BottomNavigationBar (usado em outras telas)
  BottomNavigationBar _buildBottomNavigationBar(BuildContext context) {
    // Índice '2' é o Diário
    const int currentIndex = 2;
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      selectedItemColor: Theme.of(context).primaryColor, // Cor principal (azul)
      unselectedItemColor: Colors.grey,
      currentIndex: currentIndex,
      onTap: (index) {
        // Lógica de navegação entre telas
      },
      items: const <BottomNavigationBarItem>[
        BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Início'),
        BottomNavigationBarItem(icon: Icon(Icons.calendar_today_outlined), label: 'Agenda'),
        BottomNavigationBarItem(icon: Icon(Icons.book_outlined), label: 'Diário'),
        BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Perfil'),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Diário de Leo',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        itemCount: diarioItens.length,
        itemBuilder: (context, index) {
          final item = diarioItens[index];
          final bool isLast = index == diarioItens.length - 1;
          
          // Verifica se o cabeçalho do mês deve ser mostrado
          bool showHeader = index == 0;
          if (index > 0 && diarioItens[index - 1].mesAno != item.mesAno) {
            showHeader = true;
          }

          return DiarioTimelineItem(
            item: item,
            showMonthHeader: showHeader,
            isLast: isLast,
          );
        },
      ),
      bottomNavigationBar: _buildBottomNavigationBar(context),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.orange.shade600,
        child: const Icon(Icons.add, color: Colors.white, size: 30),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}