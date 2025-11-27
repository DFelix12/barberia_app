class ClienteModel {
  final int id;
  final String nombre;
  final String? telefono;
  final String? correo;
  final DateTime fechaRegistro;

  ClienteModel({
    required this.id,
    required this.nombre,
    this.telefono,
    this.correo,
    required this.fechaRegistro,
  });

  factory ClienteModel.fromJson(Map<String, dynamic> json) {
    return ClienteModel(
      id: json['id'],
      nombre: json['nombre'],
      telefono: json['telefono'],
      correo: json['correo'],
      fechaRegistro: DateTime.parse(json['fechaRegistro']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nombre': nombre,
      'telefono': telefono,
      'correo': correo,
    };
  }
}