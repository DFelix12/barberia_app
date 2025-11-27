import 'package:flutter/material.dart';
import 'package:barberia_app/models/cliente_model.dart';
import 'package:barberia_app/routes/app_routes.dart';

class ClienteFormPage extends StatelessWidget {
  const ClienteFormPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ClienteModel? cliente = ModalRoute.of(context)?.settings.arguments as ClienteModel?;
    
    return Scaffold(
      appBar: AppBar(
        title: Text(cliente == null ? 'Nuevo Cliente' : 'Editar Cliente'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Campos del formulario
            Text('Formulario Cliente - ${cliente?.id ?? "Nuevo"}'),
            
            const Spacer(),
            
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      // Guardar lógica
                      Navigator.pop(context);
                    },
                    child: const Text('Guardar'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text('Cancelar'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}