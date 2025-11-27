import 'package:flutter/material.dart';
import 'package:barberia_app/models/cita_model.dart';
import 'package:barberia_app/routes/app_routes.dart';

class CitaFormPage extends StatelessWidget {
  const CitaFormPage({super.key});

  @override
  Widget build(BuildContext context) {
    final CitaModel? cita = ModalRoute.of(context)?.settings.arguments as CitaModel?;
    final bool isEditing = cita != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Editar Cita' : 'Nueva Cita'),
        actions: [
          if (isEditing)
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {
                _showDeleteDialog(context);
              },
            ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _CitaForm(cita: cita),
      ),
    );
  }

  void _showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar Cita'),
        content: const Text('¿Estás seguro de que quieres eliminar esta cita?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Cerrar dialog
              Navigator.pop(context); // Regresar a lista
              // Aquí iría la lógica para eliminar
            },
            child: const Text('Eliminar', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}

class _CitaForm extends StatefulWidget {
  final CitaModel? cita;
  
  const _CitaForm({this.cita});
  
  @override
  State<_CitaForm> createState() => _CitaFormState();
}

class _CitaFormState extends State<_CitaForm> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        // Aquí irían los campos del formulario
        Text('Formulario de Cita - ${widget.cita?.id ?? "Nueva"}'),
        
        const SizedBox(height: 20),
        
        ElevatedButton(
          onPressed: () {
            // Guardar lógica
            Navigator.pop(context); // Regresar a lista después de guardar
          },
          child: const Text('Guardar Cita'),
        ),
        
        TextButton(
          onPressed: () {
            Navigator.pop(context); // Regresar sin guardar
          },
          child: const Text('Cancelar'),
        ),
      ],
    );
  }
}