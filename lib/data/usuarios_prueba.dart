class UsuariosPrueba {
  static final List<Map<String, dynamic>> usuarios = [
    {
      'id': 1,
      'nombre': 'Administrador Principal',
      'email': 'admin@barberia.com',
      'password': 'admin123',
      'rol': 'admin',
      'telefono': '+52 55 1234 5678',
      'fechaRegistro': '2024-01-15',
      'avatar': 'AP',
    },
    {
      'id': 2,
      'nombre': 'Carlos Barbero',
      'email': 'barbero1@barberia.com',
      'password': 'barbero123',
      'rol': 'barbero',
      'telefono': '+52 55 9876 5432',
      'fechaRegistro': '2024-02-01',
      'avatar': 'CB',
    },
    {
      'id': 3,
      'nombre': 'Ana Estilista',
      'email': 'ana@barberia.com',
      'password': 'ana123',
      'rol': 'barbero',
      'telefono': '+52 55 5555 5555',
      'fechaRegistro': '2024-02-15',
      'avatar': 'AE',
    },
  ];

  // Método para validar credenciales
  static Map<String, dynamic>? validarCredenciales(String email, String password) {
    try {
      return usuarios.firstWhere(
        (user) => user['email'] == email && user['password'] == password,
      );
    } catch (e) {
      return null;
    }
  }

  // Método para verificar si email existe
  static bool emailExiste(String email) {
    return usuarios.any((user) => user['email'] == email);
  }

  // Método para agregar usuario
  static Map<String, dynamic> agregarUsuario(
    String nombre,
    String email,
    String password,
  ) {
    final nuevoUsuario = {
      'id': usuarios.length + 1,
      'nombre': nombre,
      'email': email,
      'password': password,
      'rol': 'barbero',
      'telefono': '',
      'fechaRegistro': DateTime.now().toIso8601String(),
      'avatar': nombre.substring(0, 2).toUpperCase(),
    };
    
    usuarios.add(nuevoUsuario);
    return nuevoUsuario;
  }
}