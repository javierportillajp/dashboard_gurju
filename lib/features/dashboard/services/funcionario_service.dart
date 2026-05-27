import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/funcionario_model.dart';

class FuncionarioService {

  static Future<List<FuncionarioModel>>
      obtenerFuncionarios() async {

    try {

      final timestamp =
          DateTime.now()
              .millisecondsSinceEpoch;

      final url = Uri.parse(
        'https://raw.githubusercontent.com/javierportillajp/estados_funcionarios/main/funcionarios.json?v=$timestamp',
      );

      final client = http.Client();

      final request = http.Request(
        'GET',
        url,
      );

      request.headers.addAll({

        'Cache-Control':
            'no-cache, no-store, must-revalidate',

        'Pragma': 'no-cache',

        'Expires': '0',

        'Accept': 'application/json',

        'Connection': 'close',
      });

      final streamedResponse =
          await client.send(request);

      final response =
          await http.Response.fromStream(
        streamedResponse,
      );

      print(
        'STATUS CODE: ${response.statusCode}',
      );

      print(
        'URL USADA: $url',
      );

      print(
        'BODY: ${response.body.substring(0, 300)}',
      );

      if (response.statusCode == 200) {

        final List<dynamic> data =
            jsonDecode(response.body);

        return data
            .map(
              (e) =>
                  FuncionarioModel.fromJson(e),
            )
            .toList();
      }

      throw Exception(
        'Error cargando funcionarios',
      );

    } catch (e) {

      throw Exception(
        'Error de conexión: $e',
      );
    }
  }
}