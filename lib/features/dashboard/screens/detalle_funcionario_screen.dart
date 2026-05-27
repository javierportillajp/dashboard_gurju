import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../models/funcionario_model.dart';

class DetalleFuncionarioScreen extends StatelessWidget {
  final FuncionarioModel funcionario;

  const DetalleFuncionarioScreen({super.key, required this.funcionario});

  bool get mostrarFechaLlegada {
    return funcionario.estado.trim().toUpperCase() != 'LABORANDO';
  }

  Future<void> llamarTelefono(String telefono) async {
    final numero = telefono.replaceAll(RegExp(r'[^0-9+]'), '');

    final Uri uri = Uri(
      scheme: 'tel',
      path: numero,
    );

    await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );
  }

  Future<void> abrirWhatsApp(String telefono) async {
    final numero = telefono.replaceAll(RegExp(r'[^0-9]'), '');

    final url = Uri.parse('https://wa.me/57$numero');

    await launchUrl(
      url,
      mode: LaunchMode.externalApplication,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF020B16),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF081120),
        centerTitle: true,
        title: Text(
          funcionario.dependenciaInterna,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            // =====================================
            // HEADER
            // =====================================
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF101A2C),
                    Color(0xFF172033),
                    Color(0xFF101A2C),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.35),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.blue.withOpacity(0.25),
                          Colors.blue.withOpacity(0.08),
                        ],
                      ),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.person,
                      color: Color(0xFF60A5FA),
                      size: 55,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    funcionario.nombre,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    funcionario.grado,
                    style: const TextStyle(
                      color: Color(0xFF60A5FA),
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 22),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: funcionario.estado == 'LABORANDO'
                          ? Colors.green.withOpacity(0.15)
                          : Colors.orange.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Text(
                      funcionario.estado,
                      style: TextStyle(
                        color: funcionario.estado == 'LABORANDO'
                            ? Colors.greenAccent
                            : Colors.orangeAccent,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // =====================================
            // DATOS
            // =====================================
            infoTile(
              titulo: 'Fecha de llegada',
              valor: funcionario.fechaLlegada,
              icono: Icons.calendar_month,
            ),

            infoTile(
              titulo: 'Cédula',
              valor: funcionario.cedula,
              icono: Icons.badge_outlined,
            ),

            infoTile(
              titulo: 'Cargo',
              valor: funcionario.cargo,
              icono: Icons.work_outline,
            ),

            infoTile(
              titulo: 'Dependencia',
              valor: funcionario.dependencia,
              icono: Icons.account_tree_outlined,
            ),

            infoTile(
              titulo: 'Dependencia interna',
              valor: funcionario.dependenciaInterna,
              icono: Icons.apartment_outlined,
            ),

            // =====================================
            // TELEFONO + BOTON
            // =====================================
            Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFF172033),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(
                              Icons.phone,
                              color: Color(0xFF60A5FA),
                              size: 18,
                            ),
                            SizedBox(width: 8),
                            Text(
                              'Teléfono',
                              style: TextStyle(
                                color: Color(0xFF60A5FA),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          funcionario.telefono,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // LLAMAR
                      GestureDetector(
                        onTap: () {
                          llamarTelefono(funcionario.telefono);
                        },
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.green.withOpacity(0.15),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.call,
                            color: Colors.greenAccent,
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      // WHATSAPP
                      GestureDetector(
                        onTap: () {
                          abrirWhatsApp(funcionario.telefono);
                        },
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.green.withOpacity(0.15),
                            shape: BoxShape.circle,
                          ),
                          child: const FaIcon(
                            FontAwesomeIcons.whatsapp,
                            color: Colors.greenAccent,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            infoTile(
              titulo: 'Dirección',
              valor: funcionario.direccion,
              icono: Icons.location_on_outlined,
            ),

            infoTile(
              titulo: 'Licencia',
              valor: funcionario.licencia,
              icono: Icons.credit_card,
            ),

            infoTile(
              titulo: 'Género',
              valor: funcionario.genero,
              icono: Icons.person_outline,
            ),

            if (mostrarFechaLlegada)
              infoTile(
                titulo: 'fecha fin estado',
                valor: funcionario.fechaFinEstado,
                icono: Icons.calendar_month,
              ),
          ],
        ),
      ),
    );
  }

  Widget infoTile({
    required String titulo,
    required String valor,
    required IconData icono,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF172033),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.12), blurRadius: 10),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icono, color: const Color(0xFF60A5FA), size: 18),
              const SizedBox(width: 8),
              Text(
                titulo,
                style: const TextStyle(
                  color: Color(0xFF60A5FA),
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            valor.isEmpty ? 'No disponible' : valor,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 15,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
