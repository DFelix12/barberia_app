import 'package:flutter/material.dart';
import '../models/servicio_model.dart';

class ServicioProvider with ChangeNotifier {
  List<ServicioModel> _servicios = [];
  bool _loading = false;

  List<ServicioModel> get servicios => _servicios;
  bool get loading => _loading;

  Future<void> cargarServicios() async {
    _loading = true;
    notifyListeners();

    try {
      // Datos de prueba
      await Future.delayed(const Duration(seconds: 1));
      _servicios = [
        ServicioModel(
          id: 1,
          nombre: 'Corte de Cabello',
          descripcion: 'Corte clásico con tijera y máquina',
          precio: 150.0,
        ),
        ServicioModel(
          id: 2,
          nombre: 'Afeitado de Barba',
          descripcion: 'Afeitado tradicional con navaja',
          precio: 100.0,
        ),
        ServicioModel(
          id: 3,
          nombre: 'Corte y Barba',
          descripcion: 'Combo completo',
          precio: 220.0,
        ),
      ];
    } catch (e) {
      // Manejar error
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}