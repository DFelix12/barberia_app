class CitaModel {
  final int id;
  final int clienteId;
  final int servicioId;
  final DateTime fecha;
  final double precioTotal;
  final String estado;
  final String? notas;
  final String? clienteNombre;
  final String? servicioNombre;

  CitaModel({
    required this.id,
    required this.clienteId,
    required this.servicioId,
    required this.fecha,
    required this.precioTotal,
    required this.estado,
    this.notas,
    this.clienteNombre,
    this.servicioNombre,
  });

  factory CitaModel.fromJson(Map<String, dynamic> json) {
    return CitaModel(
      id: json['id'],
      clienteId: json['clienteId'],
      servicioId: json['servicioId'],
      fecha: DateTime.parse(json['fecha']),
      precioTotal: json['precioTotal'].toDouble(),
      estado: json['estado'],
      notas: json['notas'],
      clienteNombre: json['clienteNombre'],
      servicioNombre: json['servicioNombre'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'clienteId': clienteId,
      'servicioId': servicioId,
      'fecha': fecha.toIso8601String(),
      'notas': notas,
    };
  }
}