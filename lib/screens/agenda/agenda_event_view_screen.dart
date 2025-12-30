import 'package:flutter/material.dart';

class AgendaEventViewScreen extends StatelessWidget {
  static const routeName = '/agenda/event/view';
  const AgendaEventViewScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Visualizar Evento')),
      body: const Center(child: Text('Detalhes do evento aqui')),
    );
  }
}
