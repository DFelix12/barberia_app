import 'package:flutter/material.dart';
import '../models/cliente_model.dart';

class ClienteProvider with ChangeNotifier {
  List<ClienteModel> _clientes = [];
  bool _loading = false;
  String _error = '';

  List<ClienteModel> get clientes => _clientes;
  bool get loading => _loading;
  String get error => _error;

  Future<void> cargarClientes() async {
    _loading = true;
    notifyListeners();

    try {
      await Future.delayed(const Duration(seconds: 1));
      _clientes = [
        ClienteModel(
          id: 1,
          nombre: 'Juan Pérez',
          telefono: '555-1234',
          correo: 'juan@email.com',
          fechaRegistro: DateTime.now().subtract(const Duration(days: 30)),
        ),
        ClienteModel(
          id: 2,
          nombre: 'María García',
          telefono: '555-5678',
          correo: 'maria@email.com',
          fechaRegistro: DateTime.now().subtract(const Duration(days: 15)),
        ),
        ClienteModel(
          id: 3,
          nombre: 'Carlos López',
          telefono: '555-9012',
          correo: 'carlos@email.com',
          fechaRegistro: DateTime.now().subtract(const Duration(days: 7)),
        ),
        ClienteModel(
          id: 4,
          nombre: 'Ana Rodríguez',
          telefono: '555-3456',
          correo: 'ana@email.com',
          fechaRegistro: DateTime.now().subtract(const Duration(days: 3)),
        ),
        ClienteModel(
          id: 5,
          nombre: 'Pedro Martínez',
          telefono: '555-7890',
          correo: 'pedro@email.com',
          fechaRegistro: DateTime.now().subtract(const Duration(days: 1)),
        ),
        ClienteModel(
          id: 6,
          nombre: 'Laura Hernández',
          telefono: '555-1122',
          correo: 'laura@email.com',
          fechaRegistro: DateTime.now().subtract(const Duration(hours: 5)),
        ),
      ];
      _error = '';
    } catch (e) {
      _error = 'Error al cargar clientes: $e';
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> agregarCliente(ClienteModel cliente) async {
    _clientes.add(cliente);
    notifyListeners();
  }
}