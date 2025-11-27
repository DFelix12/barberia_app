import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:barberia_app/providers/servicio_provider.dart';
import 'package:barberia_app/routes/app_routes.dart';

class ServiciosPage extends StatelessWidget {
  const ServiciosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Servicios')),
      body: Consumer<ServicioProvider>(
        builder: (context, servicioProvider, child) {
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: servicioProvider.servicios.length,
            itemBuilder: (context, index) {
              final servicio = servicioProvider.servicios[index];
              return Card(
                child: ListTile(
                  leading: const Icon(Icons.cut, color: Colors.orange),
                  title: Text(servicio.nombre),
                  subtitle: Text(servicio.descripcion ?? 'Sin descripción'),
                  trailing: Text('\$${servicio.precio}'),
                  onTap: () {
                    // Podrías navegar a detalles si quieres
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}