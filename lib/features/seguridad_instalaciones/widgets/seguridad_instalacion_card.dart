import 'package:flutter/material.dart';

import '../models/seguridad_instalacion_model.dart';
import '../screens/seguridad_instalacion_detail_screen.dart';

class SeguridadInstalacionCard extends StatelessWidget {
  final SeguridadInstalacionModel funcionario;

  const SeguridadInstalacionCard({
    super.key,
    required this.funcionario,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => SeguridadInstalacionDetailScreen(
              funcionario: funcionario,
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(
          bottom: 14,
        ),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: const Color(0xFF0B1220),
          borderRadius: BorderRadius.circular(
            24,
          ),
          border: Border.all(
            color: Colors.white10,
          ),
        ),
        child: Row(
          children: [
            // =====================================
            // GRADO
            // =====================================

            Container(
              width: 62,
              height: 62,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF2563EB),
                    Color(0xFF1D4ED8),
                  ],
                ),
              ),
              child: Center(
                child: Text(
                  funcionario.grado,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),

            const SizedBox(width: 16),

            // =====================================
            // DATOS
            // =====================================

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    funcionario.nombre,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    funcionario.dependencia,
                    style: const TextStyle(
                      color: Colors.white60,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),

            // =====================================
            // FLECHA
            // =====================================

            const Icon(
              Icons.arrow_forward_ios,
              color: Colors.white38,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}
