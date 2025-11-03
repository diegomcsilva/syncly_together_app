// lib/screens/family/family_screen.dart

import 'package:flutter/material.dart';

class FamilyScreen extends StatelessWidget {
  static const routeName = '/family';
  const FamilyScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Núcleo Familiar')),
      body: Center(child: Text('Lista de membros, convite por email, permissões')),
    );
  }
}