import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/parte_model.dart';

class ParteService {
  static const String url =
      'https://raw.githubusercontent.com/javierportillajp/estados_funcionarios/refs/heads/main/parte.json';

  static Future<ParteModel> obtenerParte() async {
    final response = await http.get(
      Uri.parse(url),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return ParteModel.fromJson(data);
    } else {
      throw Exception(
        'Error cargando PARTE',
      );
    }
  }
}
