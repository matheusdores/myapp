import 'package:http/http.dart' as http;
import 'dart:convert';

Future<void> leituraApi() async {
  // URL da sua API
  var url = Uri.parse('https://notas-api-qvzz.onrender.com/itens');

  try {
    var response = await http.get(url);

    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);



      // Verifica se é lista ou objeto único
      if (data is List) {
        for (var item in data) {
          print('Id: ${item['id']}');
          print('Descrição: ${item['descricao']}');
          print('Data Limite: ${item['dataLimite']}');
          print('Usuário Id: ${item['usuarioId']}');
          print('----------------------------');
        }
      } else if (data is Map) {
        print('Id: ${data['id']}');
        print('Descrição: ${data['descricao']}');
        print('Data Limite: ${data['dataLimite']}');
        print('Usuário Id: ${data['usuarioId']}');
      } else {
        print('Formato inesperado: $data');
      }
    } else {
      print('Erro: ${response.statusCode}');
    }
  } catch (e) {
    print('Erro na requisição: $e');
  }
}

