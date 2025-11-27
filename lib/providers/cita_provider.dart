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
      // Datos de prueba
      await Future.delayed(const Duration(seconds: 1));
      _citas = [
        CitaModel(
          id: 1,
          clienteId: 1,
          servicioId: 1,
          fecha: DateTime.now().add(const Duration(days: 1)),
          precioTotal: 150.0,
          estado: 'pendiente',
          clienteNombre: 'Juan Pérez',
          servicioNombre: 'Corte de Cabello',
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