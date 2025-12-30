// --- Dados de Exemplo ---
// Estrutura para os eventos, facilitando a criação da lista
// class Evento {
//   final String titulo;
//   final String dataHora;
//   final String local;
//   final List<String> fotosParticipantes; // URLs ou paths de assets

//   Evento(this.titulo, this.dataHora, this.local, this.fotosParticipantes);
// }

import '../../models/event.dart';

final List<Evento> eventosMock = [
  Evento(
    id: 1,
    titulo: 'Reunião de Pais',
    data: DateTime.parse("2025-10-25"),
    descricao: 'Escola Primária',
    // ['assets/p1.png', 'assets/p2.png'],
  ),
  Evento(
    id: 2,
    titulo: 'Aniversário da Sofia',
    data: DateTime.parse("2025-10-25"),
    descricao: 'Parque da Cidade',
    // ['assets/p1.png', 'assets/p2.png', 'assets/p3.png'],
  ),
];
