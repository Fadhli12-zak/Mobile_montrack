import 'package:flutter/material.dart';
import 'routes.dart';

Future<void> main() async {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: AppRoutes.layout,
      routes: AppRoutes.routes,
    );
  }
}
