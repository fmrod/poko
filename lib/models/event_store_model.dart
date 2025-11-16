import 'dart:convert';

class EventStore {
  String id;
  String date;
  String idUser;
  String roleUser;
  String idActivity;
  String type;

  static const String USUARIO_REGISTRADO = 'USUARIO_REGISTRADO';
  static const String USUARIO_CLAVE_SOLICITADA = 'USUARIO_CLAVE_SOLICITADA';
  static const String USUARIO_AUTENTICADO = 'USUARIO_AUTENTICADO';
  static const String USUARIO_BLOQUEADO = 'USUARIO_BLOQUEADO';
  static const String ACTIVIDAD_REGISTRADA = 'ACTIVIDAD_REGISTRADA';
  static const String ACTIVIDAD_ELIMINADA = 'ACTIVIDAD_ELIMINADA';
  static const String ACTIVIDAD_INICIADA = 'ACTIVIDAD_INICIADA';
  static const String ACTIVIDAD_TERMINADA = 'ACTIVIDAD_TERMINADA';
  static const String ACTIVIDAD_PAUSADA = 'ACTIVIDAD_PAUSADA';

  EventStore({
    required this.id,
    required this.date,
    required this.idUser,
    required this.roleUser,
    required this.idActivity,
    required this.type,
  });

  // Convert EventStore to Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date,
      'idUser': idUser,
      'roleUser': roleUser,
      'idActivity': idActivity,
      'type': type,
    };
  }

  // Convert Map to EventStore
  factory EventStore.fromMap(Map<String, dynamic> map) {
    return EventStore(
      id: map['id'] ?? '',
      date: map['date'] ?? '',
      idUser: map['idUser'] ?? '',
      roleUser: map['roleUser'] ?? '',
      idActivity: map['idActivity'] ?? '',
      type: map['type'] ?? '',
    );
  }

  // Convert EventStore to JSON
  String toJson() => json.encode(toMap());

  // Convert JSON to EventStore
  factory EventStore.fromJson(String source) =>
      EventStore.fromMap(json.decode(source));
}
