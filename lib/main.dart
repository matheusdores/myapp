import 'package:flutter/material.dart';
import 'package:consulta_api/login_screen.dart';
import 'package:consulta_api/api_screen.dart';
import 'package:consulta_api/notes_screen.dart'; // ✅ Import da tela de notas

void main() {
  runApp(const ConsultaApiApp());
}

class ConsultaApiApp extends StatelessWidget {
  const ConsultaApiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Consulta API',
      theme: ThemeData(primarySwatch: Colors.blue),

      // 👇 Você pode trocar entre telas aqui
      // home: const LoginScreen(),
      // home: const ApiScreen(),
      //
      home: const LoginScreen(),
    );
  }
}
