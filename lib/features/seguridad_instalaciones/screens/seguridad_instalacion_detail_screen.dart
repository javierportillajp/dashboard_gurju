import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/seguridad_instalacion_model.dart';

class SeguridadInstalacionDetailScreen extends StatelessWidget {
  final SeguridadInstalacionModel funcionario;

  const SeguridadInstalacionDetailScreen({
    super.key,
    required this.funcionario,
  });

  // =====================================
  // LLAMAR
  // =====================================

  Future<void> llamarTelefono(String telefono) async {
    final numero = telefono.replaceAll(
      RegExp(r'[^0-9+]'),
      '',
    );

    final Uri uri = Uri(
      scheme: 'tel',
      path: numero,
    );

    await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );
  }

  // =====================================
  // WHATSAPP
  // =====================================

  Future<void> abrirWhatsApp(String telefono) async {
    final numero = telefono.replaceAll(
      RegExp(r'[^0-9]'),
      '',
    );

    final url = Uri.parse(
      'https://wa.me/57$numero',
    );

    await launchUrl(
      url,
      mode: LaunchMode.externalApplication,
    );
  }

  // =====================================
  // CARD INFO
  // =====================================

  Widget infoTile({
    required IconData icono,
    required String titulo,
    required String valor,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(
        bottom: 16,
      ),
      padding: const EdgeInsets.all(
        18,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF172033),
        borderRadius: BorderRadius.circular(
          24,
        ),
        border: Border.all(
          color: Colors.white10,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF2563EB),
                  Color(0xFF1D4ED8),
                ],
              ),
            ),
            child: Icon(
              icono,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titulo,
                  style: const TextStyle(
                    color: Color(0xFF60A5FA),
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  valor.isEmpty ? 'NO REGISTRA' : valor,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =====================================
  // BUILD
  // =====================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF020B1C),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // =====================================
              // HEADER
              // =====================================

              Container(
                width: double.infinity,
                padding: const EdgeInsets.only(
                  top: 24,
                  left: 24,
                  right: 24,
                  bottom: 30,
                ),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFF020617),
                      Color(0xFF031B34),
                    ],
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(34),
                    bottomRight: Radius.circular(34),
                  ),
                ),
                child: Column(
                  children: [
                    // BOTON ATRAS

                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.pop(
                              context,
                            );
                          },
                          child: Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: Colors.white10,
                              borderRadius: BorderRadius.circular(
                                16,
                              ),
                            ),
                            child: const Icon(
                              Icons.arrow_back,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),

                    // FOTO

                    Container(
                      width: 110,
                      height: 110,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFF2563EB),
                            Color(0xFF0F172A),
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.blue.withOpacity(
                              0.35,
                            ),
                            blurRadius: 28,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.person,
                        color: Colors.white,
                        size: 56,
                      ),
                    ),

                    const SizedBox(height: 24),

                    // NOMBRE

                    Text(
                      funcionario.nombre,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    // GRADO

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white10,
                        borderRadius: BorderRadius.circular(
                          18,
                        ),
                      ),
                      child: Text(
                        funcionario.grado,
                        style: const TextStyle(
                          color: Color(0xFF60A5FA),
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          letterSpacing: 2,
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    // ESTADO

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: funcionario.estado == 'LABORANDO'
                            ? Colors.green.withOpacity(
                                0.15,
                              )
                            : Colors.orange.withOpacity(
                                0.15,
                              ),
                        borderRadius: BorderRadius.circular(
                          30,
                        ),
                      ),
                      child: Text(
                        funcionario.estado,
                        style: TextStyle(
                          color: funcionario.estado == 'LABORANDO'
                              ? Colors.greenAccent
                              : Colors.orangeAccent,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // =====================================
              // CONTENIDO
              // =====================================

              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    infoTile(
                      icono: Icons.badge_outlined,
                      titulo: 'CÉDULA',
                      valor: funcionario.cedula,
                    ),

                    infoTile(
                      icono: Icons.work_outline,
                      titulo: 'CARGO',
                      valor: funcionario.cargo,
                    ),

                    infoTile(
                      icono: Icons.apartment,
                      titulo: 'DEPENDENCIA INTERNA',
                      valor: funcionario.dependenciaInterna,
                    ),

                    infoTile(
                      icono: Icons.account_tree,
                      titulo: 'DEPENDENCIA',
                      valor: funcionario.dependencia,
                    ),

                    // =====================================
                    // TELEFONO
                    // =====================================

                    Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(
                        bottom: 16,
                      ),
                      padding: const EdgeInsets.all(
                        18,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(
                          0xFF172033,
                        ),
                        borderRadius: BorderRadius.circular(
                          24,
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'TELÉFONO',
                                  style: TextStyle(
                                    color: Color(
                                      0xFF60A5FA,
                                    ),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(
                                  height: 10,
                                ),
                                Text(
                                  funcionario.telefono,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              // LLAMAR

                              GestureDetector(
                                onTap: () {
                                  llamarTelefono(
                                    funcionario.telefono,
                                  );
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(
                                    14,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.green.withOpacity(
                                      0.15,
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.call,
                                    color: Colors.greenAccent,
                                  ),
                                ),
                              ),

                              const SizedBox(
                                width: 12,
                              ),

                              // WHATSAPP

                              GestureDetector(
                                onTap: () {
                                  abrirWhatsApp(
                                    funcionario.telefono,
                                  );
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(
                                    14,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.green.withOpacity(
                                      0.15,
                                    ),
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
                      icono: Icons.location_on,
                      titulo: 'DIRECCIÓN',
                      valor: funcionario.direccion,
                    ),

                    infoTile(
                      icono: Icons.credit_card,
                      titulo: 'LICENCIA',
                      valor: funcionario.licencia,
                    ),

                    infoTile(
                      icono: Icons.calendar_month,
                      titulo: 'FECHA LLEGADA',
                      valor: funcionario.fechaLlegada,
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
