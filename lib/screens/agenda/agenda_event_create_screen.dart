import 'package:flutter/material.dart';

class AgendaEventCreateScreen extends StatelessWidget {
  static const routeName = '/agenda/event/create';
  const AgendaEventCreateScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Criar Evento')),
      body: const Center(child: Text('Formulário de criação do evento aqui')),
    );
  }
}
