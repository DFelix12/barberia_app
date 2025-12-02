import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:barberia_app/providers/servicio_provider.dart';
import 'package:barberia_app/routes/app_routes.dart';
import 'package:barberia_app/models/servicio_model.dart';

class ServiciosPage extends StatefulWidget {
  const ServiciosPage({super.key});

  @override
  State<ServiciosPage> createState() => _ServiciosPageState();
}

class _ServiciosPageState extends State<ServiciosPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ServicioProvider>(context, listen: false).cargarServicios();
    });
  }

  @override
  Widget build(BuildContext context) {
    const moduleColor = Color(0xFFFF814E);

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
                'Servicios',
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
                      Color.lerp(moduleColor, Colors.orange, 0.3)!,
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
                    AppRoutes.servicioForm
                  );
                },
              ),
            ],
          ),

          SliverToBoxAdapter(
            child: Consumer<ServicioProvider>(
              builder: (context, servicioProvider, child) {
                final servicioMasCaro = servicioProvider.servicios.isNotEmpty
                    ? servicioProvider.servicios.reduce((a, b) => a.precio > b.precio ? a : b)
                    : null;
                final precioPromedio = servicioProvider.servicios.isNotEmpty
                    ? servicioProvider.servicios.map((s) => s.precio).reduce((a, b) => a + b) / servicioProvider.servicios.length
                    : 0;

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
                            servicioProvider.servicios.length.toString(), 
                            moduleColor,
                            Icons.format_list_bulleted,
                          ),
                          _buildStatItem(
                            'Promedio', 
                            '\$${precioPromedio.toStringAsFixed(0)}', 
                            const Color(0xFF56218B),
                            Icons.attach_money,
                          ),
                          _buildStatItem(
                            'Más Caro', 
                            servicioMasCaro != null ? '\$${servicioMasCaro.precio}' : '-', 
                            const Color(0xFF05A2FF),
                            Icons.star,
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                        decoration: BoxDecoration(
                          color: moduleColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: moduleColor.withOpacity(0.3)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.info_outline, color: moduleColor, size: 18),
                            const SizedBox(width: 10),
                            const Text(
                              'Catálogo de servicios profesionales',
                              style: TextStyle(
                                color: Color(0xFF333333),
                                fontWeight: FontWeight.w500,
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

          Consumer<ServicioProvider>(
            builder: (context, servicioProvider, child) {
              if (servicioProvider.loading) {
                return const SliverFillRemaining(
                  child: Center(
                    child: CircularProgressIndicator(
                      color: Color(0xFFFF814E),
                    ),
                  ),
                );
              }

              if (servicioProvider.servicios.isEmpty) {
                return SliverFillRemaining(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.cut, 
                        size: 80, 
                        color: moduleColor.withOpacity(0.3)
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'No hay servicios registrados',
                        style: TextStyle(fontSize: 18, color: Colors.grey),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pushNamed(context, AppRoutes.servicioForm);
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
                        child: const Text('Agregar Primer Servicio'),
                      ),
                    ],
                  ),
                );
              }

              return SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final servicio = servicioProvider.servicios[index];
                    return _buildServicioCard(servicio, index);
                  },
                  childCount: servicioProvider.servicios.length,
                ),
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, AppRoutes.servicioForm);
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

  Widget _buildServicioCard(ServicioModel servicio, int index) {
    const moduleColor = Color(0xFFFF814E);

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
              // Icono del servicio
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
                child: Icon(
                  _getServiceIcon(servicio.nombre),
                  color: Colors.white,
                  size: 30,
                ),
              ),
              const SizedBox(width: 20),
              
              // Información del servicio
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      servicio.nombre,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: Color(0xFF333333),
                      ),
                    ),
                    const SizedBox(height: 8),
                    if (servicio.descripcion != null)
                      Text(
                        servicio.descripcion!,
                        style: TextStyle(
                          color: Colors.grey[700],
                          fontSize: 14,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          Icons.access_time,
                          size: 16,
                          color: Colors.grey[600],
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '30-45 min',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 13,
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
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: moduleColor,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: moduleColor.withOpacity(0.3),
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Text(
                      '\$${servicio.precio.toStringAsFixed(2)}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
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
                          AppRoutes.servicioForm,
                          arguments: servicio,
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

  IconData _getServiceIcon(String serviceName) {
    final name = serviceName.toLowerCase();
    if (name.contains('corte')) {
      return Icons.content_cut;
    } else if (name.contains('barba') || name.contains('afeitado')) {
      return Icons.face;
    } else if (name.contains('tinte') || name.contains('color')) {
      return Icons.format_paint;
    } else if (name.contains('lavado') || name.contains('shampoo')) {
      return Icons.wash;
    } else {
      return Icons.construction;
    }
  }
}