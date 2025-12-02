import 'package:flutter/material.dart';
import '../models/cita_model.dart';

class CitaProvider with ChangeNotifier {
  List<CitaModel> _citas = [];
  bool _loading = false;
  String _error = '';

  List<CitaModel> get citas => _citas;
  bool get loading => _loading;
  String get error => _error;

  Future<void> cargarCitas() async {
    _loading = true;
    notifyListeners();

    try {
      await Future.delayed(const Duration(seconds: 1));
      _citas = [
        CitaModel(
          id: 1,
          clienteId: 1,
          servicioId: 1,
          fecha: DateTime.now().add(const Duration(hours: 2)),
          precioTotal: 150.0,
          estado: 'pendiente',
          clienteNombre: 'Juan Pérez',
          servicioNombre: 'Corte de Cabello',
        ),
        CitaModel(
          id: 2,
          clienteId: 2,
          servicioId: 3,
          fecha: DateTime.now().add(const Duration(days: 1)),
          precioTotal: 220.0,
          estado: 'pendiente',
          clienteNombre: 'María García',
          servicioNombre: 'Corte y Barba',
        ),
        CitaModel(
          id: 3,
          clienteId: 3,
          servicioId: 2,
          fecha: DateTime.now().subtract(const Duration(hours: 3)),
          precioTotal: 100.0,
          estado: 'completada',
          clienteNombre: 'Carlos López',
          servicioNombre: 'Afeitado de Barba',
        ),
        CitaModel(
          id: 4,
          clienteId: 4,
          servicioId: 4,
          fecha: DateTime.now().add(const Duration(days: 2)),
          precioTotal: 300.0,
          estado: 'pendiente',
          clienteNombre: 'Ana Rodríguez',
          servicioNombre: 'Tinte de Cabello',
        ),
        CitaModel(
          id: 5,
          clienteId: 5,
          servicioId: 1,
          fecha: DateTime.now().subtract(const Duration(days: 1)),
          precioTotal: 150.0,
          estado: 'cancelada',
          clienteNombre: 'Pedro Martínez',
          servicioNombre: 'Corte de Cabello',
        ),
        CitaModel(
          id: 6,
          clienteId: 6,
          servicioId: 5,
          fecha: DateTime.now().add(const Duration(days: 3)),
          precioTotal: 80.0,
          estado: 'pendiente',
          clienteNombre: 'Laura Hernández',
          servicioNombre: 'Arreglo de Barba',
        ),
      ];
      _error = '';
    } catch (e) {
      _error = 'Error al cargar citas: $e';
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> agregarCita(CitaModel cita) async {
    _citas.add(cita);
    notifyListeners();
  }
}