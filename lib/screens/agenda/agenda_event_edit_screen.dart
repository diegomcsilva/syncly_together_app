import 'package:flutter/material.dart';

class AgendaEventEditScreen extends StatelessWidget {
  static const routeName = '/agenda/event/edit';
  const AgendaEventEditScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Editar Evento')),
      body: const Center(child: Text('Formulário de edição do evento aqui')),
    );
  }
}
