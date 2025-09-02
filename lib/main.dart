import 'package:flutter/material.dart';
import 'package:buscador_empleados/screens/counter_screen.dart';
import 'package:buscador_empleados/screens/notification_screen.dart';
import 'package:buscador_empleados/screens/employee_search_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'StreamController Demos',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: false,
      ),
      home: const MenuScreen(),
      routes: {
        '/counter': (_) => const CounterScreen(),
        '/notification': (_) => const NotificationScreen(),
        '/employee-search': (_) => const EmployeeSearchScreen(),
      },
    );
  }
}

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Menú')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/counter'),
              child: const Text('Example counter'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/notification'),
              child: const Text('Example notification'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/employee-search'),
              child: const Text('Employee search (API + debounce)'),
            ),
          ],
        ),
      ),
    );
  }
}
