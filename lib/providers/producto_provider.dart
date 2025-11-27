import 'package:flutter/material.dart';
import '../models/producto_model.dart';

class ProductoProvider with ChangeNotifier {
  List<ProductoModel> _productos = [];
  bool _loading = false;

  List<ProductoModel> get productos => _productos;
  bool get loading => _loading;

  Future<void> cargarProductos() async {
    _loading = true;
    notifyListeners();

    try {
      // Datos de prueba
      await Future.delayed(const Duration(seconds: 1));
      _productos = [
        ProductoModel(
          id: 1,
          nombre: 'Gel para Cabello',
          descripcion: 'Gel fijación fuerte 250ml',
          precio: 120.0,
          stock: 25,
        ),
        ProductoModel(
          id: 2,
          nombre: 'Cera Moldeadora',
          descripcion: 'Cera profesional para peinado',
          precio: 150.0,
          stock: 15,
        ),
        ProductoModel(
          id: 3,
          nombre: 'Aceite para Barba',
          descripcion: 'Aceite nutritivo 100ml',
          precio: 180.0,
          stock: 5, // Stock bajo
        ),
      ];
    } catch (e) {
      // Manejar error
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> agregarProducto(ProductoModel producto) async {
    _productos.add(producto);
    notifyListeners();
  }
}