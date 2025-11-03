import 'package:flutter/material.dart';

class DiarioItem {
  final String mesAno;
  final String dataCompleta;
  final String titulo;
  final String descricao;
  final String imageUrl; // URL ou asset path

  DiarioItem({
    required this.mesAno,
    required this.dataCompleta,
    required this.titulo,
    required this.descricao,
    required this.imageUrl,
  });
}

// Dados de exemplo (Mock Data)
final List<DiarioItem> diarioItens = [
  DiarioItem(
    mesAno: 'Novembro de 2023',
    dataCompleta: '28 de Novembro de 2023',
    titulo: 'Construindo torres e castelos!',
    descricao:
        'Hoje passamos a tarde toda montando legos. A imaginação do Leo voou longe!',
    imageUrl: 'assets/lego_image.png', // Substitua pelo seu asset
  ),
  DiarioItem(
    mesAno: 'Novembro de 2023',
    dataCompleta: '15 de Novembro de 2023',
    titulo: 'Primeiros passinhos no parque!',
    descricao:
        'Uma tarde inesquecível de muitas quedas e risadas. Que orgulho!',
    imageUrl: 'assets/park_image.png', // Substitua pelo seu asset
  ),
  DiarioItem(
    mesAno: 'Outubro de 2023',
    dataCompleta: '20 de Outubro de 2023',
    titulo: 'Dia de pintura!',
    descricao:
        'Descobrindo novas cores e texturas. Mais tinta no chão do que no papel!',
    imageUrl: 'assets/painting_image.png', // Substitua pelo seu asset
  ),
];