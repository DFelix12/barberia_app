import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Providers
import 'providers/cliente_prodiver.dart';
import 'providers/cita_provider.dart';
import 'providers/servicio_provider.dart';
import 'providers/producto_provider.dart';

// Pages
import 'views/dashboard_page.dart';
import 'views/citas/citas_page.dart';
import 'views/citas/cita_form_page.dart';
import 'views/clientes/clientes_page.dart';
import 'views/clientes/cliente_form_page.dart';
import 'views/servicios/servicios_page.dart';
import 'views/productos/productos_page.dart';
import 'views/productos/producto_form_page.dart';

// Routes
import 'routes/app_routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ClienteProvider()),
        ChangeNotifierProvider(create: (_) => CitaProvider()),
        ChangeNotifierProvider(create: (_) => ServicioProvider()),
        ChangeNotifierProvider(create: (_) => ProductoProvider()),
      ],
      child: MaterialApp(
        title: 'Barbería App',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true,
        ),
        initialRoute: AppRoutes.dashboard,
        routes: {
          AppRoutes.dashboard: (context) => const DashboardPage(),
          AppRoutes.citas: (context) => const CitasPage(),
          AppRoutes.citaForm: (context) => const CitaFormPage(),
          AppRoutes.clientes: (context) => const ClientesPage(),
          AppRoutes.clienteForm: (context) => const ClienteFormPage(),
          AppRoutes.servicios: (context) => const ServiciosPage(),
          AppRoutes.productos: (context) => const ProductosPage(),
          AppRoutes.productoForm: (context) => const ProductoFormPage(),
        },
      ),
    );
  }
}