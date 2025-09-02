import 'dart:async';
import 'package:flutter/material.dart';
import 'package:buscador_empleados/components/notification_badge.dart';
import 'package:buscador_empleados/components/notification_list.dart';
import 'package:buscador_empleados/services/notification_service.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final NotificationService _notificationService = NotificationService();
  late final Timer _timer;
  int _counter = 0;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      _counter++;
      _notificationService.addNotification(_counter);
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _notificationService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notificaciones en tiempo real'),
        actions: [NotificationBadge(notificationService: _notificationService)],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Notificaciones recibidas:', style: TextStyle(fontSize: 20)),
            NotificationList(notificationService: _notificationService),
          ],
        ),
      ),
    );
  }
}
