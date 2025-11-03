import 'package:flutter/material.dart';
import 'data.dart';

// --- 2. Tela de Detalhes da Memória ---
class MemoriaDetalhesScreen extends StatelessWidget {
  static const String routeName = '/diary/memory';
  // const MemoriaDetalhesScreen({super.key});

  // final MemoriaDetalhes memoria = memoriaSofia; // Usando dados de exemplo

  final MemoriaDetalhes memoria;
  const MemoriaDetalhesScreen({super.key, required this.memoria});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 100.0), // Padding extra para o FAB
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // Imagem Principal
            _buildMainImage(memoria.imageUrl),
            
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  // Título e Descrição
                  _buildTituloEDescricao(memoria.titulo, memoria.descricao),
                  
                  const Divider(height: 30, thickness: 0.5, color: Color(0xFFE0E0E0)),

                  // Data
                  _buildMetadadoItem(
                      label: 'Data',
                      content: Text(memoria.data, style: const TextStyle(fontWeight: FontWeight.bold))),
                  
                  const Divider(height: 30, thickness: 0.5, color: Color(0xFFE0E0E0)),

                  // Participantes
                  _buildMetadadoItem(
                    label: 'Participantes',
                    content: _buildParticipantes(memoria.participantesFotos),
                  ),
                  
                  const Divider(height: 30, thickness: 0.5, color: Color(0xFFE0E0E0)),

                  // Galeria
                  _buildMetadadoItem(
                    label: 'Galeria',
                    content: _buildGaleria(memoria.fotosNaGaleria),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      // Botões "Excluir" e "Editar" no rodapé
      bottomSheet: _buildBottomActions(),
    );
  }

  // --- Widgets Auxiliares ---

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.black),
        onPressed: () {},
      ),
      title: const Text(
        'Memória de Sofia',
        style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
      ),
      centerTitle: true,
      actions: <Widget>[
        IconButton(
          icon: const Icon(Icons.more_vert, color: Colors.black),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildMainImage(String imageUrl) {
    return AspectRatio(
      aspectRatio: 16 / 9, // Proporção da imagem (ajustar conforme necessário)
      child: Image.asset(
        imageUrl,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Container(
          color: Colors.grey.shade300,
          child: const Center(child: Text("Imagem Indisponível")),
        ),
      ),
    );
  }

  Widget _buildTituloEDescricao(String titulo, String descricao) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          titulo,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Text(
          descricao,
          style: const TextStyle(fontSize: 16, color: Colors.black87),
        ),
      ],
    );
  }

  Widget _buildMetadadoItem({required String label, required Widget content}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          label,
          style: const TextStyle(fontSize: 14, color: Colors.grey),
        ),
        const SizedBox(height: 8),
        content,
      ],
    );
  }

  Widget _buildParticipantes(List<String> fotos) {
    return Row(
      children: fotos.map((_) {
        // Simulação de CircleAvatar (usando Container para placeholder)
        return Padding(
          padding: const EdgeInsets.only(right: 8.0),
          child: Container(
            width: 35,
            height: 35,
            decoration: BoxDecoration(
              color: Colors.grey, // Cor de fundo para o placeholder
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white, width: 2),
              // Adicionaria BoxDecoration(image: DecorationImage(image: AssetImage(_), fit: BoxFit.cover))
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildGaleria(int count) {
    return Row(
      children: <Widget>[
        // Placeholder 1
        _buildGalleryThumbnail(isPlaceholder: true),
        const SizedBox(width: 10),
        // Placeholder 2
        _buildGalleryThumbnail(isPlaceholder: false, assetPath: 'assets/piquenique_peq.png'),
        const SizedBox(width: 10),
        // Botão +N
        _buildGalleryThumbnail(isCountButton: true, count: count),
      ],
    );
  }

  Widget _buildGalleryThumbnail({bool isPlaceholder = false, bool isCountButton = false, int count = 0, String? assetPath}) {
    return Container(
      width: 70,
      height: 70,
      decoration: BoxDecoration(
        color: isCountButton ? Colors.orange.shade300 : Colors.grey.shade300,
        borderRadius: BorderRadius.circular(10),
        image: isPlaceholder || isCountButton || assetPath == null ? null : DecorationImage(image: AssetImage(assetPath), fit: BoxFit.cover),
      ),
      child: Center(
        child: isCountButton
            ? Text(
                '+$count',
                style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18),
              )
            : isPlaceholder
                ? Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      gradient: const LinearGradient(
                        colors: [Color(0xFF81C784), Color(0xFF4CAF50)], // Gradiente verde de exemplo
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                  )
                : null, // Conteúdo vazio se for imagem real
      ),
    );
  }
  
  // Botões de Ação Fixos na Parte Inferior
  Widget _buildBottomActions() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 5,
            blurRadius: 7,
            offset: const Offset(0, -3), // Sombra para cima
          ),
        ],
      ),
      child: Row(
        children: <Widget>[
          // Botão Excluir
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.delete_outline, color: Colors.black87),
              label: const Text('Excluir', style: TextStyle(color: Colors.black87)),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.grey),
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          const SizedBox(width: 15),
          // Botão Editar
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.edit_outlined, color: Colors.white),
              label: const Text('Editar', style: TextStyle(color: Colors.white)),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFC7E2F8), // Cor azul claro da tela de login
                padding: const EdgeInsets.symmetric(vertical: 15),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}