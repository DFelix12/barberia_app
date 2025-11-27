class ServicioModel {
  final int id;
  final String nombre;
  final String? descripcion;
  final double precio;

  ServicioModel({
    required this.id,
    required this.nombre,
    this.descripcion,
    required this.precio,
  });

  factory ServicioModel.fromJson(Map<String, dynamic> json) {
    return ServicioModel(
      id: json['id'],
      nombre: json['nombre'],
      descripcion: json['descripcion'],
      precio: json['precio'].toDouble(),
    );
  }
}