import 'package:flutter/material.dart';
import 'package:buscador_empleados/services/notification_service.dart';

class NotificationList extends StatelessWidget {
  final NotificationService notificationService;

  const NotificationList({super.key, required this.notificationService});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<int>(
      stream: notificationService.notificationStream,
      initialData: 0,
      builder: (context, snapshot) {
        final total = snapshot.data ?? 0;
        return Text(
          'Total de notificaciones: $total',
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        );
      },
    );
  }
}
