import 'package:flutter/material.dart';
import 'package:barberia_app/models/servicio_model.dart';
import 'package:barberia_app/routes/app_routes.dart';

class ServicioFormPage extends StatefulWidget {
  const ServicioFormPage({super.key});

  @override
  State<ServicioFormPage> createState() => _ServicioFormPageState();
}

class _ServicioFormPageState extends State<ServicioFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _nombreController = TextEditingController();
  final _descripcionController = TextEditingController();
  final _precioController = TextEditingController();
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _cargarDatosDesdeArgumentos();
    });
  }

  void _cargarDatosDesdeArgumentos() {
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args != null && args is ServicioModel) {
      _cargarDatosServicio(args);
      _isEditing = true;
      if (mounted) {
        setState(() {});
      }
    }
  }

  void _cargarDatosServicio(ServicioModel servicio) {
    _nombreController.text = servicio.nombre;
    _descripcionController.text = servicio.descripcion ?? '';
    _precioController.text = servicio.precio.toString();
  }

  @override
  Widget build(BuildContext context) {
    const moduleColor = Color(0xFFFF814E);

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Editar Servicio' : 'Nuevo Servicio'),
        backgroundColor: const Color(0xFFFF814E),
        foregroundColor: Colors.white,
        actions: _isEditing
            ? [
                IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('Eliminar Servicio'),
                        content: const Text('¿Estás seguro?'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Cancelar'),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);
                              Navigator.pop(context);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                            ),
                            child: const Text('Eliminar'),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ]
            : null,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ✅ BANNER DE EDICIÓN (igual al de citas)
              if (_isEditing)
                Container(
                  padding: const EdgeInsets.all(15),
                  margin: const EdgeInsets.only(bottom: 20),
                  decoration: BoxDecoration(
                    color: moduleColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFFF814E).withOpacity(0.3)),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.edit, color: const Color(0xFFFF814E), size: 20),
                      const SizedBox(width: 10),
                      const Text(
                        'Estás editando un servicio existente',
                        style: TextStyle(
                          color: Color(0xFF333333),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),

              // ✅ Banner para creación
              if (!_isEditing)
                Container(
                  padding: const EdgeInsets.all(20),
                  margin: const EdgeInsets.only(bottom: 20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        const Color(0xFFFF814E).withOpacity(0.1),
                        const Color(0xFFFF814E).withOpacity(0.05),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.info_outline, color: moduleColor, size: 24),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Completa la información del nuevo servicio',
                          style: TextStyle(
                            color: const Color(0xFFFF814E), 
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

              // Formulario
              Card(
                elevation: 6,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(25),
                  child: Column(
                    children: [
                      _buildTextField(
                        controller: _nombreController,
                        label: 'Nombre del servicio',
                        icon: Icons.construction,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Ingresa el nombre del servicio';
                          }
                          if (value.length < 3) {
                            return 'El nombre debe tener al menos 3 caracteres';
                          }
                          return null;
                        },
                      ),
                      
                      const SizedBox(height: 25),
                      
                      _buildTextArea(
                        controller: _descripcionController,
                        label: 'Descripción',
                        icon: Icons.description,
                      ),
                      
                      const SizedBox(height: 25),
                      
                      _buildTextField(
                        controller: _precioController,
                        label: 'Precio (\$)',
                        icon: Icons.attach_money,
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Ingresa el precio del servicio';
                          }
                          if (double.tryParse(value) == null) {
                            return 'Ingresa un precio válido';
                          }
                          final precio = double.tryParse(value);
                          if (precio != null && precio <= 0) {
                            return 'El precio debe ser mayor a 0';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 30),
              
              // Botones de acción
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                _isEditing 
                                  ? 'Servicio actualizado correctamente'
                                  : 'Servicio creado correctamente',
                              ),
                              backgroundColor: Colors.green,
                            ),
                          );
                          Navigator.pop(context);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFF814E),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 4,
                      ),
                      child: Text(
                        _isEditing ? 'Actualizar Servicio' : 'Crear Servicio',
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        side: BorderSide(color: const Color(0xFFFF814E)),
                      ),
                      child: Text(
                        'Cancelar',
                        style: TextStyle(color: const Color(0xFFFF814E)),
                      ),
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

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 22, color: const Color(0xFFFF814E)),
            const SizedBox(width: 10),
            Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 15,
                color: Color(0xFF333333),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFFF814E), width: 2),
            ),
            contentPadding: const EdgeInsets.all(18),
            hintText: 'Ingresa $label',
            hintStyle: TextStyle(color: Colors.grey.shade500),
          ),
          validator: validator,
        ),
      ],
    );
  }

  Widget _buildTextArea({
    required TextEditingController controller,
    required String label,
    required IconData icon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 22, color: const Color(0xFFFF814E)),
            const SizedBox(width: 10),
            Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 15,
                color: Color(0xFF333333),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(12),
          ),
          child: TextFormField(
            controller: controller,
            maxLines: 4,
            decoration: const InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsets.all(18),
              hintText: 'Describe el servicio en detalle...',
              hintStyle: TextStyle(color: Colors.grey),
            ),
          ),
        ),
      ],
    );
  }
}