import 'dart:convert';

class Activity {
  String id;
  String title;
  String description;
  String registrationDate;
  String priority;
  String status;
  String sentiment;

  Activity({
    required this.id,
    required this.title,
    required this.description,
    required this.registrationDate,
    required this.priority,
    required this.status,
    required this.sentiment,
  });

  static const String PRIORIDAD_ALTA = 'Alta';
  static const String PRIORIDAD_MEDIA = 'Media';
  static const String PRIORIDAD_BAJA = 'Baja';
  static const String ACTIVIDAD_REGISTRADA = 'ACTIVIDAD_REGISTRADA';
  static const String ACTIVIDAD_ELIMINADA = 'ACTIVIDAD_ELIMINADA';
  static const String ACTIVIDAD_INICIADA = 'ACTIVIDAD_INICIADA';
  static const String ACTIVIDAD_TERMINADA = 'ACTIVIDAD_TERMINADA';
  static const String ACTIVIDAD_PAUSADA = 'ACTIVIDAD_PAUSADA';
  static const String SENTIMIENTO_OPTIMISMO = 'SENTIMIENTO_OPTIMISMO';
  static const String SENTIMIENTO_SATISFACCION = 'SENTIMIENTO_SATISFACCION';
  static const String SENTIMIENTO_AGRADO = 'SENTIMIENTO_AGRADO';
  static const String SENTIMIENTO_ENFADO = 'SENTIMIENTO_ENFADO';
  static const String SENTIMIENTO_INDIGNACION = 'SENTIMIENTO_INDIGNACION';

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'registrationDate': registrationDate,
      'priority': priority,
      'status': status,
      'sentiment': sentiment,
    };
  }

  factory Activity.fromMap(Map<String, dynamic> map) {
    return Activity(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      registrationDate: map['registrationDate'],
      priority: map['priority'],
      status: map['status'],
      sentiment: map['sentiment'],
    );
  }

  String toJson() {
    return jsonEncode(toMap());
  }

  factory Activity.fromJson(String source) {
    return Activity.fromMap(jsonDecode(source));
  }
}
