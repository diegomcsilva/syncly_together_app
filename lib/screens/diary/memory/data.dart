import 'package:flutter/material.dart';

// Modelo de dados de exemplo para o item de Memória
class MemoriaDetalhes {
  final String titulo;
  final String descricao;
  final String imageUrl;
  final String data;
  final List<String> participantesFotos;
  final int fotosNaGaleria;

  MemoriaDetalhes({
    required this.titulo,
    required this.descricao,
    required this.imageUrl,
    required this.data,
    required this.participantesFotos,
    required this.fotosNaGaleria,
  });
}

// Dados de exemplo
final MemoriaDetalhes memoriaSofia = MemoriaDetalhes(
  titulo: 'Piquenique no parque',
  descricao:
      'Um dia ensolarado e feliz no parque da cidade. Sofia adorou correr na grama e brincar no balanço. Fizemos um piquenique delicioso com todas as suas comidinhas favoritas!',
  imageUrl: 'assets/sofia_park.png', // Substitua pelo seu asset
  data: '25 de Outubro de 2023',
  participantesFotos: [
    'assets/p1.png',
    'assets/p2.png',
    'assets/p3.png'
  ], // Fotos de perfil (usaremos placeholders)
  fotosNaGaleria: 5,
);