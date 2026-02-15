
// lib/screens/diary/diary_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:syncly_together/providers/memory_providers.dart';

import 'card.dart';

class MemoryBody extends StatefulWidget {
  const MemoryBody({Key? key});

  @override
  State<MemoryBody> createState() => _MemoryBodyState();
}

class _MemoryBodyState extends State<MemoryBody> {
  @override
  void initState() {
    super.initState();
   // DISPARA O CARREGAMENTO INICIAL
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final now = DateTime.now();
      context.read<MemoryProvider>().loadMemories(now.month, now.year);
    });
  }

  @override
  Widget build(BuildContext context) {
    final memoryProvider = context.watch<MemoryProvider>();
    
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const SizedBox(height: 20),
            _buildMemoryList(memoryProvider),
          ],
        ),
      ),
    );
  }

  Widget _buildMemoryList(MemoryProvider memoryProvider) {
    final memories = memoryProvider.memoriesOfActiveMonth;

    print('memories: $memories');

    if (memoryProvider.isLoading) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: CircularProgressIndicator(),
        ),
      );
    }

    // if (memoryProvider.isEmpty) {
    //   return const Center(
    //     child: Padding(
    //       padding: EdgeInsets.all(16.0),
    //       child: Text(
    //         "Nenhuma memória encontrada para este dia.",
    //         style: TextStyle(fontSize: 16, color: Colors.grey),
    //       ),
    //     ),
    //   );
    // }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(), 
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      itemCount: memories.length,
      itemBuilder: (context, index) {
        final item = memories[index];
        final bool isLast = index == memories.length - 1;
        
        // Verifica se o cabeçalho do mês deve ser mostrado
        bool showHeader = index == 0;
        if (index > 0 && memories[index - 1].data != item.data) {
          showHeader = true;
        }
        String mesAno = "${item.data.month}/${item.data.year}";

        DiarioItem itemFormated = DiarioItem(
          mesAno: "${item.data.month}/${item.data.year}",
          dataCompleta: mesAno,
          titulo: item.titulo,
          descricao: item.descricao,
          imageUrl: '',
        ); 

        return DiarioTimelineItem(
          item: itemFormated,
          showMonthHeader: showHeader,
          isLast: isLast,
        );
      },
    );
  }
}