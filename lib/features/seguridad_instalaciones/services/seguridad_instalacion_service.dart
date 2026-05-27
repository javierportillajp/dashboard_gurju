import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/seguridad_instalacion_model.dart';

class SeguridadInstalacionService {
  static Future<List<SeguridadInstalacionModel>> obtenerInstalaciones() async {
    final timestamp = DateTime.now().millisecondsSinceEpoch;

    final url = Uri.parse(
      'https://raw.githubusercontent.com/javierportillajp/estados_funcionarios/main/funcionarios.json?v=$timestamp',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);

      // =====================================
      // MAPEAR JSON
      // =====================================

      final funcionarios = data.map((json) {
        return SeguridadInstalacionModel.fromJson(json);
      }).toList();

      // =====================================
      // DEPENDENCIAS PERMITIDAS
      // =====================================

      const dependenciasPermitidas = [
        'GUARDIA',
        'CONTRALORÍA_CONV',
        'TRIJU',
        'SALA_ESPECIAL',
        'JEP_CONV',
        'CONTRA_CONV',
      ];

      // =====================================
      // FILTRAR SOLO SEGURIDAD INSTALACIONES
      // =====================================

      return funcionarios.where((f) {
        return dependenciasPermitidas.contains(
          f.dependenciaInterna.trim(),
        );
      }).toList();
    } else {
      throw Exception(
        'Error cargando funcionarios',
      );
    }
  }
}
