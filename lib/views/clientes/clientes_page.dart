import 'package:barberia_app/providers/cliente_prodiver.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/cliente_prodiver.dart';
import 'package:barberia_app/routes/app_routes.dart';

class ClientesPage extends StatelessWidget {
  const ClientesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Clientes'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.clienteForm);
            },
          ),
        ],
      ),
      body: Consumer<ClienteProvider>(
        builder: (context, clienteProvider, child) {
          return ListView.builder(
            itemCount: clienteProvider.clientes.length,
            itemBuilder: (context, index) {
              final cliente = clienteProvider.clientes[index];
              return ListTile(
                leading: const CircleAvatar(child: Icon(Icons.person)),
                title: Text(cliente.nombre),
                subtitle: Text(cliente.telefono ?? 'Sin teléfono'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    AppRoutes.clienteForm,
                    arguments: cliente,
                  );
                },
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, AppRoutes.clienteForm);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}