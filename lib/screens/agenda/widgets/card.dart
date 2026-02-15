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

// --- 3. Componente de Item da Linha do Tempo ---
class DiarioTimelineItem extends StatelessWidget {
  final DiarioItem item;
  final bool showMonthHeader;
  final bool isLast;

  const DiarioTimelineItem({
    super.key,
    required this.item,
    this.showMonthHeader = false,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    // Definimos a cor da linha e do ponto
    const Color timelineColor = Color(0xFFC4C4C4);
    const Color dotColor = Color(0xFF6495ED);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Cabeçalho Mês/Ano (visível apenas quando showMonthHeader é true)
        if (showMonthHeader)
          Padding(
            padding: const EdgeInsets.only(left: 60, bottom: 10, top: 20),
            child: Text(
              item.mesAno,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: Colors.black87,
              ),
            ),
          ),

        // Estrutura Principal: Linha do Tempo + Card
        IntrinsicHeight( // Garante que a Row pegue a altura do Card
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Linha do Tempo (Coluna 1)
              SizedBox(
                width: 60, // Espaço fixo para a linha e o ponto
                child: Column(
                  children: [
                    // Ponto
                    Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: dotColor,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                    // Linha Vertical
                    Expanded(
                      child: Container(
                        width: 2,
                        color: isLast ? Colors.transparent : timelineColor, // Linha desaparece no último item
                      ),
                    ),
                  ],
                ),
              ),

              // Card do Diário (Coluna 2)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 30.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Data Completa
                      Text(
                        item.dataCompleta,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 8),

                      // Card
                      Card(
                        elevation: 3,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15.0),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Imagem (Placeholder)
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(15.0)),
                              child: Image.asset(
                                item.imageUrl,
                                fit: BoxFit.cover,
                                width: double.infinity,
                                height: 150, // Altura da imagem
                                errorBuilder: (context, error, stackTrace) =>
                                    Container(
                                  height: 150,
                                  color: Colors.grey.shade200,
                                  child: const Center(child: Text("Imagem Indisponível")),
                                ),
                              ),
                            ),
                            
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Título
                                  Text(
                                    item.titulo,
                                    style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(height: 5),
                                  // Descrição
                                  Text(
                                    item.descricao,
                                    style: const TextStyle(
                                        fontSize: 14, color: Colors.grey),
                                  ),
                                  const SizedBox(height: 10),
                                  // Botão "Ver mais"
                                  GestureDetector(
                                    onTap: () {
                                      // Implementar navegação ou expandir
                                    },
                                    child: const Text(
                                      'Ver mais',
                                      style: TextStyle(
                                        color: Color(0xFF6495ED), // Cor azul
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}