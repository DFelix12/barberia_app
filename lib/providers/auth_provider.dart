import 'package:flutter/material.dart';

class AuthProvider with ChangeNotifier {
  // Lista de usuarios de prueba
  final List<Map<String, dynamic>> _usuarios = [
    {
      'id': 1,
      'nombre': 'Administrador Principal',
      'email': 'admin@barberia.com',
      'password': 'admin123',
      'rol': 'admin',
      'telefono': '+52 55 1234 5678',
      'fechaRegistro': '2024-01-15',
    },
    {
      'id': 2,
      'nombre': 'Carlos Barbero',
      'email': 'barbero1@barberia.com',
      'password': 'barbero123',
      'rol': 'barbero',
      'telefono': '+52 55 9876 5432',
      'fechaRegistro': '2024-02-01',
    },
    {
      'id': 3,
      'nombre': 'Ana Estilista',
      'email': 'ana@barberia.com',
      'password': 'ana123',
      'rol': 'barbero',
      'telefono': '+52 55 5555 5555',
      'fechaRegistro': '2024-02-15',
    },
  ];

  Map<String, dynamic>? _usuarioActual;
  bool _estaLogueado = false;
  bool _cargando = false;

  Map<String, dynamic>? get usuarioActual => _usuarioActual;
  bool get estaLogueado => _estaLogueado;
  bool get cargando => _cargando;
  List<Map<String, dynamic>> get usuarios => _usuarios;

  // Login simple
  Future<bool> login(String email, String password) async {
    _cargando = true;
    notifyListeners();

    // Simular delay de red
    await Future.delayed(const Duration(milliseconds: 800));

    try {
      // Buscar usuario
      final usuario = _usuarios.firstWhere(
        (user) => user['email'] == email && user['password'] == password,
        orElse: () => {},
      );

      if (usuario.isNotEmpty) {
        _usuarioActual = Map<String, dynamic>.from(usuario);
        _estaLogueado = true;
        
        // Guardar en SharedPreferences (simulado)
        _guardarSesion(usuario);
        
        _cargando = false;
        notifyListeners();
        return true;
      } else {
        throw Exception('Credenciales incorrectas');
      }
    } catch (e) {
      _cargando = false;
      notifyListeners();
      rethrow;
    }
  }

  // Registro simple
  Future<bool> registrar(String nombre, String email, String password) async {
    _cargando = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 800));

    try {
      // Verificar si el email ya existe
      final emailExiste = _usuarios.any((user) => user['email'] == email);
      if (emailExiste) {
        throw Exception('El email ya está registrado');
      }

      // Crear nuevo usuario
      final nuevoUsuario = {
        'id': _usuarios.length + 1,
        'nombre': nombre,
        'email': email,
        'password': password,
        'rol': 'barbero', // Por defecto todos son barberos
        'telefono': '',
        'fechaRegistro': DateTime.now().toIso8601String(),
      };

      // Agregar a la lista
      _usuarios.add(nuevoUsuario);

      // Auto-login después del registro
      _usuarioActual = Map<String, dynamic>.from(nuevoUsuario);
      _estaLogueado = true;
      _guardarSesion(nuevoUsuario);

      _cargando = false;
      notifyListeners();
      return true;
    } catch (e) {
      _cargando = false;
      notifyListeners();
      rethrow;
    }
  }

  // Cerrar sesión
  Future<void> logout() async {
    _usuarioActual = null;
    _estaLogueado = false;
    
    // Limpiar sesión guardada
    _limpiarSesion();
    
    notifyListeners();
  }

  // Verificar si hay sesión guardada (al iniciar la app)
  Future<void> verificarSesion() async {
    _cargando = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 500));

    try {
      // En una app real, aquí leerías de SharedPreferences
      // Para este ejemplo, no hacemos auto-login
      _cargando = false;
      notifyListeners();
    } catch (e) {
      _cargando = false;
      notifyListeners();
    }
  }

  // Métodos privados para simular almacenamiento
  void _guardarSesion(Map<String, dynamic> usuario) {
    // En una app real, usarías SharedPreferences
    print('Sesión guardada para: ${usuario['email']}');
  }

  void _limpiarSesion() {
    print('Sesión limpiada');
  }
}