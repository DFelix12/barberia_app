import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:barberia_app/providers/producto_provider.dart';
import 'package:barberia_app/routes/app_routes.dart';
import 'package:barberia_app/models/producto_model.dart';

class ProductosPage extends StatefulWidget {
  const ProductosPage({super.key});

  @override
  State<ProductosPage> createState() => _ProductosPageState();
}

class _ProductosPageState extends State<ProductosPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ProductoProvider>(context, listen: false).cargarProductos();
    });
  }

  @override
  Widget build(BuildContext context) {
    const moduleColor = Color(0xFF56218B);

    return Scaffold(
      backgroundColor: const Color(0xFFECEFF4),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 180,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text(
                'Productos',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
              ),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      moduleColor,
                      Color.lerp(moduleColor, Colors.purple, 0.3)!,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.add, color: Colors.white),
                onPressed: () {
                  Navigator.pushNamed(
                    context, 
                    AppRoutes.productoForm
                  );
                },
              ),
            ],
          ),

          SliverToBoxAdapter(
            child: Consumer<ProductoProvider>(
              builder: (context, productoProvider, child) {
                final productosBajoStock = productoProvider.productos
                    .where((p) => p.stock < 10 && p.stock > 0).length;
                final productosSinStock = productoProvider.productos
                    .where((p) => p.stock == 0).length;
                final valorTotal = productoProvider.productos
                    .fold(0.0, (sum, p) => sum + (p.precio * p.stock));

                return Container(
                  margin: const EdgeInsets.all(20),
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        moduleColor.withOpacity(0.1),
                        moduleColor.withOpacity(0.05),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(color: moduleColor.withOpacity(0.2)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildStatItem(
                            'Total', 
                            productoProvider.productos.length.toString(), 
                            moduleColor,
                            Icons.inventory,
                          ),
                          _buildStatItem(
                            'Bajo Stock', 
                            productosBajoStock.toString(), 
                            Colors.orange,
                            Icons.warning,
                          ),
                          _buildStatItem(
                            'Sin Stock', 
                            productosSinStock.toString(), 
                            Colors.red,
                            Icons.error_outline,
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20, 
                          vertical: 15
                        ),
                        decoration: BoxDecoration(
                          color: moduleColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: moduleColor.withOpacity(0.3)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.attach_money, 
                              color: moduleColor, 
                              size: 18
                            ),
                            const SizedBox(width: 10),
                            Text(
                              'Valor Total: \$${valorTotal.toStringAsFixed(2)}',
                              style: TextStyle(
                                color: moduleColor,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          Consumer<ProductoProvider>(
            builder: (context, productoProvider, child) {
              if (productoProvider.loading) {
                return const SliverFillRemaining(
                  child: Center(
                    child: CircularProgressIndicator(
                      color: Color(0xFF56218B),
                    ),
                  ),
                );
              }

              if (productoProvider.productos.isEmpty) {
                return SliverFillRemaining(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.shopping_cart, 
                        size: 80, 
                        color: moduleColor.withOpacity(0.3)
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'No hay productos registrados',
                        style: TextStyle(fontSize: 18, color: Colors.grey),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pushNamed(context, AppRoutes.productoForm);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: moduleColor,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 30, 
                            vertical: 15
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text('Agregar Primer Producto'),
                      ),
                    ],
                  ),
                );
              }

              return SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final producto = productoProvider.productos[index];
                    return _buildProductoCard(context, producto, index);
                  },
                  childCount: productoProvider.productos.length,
                ),
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, AppRoutes.productoForm);
        },
        backgroundColor: moduleColor,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildStatItem(String title, String value, Color color, IconData icon) {
    return Column(
      children: [
        Container(
          width: 70,
          height: 70,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
            border: Border.all(color: color.withOpacity(0.3), width: 2),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 20, color: color),
                const SizedBox(height: 5),
                Text(
                  value,
                  style: TextStyle(
                    color: color,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: TextStyle(
            color: color,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildProductoCard(BuildContext context, ProductoModel producto, int index) {
    const moduleColor = Color(0xFF56218B);

    Color stockColor;
    String stockText;
    IconData stockIcon;
    
    if (producto.stock == 0) {
      stockColor = Colors.red;
      stockText = 'SIN STOCK';
      stockIcon = Icons.error_outline;
    } else if (producto.stock < 10) {
      stockColor = Colors.orange;
      stockText = 'STOCK BAJO';
      stockIcon = Icons.warning;
    } else {
      stockColor = Colors.green;
      stockText = 'EN STOCK';
      stockIcon = Icons.check_circle;
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Card(
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              // Icono del producto
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      moduleColor,
                      Color.lerp(moduleColor, Colors.white, 0.3)!,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Icon(
                  Icons.shopping_cart,
                  color: Colors.white,
                  size: 30,
                ),
              ),
              const SizedBox(width: 20),
              
              // Información del producto
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      producto.nombre,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: Color(0xFF333333),
                      ),
                    ),
                    const SizedBox(height: 6),
                    if (producto.descripcion != null)
                      Text(
                        producto.descripcion!,
                        style: TextStyle(
                          color: Colors.grey[700],
                          fontSize: 14,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: stockColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: stockColor.withOpacity(0.3),
                              width: 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(stockIcon, size: 14, color: stockColor),
                              const SizedBox(width: 6),
                              Text(
                                stockText,
                                style: TextStyle(
                                  color: stockColor,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          '${producto.stock} unidades',
                          style: TextStyle(
                            color: stockColor,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              
              // Precio y menú de edición
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '\$${producto.precio.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          color: Color(0xFF56218B),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Total: \$${(producto.precio * producto.stock).toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  PopupMenuButton<String>(
                    icon: Icon(
                      Icons.more_vert, 
                      color: moduleColor.withOpacity(0.7)
                    ),
                    onSelected: (value) {
                      if (value == 'editar') {
                        Navigator.pushNamed(
                          context,
                          AppRoutes.productoForm,
                          arguments: producto,
                        );
                      }
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem<String>(
                        value: 'editar',
                        child: Row(
                          children: [
                            Icon(Icons.edit, size: 18, color: Colors.blue),
                            SizedBox(width: 8),
                            Text('Editar'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}