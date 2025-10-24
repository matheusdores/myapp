import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiScreen extends StatefulWidget {
  const ApiScreen({super.key});

  @override
  State<ApiScreen> createState() => _ApiScreenState();
}

class _ApiScreenState extends State<ApiScreen> {
  final TextEditingController _idController = TextEditingController();
  String _resultado = '';

  Future<void> buscarUsuario() async {
    final id = _idController.text.trim();

    if (id.isEmpty) {
      setState(() => _resultado = '⚠️ Digite um ID!');
      return;
    }

    final url = Uri.parse('https://notas-api-qvzz.onrender.com/usuarios/$id');

    try {
      final resposta = await http.get(url);

      if (resposta.statusCode == 200) {
        final dados = json.decode(resposta.body);

        setState(() {
          _resultado = '''
✅ Usuário encontrado:

ID: ${dados['id']}
Nome: ${dados['nome']}
Email: ${dados['email']}
''';
        });
      } else if (resposta.statusCode == 404) {
        setState(() => _resultado = '❌ Usuário não encontrado (404)');
      } else {
        setState(() => _resultado = 'Erro ${resposta.statusCode}: ${resposta.reasonPhrase}');
      }
    } catch (e) {
      setState(() => _resultado = 'Erro de conexão: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Consulta de Usuário')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _idController,
              decoration: const InputDecoration(
                labelText: 'ID do usuário',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: buscarUsuario,
              child: const Text('Buscar'),
            ),
            const SizedBox(height: 20),
            Text(
              _resultado,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
 