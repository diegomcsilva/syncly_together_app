// event_model.dart

class Evento {
  final int id;
  final String titulo;
  final DateTime data;
  final String descricao;

  Evento({
    required this.id,
    required this.titulo,
    required this.data,
    required this.descricao,
  });

  // Método de fábrica para criar um objeto Evento a partir de um JSON (Map)
  factory Evento.fromJson(Map<String, dynamic> json) {
    return Evento(
      id: json['id'],
      titulo: json['title'] as String, // Ajuste as chaves conforme sua API
      data: DateTime.parse(json['date'] as String), // Converta String para DateTime
      descricao: json['description'] as String,
    );
  }
}