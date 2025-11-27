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
      // Datos de prueba
      await Future.delayed(const Duration(seconds: 1));
      _clientes = [
        ClienteModel(
          id: 1,
          nombre: 'Juan Pérez',
          telefono: '555-1234',
          correo: 'juan@email.com',
          fechaRegistro: DateTime.now(),
        ),
        ClienteModel(
          id: 2,
          nombre: 'María García',
          telefono: '555-5678',
          correo: 'maria@email.com',
          fechaRegistro: DateTime.now(),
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