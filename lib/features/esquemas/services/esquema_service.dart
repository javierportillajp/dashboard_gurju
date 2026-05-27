import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/esquema_model.dart';

class EsquemaService {
  static Future<List<EsquemaModel>> obtenerEsquemas() async {
    final response = await http.get(
      Uri.parse(
        'https://raw.githubusercontent.com/javierportillajp/estados_funcionarios/main/esquemas.json',
      ),
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);

      return data
          .map(
            (e) => EsquemaModel.fromJson(e),
          )
          .toList();
    } else {
      throw Exception(
        'Error cargando esquemas',
      );
    }
  }
}
