import 'package:flutter/material.dart';
import 'package:buscador_empleados/services/notification_service.dart';

class NotificationBadge extends StatelessWidget {
  final NotificationService notificationService;

  const NotificationBadge({
    super.key,
    required this.notificationService,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<int>(
      stream: notificationService.notificationStream,
      initialData: 0,
      builder: (context, snapshot) {
        final total = snapshot.data ?? 0;
        return Padding(
          padding: const EdgeInsets.only(right: 20.0, top: 16.0),
          child: Badge(
            label: Text('$total'),
            child: const Icon(Icons.notifications),
          ),
        );
      },
    );
  }
}
