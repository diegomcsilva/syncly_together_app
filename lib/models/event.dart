// event_model.dart

enum EventTypeEnum {
  consulta('CONSULTA'),
  aniversario('ANIVERSARIO'),
  reuniaoEscolar('REUNIAO_ESCOLAR'),
  feriado('FERIADO'),
  outro('OUTRO');

  final String value;

  const EventTypeEnum(this.value);
}

EventTypeEnum eventTypeEnumFromString(String value) {
  return EventTypeEnum.values.firstWhere(
    (e) => e.name == value,
    orElse: () => EventTypeEnum.outro, // valor padrão
  );
}

class Evento {
  final int id;
  final String titulo;
  final DateTime data;
  final String descricao;
  final EventTypeEnum tipoEvento;

  Evento({
    this.id = 0,
    required this.titulo,
    required this.data,
    this.descricao = '',
    this.tipoEvento = EventTypeEnum.outro,});

  DateTime get date => data;

  // Método de fábrica para criar um objeto Evento a partir de um JSON (Map)
  factory Evento.fromJson(Map<String, dynamic> json) {
    return Evento(
      id: json['id'],
      titulo: json['title'] as String, // Ajuste as chaves conforme sua API
      data: DateTime.parse(json['date'] as String), // Converta String para DateTime
      descricao: json['description'] as String,
      tipoEvento: eventTypeEnumFromString(json['eventType'] as String),
    );
  }

  // Método para converter um objeto Evento em JSON (Map)
  Map<String, dynamic> toJson() {
    return {
      'title': titulo,
      'description': descricao,
      'date': data.toIso8601String(), // Converta DateTime para String
      'eventType': tipoEvento.value
    };
  }
}