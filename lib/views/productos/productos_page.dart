import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:barberia_app/providers/producto_provider.dart';
import 'package:barberia_app/routes/app_routes.dart';

class ProductosPage extends StatelessWidget {
  const ProductosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Productos'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.productoForm);
            },
          ),
        ],
      ),
      body: Consumer<ProductoProvider>(
        builder: (context, productoProvider, child) {
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: productoProvider.productos.length,
            itemBuilder: (context, index) {
              final producto = productoProvider.productos[index];
              return Card(
                child: ListTile(
                  leading: const Icon(Icons.shopping_cart, color: Colors.purple),
                  title: Text(producto.nombre),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Stock: ${producto.stock}'),
                      if (producto.stock < 10)
                        const Text(
                          'Stock bajo',
                          style: TextStyle(color: Colors.red),
                        ),
                    ],
                  ),
                  trailing: Text('\$${producto.precio}'),
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      AppRoutes.productoForm,
                      arguments: producto,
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
          Navigator.pushNamed(context, AppRoutes.productoForm);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}