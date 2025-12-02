import 'package:flutter/material.dart';
import 'package:barberia_app/models/cita_model.dart';
import 'package:barberia_app/routes/app_routes.dart';

class CitaFormPage extends StatefulWidget {
  const CitaFormPage({super.key});

  @override
  State<CitaFormPage> createState() => _CitaFormPageState();
}

class _CitaFormPageState extends State<CitaFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _notasController = TextEditingController();
  
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  String? _selectedCliente;
  String? _selectedServicio;
  String? _selectedEstado;
  bool _isEditing = false;

  final List<Map<String, dynamic>> _clientes = [
    {'id': 1, 'nombre': 'Juan Pérez'},
    {'id': 2, 'nombre': 'María García'},
    {'id': 3, 'nombre': 'Carlos López'},
  ];

  final List<Map<String, dynamic>> _servicios = [
    {'id': 1, 'nombre': 'Corte de Cabello', 'precio': 150.0},
    {'id': 2, 'nombre': 'Afeitado de Barba', 'precio': 100.0},
    {'id': 3, 'nombre': 'Corte y Barba', 'precio': 220.0},
  ];

  final List<String> _estados = [
    'pendiente',
    'completada',
    'cancelada',
  ];

  @override
  void initState() {
    super.initState();
    
    // ✅ CORREGIDO: Usar WidgetsBinding para esperar que el contexto esté listo
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _cargarDatosDesdeArgumentos();
    });
  }

  void _cargarDatosDesdeArgumentos() {
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args != null && args is CitaModel) {
      _cargarDatosCita(args);
      _isEditing = true;
    } else {
      // Estado por defecto para nuevas citas
      _selectedEstado = 'pendiente';
    }
  }

  void _cargarDatosCita(CitaModel cita) {
    setState(() {
      _selectedDate = cita.fecha;
      _selectedTime = TimeOfDay.fromDateTime(cita.fecha);
      _selectedCliente = cita.clienteNombre;
      _selectedServicio = cita.servicioNombre;
      _selectedEstado = cita.estado;
      _notasController.text = cita.notas ?? '';
    });
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    
    if (picked != null) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  Color _getEstadoColor(String estado) {
    switch (estado) {
      case 'completada':
        return Colors.green;
      case 'cancelada':
        return Colors.red;
      default:
        return const Color(0xFFFF814E);
    }
  }

  @override
  Widget build(BuildContext context) {
    const moduleColor = Color(0xFF05A2FF);

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Editar Cita' : 'Nueva Cita'),
        backgroundColor: moduleColor,
        foregroundColor: Colors.white,
        actions: _isEditing
            ? [
                IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('Eliminar Cita'),
                        content: const Text('¿Estás seguro de que deseas eliminar esta cita?'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Cancelar'),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              // Aquí iría la lógica para eliminar
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Cita eliminada correctamente'),
                                  backgroundColor: Colors.green,
                                ),
                              );
                              Navigator.pop(context); // Cerrar diálogo
                              Navigator.pop(context); // Volver a la lista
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
              // Banner informativo
              if (_isEditing)
                Container(
                  padding: const EdgeInsets.all(15),
                  margin: const EdgeInsets.only(bottom: 20),
                  decoration: BoxDecoration(
                    color: moduleColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: moduleColor.withOpacity(0.3)),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.edit, color: moduleColor, size: 20),
                      const SizedBox(width: 10),
                      const Text(
                        'Estás editando una cita existente',
                        style: TextStyle(
                          color: Color(0xFF333333),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),

              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      _buildFormField(
                        label: 'Cliente',
                        icon: Icons.person,
                        child: DropdownButtonFormField<String>(
                          value: _selectedCliente,
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            hintText: 'Seleccionar cliente',
                          ),
                          items: _clientes
                              .map((cliente) => DropdownMenuItem<String>(
                                    value: cliente['nombre'],
                                    child: Text(cliente['nombre']),
                                  ))
                              .toList(),
                          onChanged: (value) {
                            setState(() {
                              _selectedCliente = value;
                            });
                          },
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Selecciona un cliente';
                            }
                            return null;
                          },
                        ),
                      ),
                      
                      const SizedBox(height: 20),
                      
                      _buildFormField(
                        label: 'Servicio',
                        icon: Icons.cut,
                        child: DropdownButtonFormField<String>(
                          value: _selectedServicio,
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            hintText: 'Seleccionar servicio',
                          ),
                          items: _servicios
                              .map((servicio) => DropdownMenuItem<String>(
                                    value: servicio['nombre'],
                                    child: Text(servicio['nombre']),
                                  ))
                              .toList(),
                          onChanged: (value) {
                            setState(() {
                              _selectedServicio = value;
                            });
                          },
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Selecciona un servicio';
                            }
                            return null;
                          },
                        ),
                      ),
                      
                      const SizedBox(height: 20),
                      
                      Row(
                        children: [
                          Expanded(
                            child: _buildFormField(
                              label: 'Fecha',
                              icon: Icons.calendar_today,
                              child: InkWell(
                                onTap: () => _selectDate(context),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                  child: Text(
                                    _selectedDate == null
                                        ? 'Seleccionar fecha'
                                        : '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
                                    style: TextStyle(
                                      color: _selectedDate == null
                                          ? Colors.grey.shade400
                                          : const Color(0xFF2E3440),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 20),
                          Expanded(
                            child: _buildFormField(
                              label: 'Hora',
                              icon: Icons.access_time,
                              child: InkWell(
                                onTap: () => _selectTime(context),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                  child: Text(
                                    _selectedTime == null
                                        ? 'Seleccionar hora'
                                        : _selectedTime!.format(context),
                                    style: TextStyle(
                                      color: _selectedTime == null
                                          ? Colors.grey.shade400
                                          : const Color(0xFF2E3440),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      
                      const SizedBox(height: 20),
                      
                      // ✅ NUEVO: Selector de Estado (solo visible en edición)
                      if (_isEditing) ...[
                        _buildFormField(
                          label: 'Estado',
                          icon: Icons.info,
                          child: DropdownButtonFormField<String>(
                            value: _selectedEstado,
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              hintText: 'Seleccionar estado',
                            ),
                            items: _estados
                                .map((estado) => DropdownMenuItem<String>(
                                      value: estado,
                                      child: Row(
                                        children: [
                                          Container(
                                            width: 12,
                                            height: 12,
                                            decoration: BoxDecoration(
                                              color: _getEstadoColor(estado),
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          Text(
                                            estado[0].toUpperCase() + estado.substring(1),
                                            style: TextStyle(
                                              color: _getEstadoColor(estado),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ))
                                .toList(),
                            onChanged: (value) {
                              setState(() {
                                _selectedEstado = value;
                              });
                            },
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Selecciona un estado';
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(height: 20),
                      ],
                      
                      _buildFormField(
                        label: 'Notas',
                        icon: Icons.note,
                        child: TextFormField(
                          controller: _notasController,
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            hintText: 'Notas adicionales...',
                          ),
                          maxLines: 3,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 30),
              
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          if (_selectedDate == null || _selectedTime == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Por favor selecciona fecha y hora'),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }
                          
                          // Crear objeto de cita
                          final nuevaCita = CitaModel(
                            id: _isEditing ? 1 : 0, // ID temporal
                            clienteId: _clientes
                                .firstWhere((c) => c['nombre'] == _selectedCliente)['id'],
                            servicioId: _servicios
                                .firstWhere((s) => s['nombre'] == _selectedServicio)['id'],
                            fecha: DateTime(
                              _selectedDate!.year,
                              _selectedDate!.month,
                              _selectedDate!.day,
                              _selectedTime!.hour,
                              _selectedTime!.minute,
                            ),
                            precioTotal: _servicios
                                .firstWhere((s) => s['nombre'] == _selectedServicio)['precio'],
                            estado: _selectedEstado ?? 'pendiente',
                            notas: _notasController.text.isNotEmpty 
                                ? _notasController.text 
                                : null,
                            clienteNombre: _selectedCliente,
                            servicioNombre: _selectedServicio,
                          );
                          
                          // Mostrar mensaje de éxito
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                _isEditing 
                                  ? 'Cita actualizada correctamente'
                                  : 'Cita creada correctamente',
                              ),
                              backgroundColor: Colors.green,
                            ),
                          );
                          
                          // Navegar de vuelta
                          Navigator.pop(context, nuevaCita);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: moduleColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 4,
                      ),
                      child: Text(
                        _isEditing ? 'Actualizar Cita' : 'Crear Cita',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        side: const BorderSide(color: Colors.grey),
                      ),
                      child: const Text(
                        'Cancelar',
                        style: TextStyle(color: Colors.grey),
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

  Widget _buildFormField({
    required String label,
    required IconData icon,
    required Widget child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 20, color: const Color(0xFF05A2FF)),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Color(0xFF333333),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: child,
        ),
      ],
    );
  }
}