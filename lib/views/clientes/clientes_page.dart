import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:barberia_app/providers/cliente_prodiver.dart';
import 'package:barberia_app/routes/app_routes.dart';
import 'package:barberia_app/models/cliente_model.dart';  

class ClientesPage extends StatefulWidget {
  const ClientesPage({super.key});

  @override
  State<ClientesPage> createState() => _ClientesPageState();
}

class _ClientesPageState extends State<ClientesPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ClienteProvider>(context, listen: false).cargarClientes();
    });
  }

  @override
  Widget build(BuildContext context) {
    const moduleColor = Color(0xFFE80280);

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
                'Clientes',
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
                    AppRoutes.clienteForm
                  );
                },
              ),
            ],
          ),

          SliverToBoxAdapter(
            child: Consumer<ClienteProvider>(
              builder: (context, clienteProvider, child) {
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
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildStatItem(
                        'Total Clientes',
                        clienteProvider.clientes.length.toString(),
                        moduleColor,
                        Icons.people,
                      ),
                      _buildStatItem(
                        'Nuevos Hoy',
                        '3',
                        const Color(0xFF05A2FF),
                        Icons.person_add,
                      ),
                      _buildStatItem(
                        'Activos',
                        '${clienteProvider.clientes.length - 2}',
                        const Color(0xFFFF814E),
                        Icons.check_circle,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          Consumer<ClienteProvider>(
            builder: (context, clienteProvider, child) {
              if (clienteProvider.loading) {
                return const SliverFillRemaining(
                  child: Center(
                    child: CircularProgressIndicator(
                      color: Color(0xFFE80280),
                    ),
                  ),
                );
              }

              if (clienteProvider.clientes.isEmpty) {
                return SliverFillRemaining(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.people, 
                        size: 80, 
                        color: moduleColor.withOpacity(0.3)
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'No hay clientes registrados',
                        style: TextStyle(fontSize: 18, color: Colors.grey),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pushNamed(context, AppRoutes.clienteForm);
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
                        child: const Text('Agregar Primer Cliente'),
                      ),
                    ],
                  ),
                );
              }

              return SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final cliente = clienteProvider.clientes[index];
                    return _buildClienteCard(context, cliente, index);
                  },
                  childCount: clienteProvider.clientes.length,
                ),
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, AppRoutes.clienteForm);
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
            gradient: LinearGradient(
              colors: [
                color.withOpacity(0.2),
                color.withOpacity(0.1),
              ],
            ),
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
                    fontSize: 18,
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

  Widget _buildClienteCard(BuildContext context, ClienteModel cliente, int index) {
    const moduleColor = Color(0xFFE80280);

    final colors = [
      const Color(0xFFE80280),
      const Color(0xFF56218B),
      const Color(0xFFFF814E),
      const Color(0xFF05A2FF),
    ];
    final color = colors[index % colors.length];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Card(
        elevation: 8,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              // Avatar del cliente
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
                child: Center(
                  child: Text(
                    cliente.nombre.substring(0, 2).toUpperCase(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 20),
              
              // Información del cliente
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      cliente.nombre,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: Color(0xFF333333),
                      ),
                    ),
                    const SizedBox(height: 8),
                    
                    if (cliente.telefono != null)
                      Row(
                        children: [
                          Icon(
                            Icons.phone, 
                            size: 16, 
                            color: Colors.grey[600]
                          ),
                          const SizedBox(width: 8),
                          Text(
                            cliente.telefono!,
                            style: TextStyle(
                              color: Colors.grey[600], 
                              fontSize: 14
                            ),
                          ),
                        ],
                      ),
                    
                    if (cliente.correo != null) ...[
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Icon(
                            Icons.email, 
                            size: 16, 
                            color: Colors.grey[600]
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              cliente.correo!,
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 14,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                    
                    const SizedBox(height: 8),
                    Text(
                      'Registrado: ${cliente.fechaRegistro.day}/${cliente.fechaRegistro.month}/${cliente.fechaRegistro.year}',
                      style: const TextStyle(
                        color: Colors.grey, 
                        fontSize: 12
                      ),
                    ),
                  ],
                ),
              ),
              
              // Menú de opciones (editar)
              PopupMenuButton<String>(
                icon: Icon(
                  Icons.more_vert, 
                  color: moduleColor.withOpacity(0.7)
                ),
                onSelected: (value) {
                  if (value == 'editar') {
                    Navigator.pushNamed(
                      context,
                      AppRoutes.clienteForm,
                      arguments: cliente,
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
        ),
      ),
    );
  }
}