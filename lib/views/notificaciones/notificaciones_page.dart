import 'package:flutter/material.dart';
import 'package:barberia_app/routes/app_routes.dart';

class NotificacionesPage extends StatelessWidget {
  const NotificacionesPage({super.key});

  @override
  Widget build(BuildContext context) {
    const moduleColor = Color(0xFF05A2FF);

    final notificaciones = [
      {
        'titulo': 'Cita Confirmada',
        'mensaje': 'Tu cita con Juan Pérez ha sido confirmada para mañana a las 10:00 AM',
        'hora': 'Hace 5 minutos',
        'icono': Icons.calendar_today,
        'color': Colors.green,
        'leida': false,
      },
      {
        'titulo': 'Producto Bajo Stock',
        'mensaje': 'Aceite para Barba está por debajo del stock mínimo (5 unidades restantes)',
        'hora': 'Hace 2 horas',
        'icono': Icons.warning,
        'color': Colors.orange,
        'leida': false,
      },
      {
        'titulo': 'Nuevo Cliente Registrado',
        'mensaje': 'Pedro Martínez se ha registrado como nuevo cliente',
        'hora': 'Hace 1 día',
        'icono': Icons.person_add,
        'color': const Color(0xFFE80280),
        'leida': true,
      },
      {
        'titulo': 'Recordatorio de Cita',
        'mensaje': 'Tienes una cita con María García hoy a las 3:00 PM',
        'hora': 'Hace 2 días',
        'icono': Icons.notifications,
        'color': const Color(0xFF56218B),
        'leida': true,
      },
      {
        'titulo': 'Pago Completado',
        'mensaje': 'El pago de la cita de Carlos López ha sido procesado exitosamente',
        'hora': 'Hace 3 días',
        'icono': Icons.payment,
        'color': const Color(0xFF05A2FF),
        'leida': true,
      },
      {
        'titulo': 'Resumen Semanal Generado',
        'mensaje': 'El resumen de ganancias de la semana ha sido generado',
        'hora': 'Hace 5 días',
        'icono': Icons.summarize,
        'color': const Color(0xFFFF814E),
        'leida': true,
      },
    ];

    final noLeidas = notificaciones.where((n) => !(n['leida'] as bool)).length;

    return Scaffold(
      backgroundColor: const Color(0xFFECEFF4),
      appBar: AppBar(
        title: const Text('Notificaciones'),
        backgroundColor: moduleColor,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.checklist),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Marcar todas como leídas'),
                  content: const Text('¿Marcar todas las notificaciones como leídas?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancelar'),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Todas las notificaciones marcadas como leídas'),
                            backgroundColor: Colors.green,
                          ),
                        );
                      },
                      child: const Text('Marcar todas'),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Encabezado de notificaciones
          Container(
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  moduleColor.withOpacity(0.1),
                  moduleColor.withOpacity(0.05),
                ],
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF05A2FF),
                        Color(0xFF56218B),
                      ],
                    ),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.notifications_active,
                    color: Colors.white,
                    size: 30,
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '$noLeidas notificaciones no leídas',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF333333),
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Mantente al día con las actividades',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('Limpiar notificaciones'),
                        content: const Text('¿Eliminar todas las notificaciones leídas?'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Cancelar'),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Notificaciones leídas eliminadas'),
                                  backgroundColor: Colors.green,
                                ),
                              );
                            },
                            child: const Text('Limpiar'),
                          ),
                        ],
                      ),
                    );
                  },
                  child: const Text(
                    'Limpiar',
                    style: TextStyle(color: Color(0xFF05A2FF)),
                  ),
                ),
              ],
            ),
          ),
          
          // Lista de notificaciones
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: notificaciones.length,
              itemBuilder: (context, index) {
                final notif = notificaciones[index];
                return _buildNotificacionCard(notif, index, context); // Pasar context aquí
              },
            ),
          ),
        ],
      ),
    );
  }

  // Agregar BuildContext como parámetro
  Widget _buildNotificacionCard(Map<String, dynamic> notif, int index, BuildContext context) {
    final isLeida = notif['leida'] as bool;
    final color = notif['color'] as Color;
    final icon = notif['icono'] as IconData;
    final titulo = notif['titulo'] as String;
    final mensaje = notif['mensaje'] as String;
    final hora = notif['hora'] as String;

    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      color: isLeida ? Colors.white : const Color(0xFFF0F9FF),
      child: InkWell(
        borderRadius: BorderRadius.circular(15),
        onTap: () {
          // Acción al tocar la notificación - ahora context está disponible
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Notificación: $titulo'),
              backgroundColor: color,
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Icono de la notificación
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: color.withOpacity(0.3)),
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 28,
                ),
              ),
              const SizedBox(width: 20),
              
              // Contenido de la notificación
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            titulo,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: isLeida ? Colors.black : color,
                            ),
                          ),
                        ),
                        if (!isLeida)
                          Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.red.withOpacity(0.5),
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      mensaje,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Icon(
                          Icons.access_time,
                          size: 14,
                          color: Colors.grey[500],
                        ),
                        const SizedBox(width: 6),
                        Text(
                          hora,
                          style: TextStyle(
                            color: Colors.grey[500],
                            fontSize: 12,
                          ),
                        ),
                        const Spacer(),
                        if (!isLeida)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: color.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: color.withOpacity(0.3)),
                            ),
                            child: Text(
                              'NUEVO',
                              style: TextStyle(
                                color: color,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}