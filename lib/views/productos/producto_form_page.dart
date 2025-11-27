import 'package:flutter/material.dart';
import 'package:barberia_app/models/producto_model.dart';
import 'package:barberia_app/routes/app_routes.dart';

class ProductoFormPage extends StatelessWidget {
  const ProductoFormPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ProductoModel? producto = ModalRoute.of(context)?.settings.arguments as ProductoModel?;
    
    return Scaffold(
      appBar: AppBar(
        title: Text(producto == null ? 'Nuevo Producto' : 'Editar Producto'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Campos del formulario
            Text('Formulario Producto - ${producto?.id ?? "Nuevo"}'),
            
            const Spacer(),
            
            ElevatedButton(
              onPressed: () {
                // Guardar lógica
                Navigator.pop(context);
              },
              child: const Text('Guardar Producto'),
            ),
            
            const SizedBox(height: 10),
            
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancelar'),
            ),
          ],
        ),
      ),
    );
  }
}