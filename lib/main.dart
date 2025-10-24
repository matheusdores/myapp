import 'package:flutter/material.dart';
import 'api_screen.dart';

void main() {
  runApp(const ConsultaApiApp());
}

class ConsultaApiApp extends StatelessWidget {
  const ConsultaApiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Consulta API',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ApiScreen(),
    );
  }
}
