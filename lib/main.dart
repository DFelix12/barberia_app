import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Providers
import 'providers/auth_provider.dart';
import 'providers/cliente_prodiver.dart';
import 'providers/cita_provider.dart';
import 'providers/servicio_provider.dart';
import 'providers/producto_provider.dart';

// Pages
import 'views/dashboard_page.dart';
import 'views/auth_view/login_page.dart';
import 'views/auth_view/registro_page.dart';
import 'views/citas/citas_page.dart';
import 'views/citas/cita_form_page.dart';
import 'views/clientes/clientes_page.dart';
import 'views/clientes/cliente_form_page.dart';
import 'views/servicios/servicios_page.dart';
import 'views/servicios/servicio_form_page.dart';
import 'views/productos/productos_page.dart';
import 'views/productos/producto_form_page.dart';
import 'views/notificaciones/notificaciones_page.dart';
import 'views/perfil/perfil_page.dart';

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
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ClienteProvider()),
        ChangeNotifierProvider(create: (_) => CitaProvider()),
        ChangeNotifierProvider(create: (_) => ServicioProvider()),
        ChangeNotifierProvider(create: (_) => ProductoProvider()),
      ],
      child: MaterialApp(
        title: 'Barbería Pro',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primaryColor: const Color(0xFF05A2FF),
          colorScheme: ColorScheme.fromSwatch(
            primarySwatch: Colors.blue,
          ).copyWith(
            secondary: const Color(0xFF56218B),
          ),
          useMaterial3: true,
          fontFamily: 'Roboto',
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF05A2FF),
            foregroundColor: Colors.white,
            elevation: 4,
            centerTitle: true,
          ),
          cardTheme: CardThemeData(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.grey),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFF05A2FF), width: 2),
            ),
            contentPadding: const EdgeInsets.all(16),
          ),
        ),
        initialRoute: AppRoutes.login,
        // ✅ CAMBIO CRÍTICO: Usar onGenerateRoute en lugar de routes
        onGenerateRoute: (settings) {
          switch (settings.name) {
            // Auth
            case AppRoutes.login:
              return MaterialPageRoute(builder: (_) => const LoginPage());
            case AppRoutes.registro:
              return MaterialPageRoute(builder: (_) => const RegistroPage());
            
            // Main
            case AppRoutes.dashboard:
              return MaterialPageRoute(builder: (_) => const DashboardPage());
            
            // Citas
            case AppRoutes.citas:
              return MaterialPageRoute(builder: (_) => const CitasPage());
            case AppRoutes.citaForm:
              return MaterialPageRoute(
                builder: (_) => const CitaFormPage(),
                settings: settings, // ✅ Pasa los settings con arguments
              );
            
            // Clientes
            case AppRoutes.clientes:
              return MaterialPageRoute(builder: (_) => const ClientesPage());
            case AppRoutes.clienteForm:
              return MaterialPageRoute(
                builder: (_) => const ClienteFormPage(),
                settings: settings, // ✅ Pasa los settings con arguments
              );
            
            // Servicios
            case AppRoutes.servicios:
              return MaterialPageRoute(builder: (_) => const ServiciosPage());
            case AppRoutes.servicioForm:
              return MaterialPageRoute(
                builder: (_) => const ServicioFormPage(),
                settings: settings, // ✅ Pasa los settings con arguments
              );
            
            // Productos
            case AppRoutes.productos:
              return MaterialPageRoute(builder: (_) => const ProductosPage());
            case AppRoutes.productoForm:
              return MaterialPageRoute(
                builder: (_) => const ProductoFormPage(),
                settings: settings, // ✅ Pasa los settings con arguments
              );
            
            // Otros
            case AppRoutes.notificaciones:
              return MaterialPageRoute(builder: (_) => const NotificacionesPage());
            case AppRoutes.perfil:
              return MaterialPageRoute(builder: (_) => const PerfilPage());
            
            default:
              return MaterialPageRoute(builder: (_) => const LoginPage());
          }
        },
      ),
    );
  }
}