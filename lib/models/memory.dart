class Memory {
  final int id;
  final String titulo;
  final DateTime data;
  final String descricao;

  Memory({
    this.id = 0,
    required this.titulo,
    required this.data,
    required this.descricao,
  });

  factory Memory.fromJson(Map<String, dynamic> json) {
    return Memory(
      id: json['id'],
      titulo: json['title'] as String,
      data: DateTime.parse(json['date'] as String),
      descricao: json['description'] as String,
    );
  }
}