import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:barberia_app/providers/cita_provider.dart';
import 'package:barberia_app/routes/app_routes.dart';

class CitasPage extends StatelessWidget {
  const CitasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestión de Citas'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.citaForm);
            },
          ),
        ],
      ),
      body: Consumer<CitaProvider>(
        builder: (context, citaProvider, child) {
          if (citaProvider.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (citaProvider.citas.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.calendar_today, size: 64, color: Colors.grey),
                  const SizedBox(height: 16),
                  const Text(
                    'No hay citas programadas',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.citaForm);
                    },
                    child: const Text('Crear Primera Cita'),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: citaProvider.citas.length,
            itemBuilder: (context, index) {
              final cita = citaProvider.citas[index];
              return Card(
                child: ListTile(
                  leading: const Icon(Icons.calendar_today, color: Colors.blue),
                  title: Text(cita.clienteNombre ?? 'Cliente'),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Servicio: ${cita.servicioNombre}'),
                      Text('Fecha: ${_formatDate(cita.fecha)}'),
                      Text('Estado: ${cita.estado}'),
                    ],
                  ),
                  trailing: Text('\$${cita.precioTotal}'),
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      AppRoutes.citaForm,
                      arguments: cita, // Pasar cita para edición
                    );
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, AppRoutes.citaForm);
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }
}