import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:barberia_app/providers/cita_provider.dart';
import 'package:barberia_app/routes/app_routes.dart';
import 'package:barberia_app/models/cita_model.dart';

class CitasPage extends StatefulWidget {
  const CitasPage({super.key});

  @override
  State<CitasPage> createState() => _CitasPageState();
}

class _CitasPageState extends State<CitasPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<CitaProvider>(context, listen: false).cargarCitas();
    });
  }

  @override
  Widget build(BuildContext context) {
    const moduleColor = Color(0xFF05A2FF);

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
                'Citas',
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
                      moduleColor.withOpacity(0.8),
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
                    AppRoutes.citaForm
                  );
                },
              ),
            ],
          ),

          Consumer<CitaProvider>(
            builder: (context, citaProvider, child) {
              if (citaProvider.loading) {
                return const SliverFillRemaining(
                  child: Center(
                    child: CircularProgressIndicator(
                      color: Color(0xFF05A2FF),
                    ),
                  ),
                );
              }

              if (citaProvider.citas.isEmpty) {
                return SliverFillRemaining(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.calendar_today, 
                        size: 80, 
                        color: moduleColor.withOpacity(0.3)
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'No hay citas programadas',
                        style: TextStyle(fontSize: 18, color: Colors.grey),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pushNamed(context, AppRoutes.citaForm);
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
                        child: const Text('Crear Primera Cita'),
                      ),
                    ],
                  ),
                );
              }

              return SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final cita = citaProvider.citas[index];
                    return _buildCitaCard(context, cita, moduleColor);
                  },
                  childCount: citaProvider.citas.length,
                ),
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, AppRoutes.citaForm);
        },
        backgroundColor: moduleColor,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildCitaCard(BuildContext context, CitaModel cita, Color color) {
    Color estadoColor;
    IconData estadoIcon;
    String estadoTexto;
    
    switch (cita.estado) {
      case 'completada':
        estadoColor = Colors.green;
        estadoIcon = Icons.check_circle;
        estadoTexto = 'Completada';
        break;
      case 'cancelada':
        estadoColor = Colors.red;
        estadoIcon = Icons.cancel;
        estadoTexto = 'Cancelada';
        break;
      default:
        estadoColor = const Color(0xFFFF814E);
        estadoIcon = Icons.access_time;
        estadoTexto = 'Pendiente';
    }

    return Container(
      margin: const EdgeInsets.all(16),
      child: Card(
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              // Icono de la cita
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      color,
                      Color.lerp(color, Colors.white, 0.3)!,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(
                  Icons.calendar_today,
                  color: Colors.white,
                  size: 30,
                ),
              ),
              const SizedBox(width: 20),
              
              // Información de la cita
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      cita.clienteNombre ?? 'Cliente',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: Color(0xFF333333),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      cita.servicioNombre ?? 'Servicio',
                      style: TextStyle(
                        color: Colors.grey[700],
                        fontSize: 14,
                      ),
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
                          '${cita.fecha.day}/${cita.fecha.month}/${cita.fecha.year} ${cita.fecha.hour}:${cita.fecha.minute.toString().padLeft(2, '0')}',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(estadoIcon, size: 16, color: estadoColor),
                        const SizedBox(width: 6),
                        Text(
                          estadoTexto,
                          style: TextStyle(
                            color: estadoColor,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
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
                  Text(
                    '\$${cita.precioTotal.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: Color(0xFF56218B),
                    ),
                  ),
                  const SizedBox(height: 10),
                  // ✅ QUITADO el botón azul, solo queda el menú de 3 puntos
                  PopupMenuButton<String>(
                    icon: Icon(
                      Icons.more_vert, 
                      color: color.withOpacity(0.7)
                    ),
                    onSelected: (value) {
                      if (value == 'editar') {
                        Navigator.pushNamed(
                          context,
                          AppRoutes.citaForm,
                          arguments: cita,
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