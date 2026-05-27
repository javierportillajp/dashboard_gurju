import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../models/esquema_model.dart';

class EsquemaDetailScreen extends StatelessWidget {
  final EsquemaModel esquema;

  const EsquemaDetailScreen({
    super.key,
    required this.esquema,
  });

  // =========================================
  // LLAMAR
  // =========================================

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

  // =========================================
  // WHATSAPP
  // =========================================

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

  // =========================================
  // CARD DETALLE
  // =========================================

  Widget itemDetalle(
    IconData icono,
    String titulo,
    String valor,
  ) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(
        bottom: 16,
      ),
      padding: const EdgeInsets.all(
        18,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(
          24,
        ),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF0B1C33),
            Color(0xFF091626),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(
          color: Colors.white10,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(
              0.25,
            ),
            blurRadius: 18,
            offset: const Offset(
              0,
              8,
            ),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(
                16,
              ),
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
              size: 24,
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
                    color: Color(
                      0xFF60A5FA,
                    ),
                    fontSize: 12,
                    letterSpacing: 2,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
                Text(
                  valor.isEmpty ? 'NO REGISTRA' : valor,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    height: 1.4,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =========================================
  // CARD TELEFONO PREMIUM
  // =========================================

  Widget cardTelefono({
    required String titulo,
    required String telefono,
    required IconData icono,
    required VoidCallback onCall,
    required VoidCallback onWhatsapp,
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
        borderRadius: BorderRadius.circular(
          24,
        ),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF0B1C33),
            Color(0xFF091626),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(
          color: Colors.white10,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(
              0.25,
            ),
            blurRadius: 18,
            offset: const Offset(
              0,
              8,
            ),
          ),
        ],
      ),
      child: Row(
        children: [
          // =====================================
          // ICONO
          // =====================================

          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(
                16,
              ),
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

          // =====================================
          // TEXTO
          // =====================================

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titulo,
                  style: const TextStyle(
                    color: Color(
                      0xFF60A5FA,
                    ),
                    fontSize: 12,
                    letterSpacing: 2,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  telefono.isEmpty ? 'NO REGISTRA' : telefono,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          // =====================================
          // BOTONES
          // =====================================

          Row(
            children: [
              // LLAMAR

              GestureDetector(
                onTap: telefono.isEmpty ? null : onCall,
                child: Container(
                  padding: const EdgeInsets.all(
                    13,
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
                    size: 22,
                  ),
                ),
              ),

              const SizedBox(width: 12),

              // WHATSAPP

              GestureDetector(
                onTap: telefono.isEmpty ? null : onWhatsapp,
                child: Container(
                  padding: const EdgeInsets.all(
                    13,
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
                    size: 22,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(
        0xFF020B1C,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // =====================================
              // HEADER PREMIUM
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
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(
                      34,
                    ),
                    bottomRight: Radius.circular(
                      34,
                    ),
                  ),
                ),
                child: Column(
                  children: [
                    // =====================================
                    // BOTON ATRAS
                    // =====================================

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

                    const SizedBox(
                      height: 28,
                    ),

                    // =====================================
                    // ICONO
                    // =====================================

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
                            blurRadius: 30,
                            spreadRadius: 4,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.shield,
                        color: Colors.white,
                        size: 54,
                      ),
                    ),

                    const SizedBox(
                      height: 24,
                    ),

                    // =====================================
                    // NOMBRE
                    // =====================================

                    Text(
                      esquema.nombreCompleto,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),

                    const SizedBox(
                      height: 14,
                    ),

                    // =====================================
                    // CARGO
                    // =====================================

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(
                          18,
                        ),
                        color: Colors.white10,
                      ),
                      child: Text(
                        esquema.cargo,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Color(
                            0xFF60A5FA,
                          ),
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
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
                padding: const EdgeInsets.all(
                  20,
                ),
                child: Column(
                  children: [
                    itemDetalle(
                      Icons.apartment,
                      'DEPENDENCIA INTERNA',
                      esquema.dependenciaInterna,
                    ),

                    itemDetalle(
                      Icons.badge,
                      'CÉDULA',
                      esquema.cedulaProtegido,
                    ),

                    // =====================================
                    // TELEFONO PROTEGIDO
                    // =====================================

                    cardTelefono(
                      titulo: 'T. PROTEGIDO',
                      telefono: esquema.telefonoPer,
                      icono: Icons.phone,
                      onCall: () {
                        llamarTelefono(
                          esquema.telefonoPer,
                        );
                      },
                      onWhatsapp: () {
                        abrirWhatsApp(
                          esquema.telefonoPer,
                        );
                      },
                    ),

                    itemDetalle(
                      Icons.security,
                      'TIPO ESQUEMA',
                      esquema.tipoEsquema,
                    ),

                    itemDetalle(
                      Icons.groups,
                      'FUERZA EFECTIVA',
                      esquema.fuerzaEfectiva,
                    ),

                    itemDetalle(
                      Icons.warning_amber,
                      'RIESGO',
                      esquema.riesgo,
                    ),

                    itemDetalle(
                      Icons.shield,
                      'CENIR',
                      esquema.cenir,
                    ),

                    itemDetalle(
                      Icons.calendar_month,
                      'TEMPORALIDAD',
                      esquema.temporalidad,
                    ),

                    itemDetalle(
                      Icons.location_on,
                      'DIRECCIÓN',
                      esquema.direccion,
                    ),

                    itemDetalle(
                      Icons.cake,
                      'FECHA NACIMIENTO',
                      esquema.fechaNacimiento,
                    ),

                    itemDetalle(
                      Icons.date_range,
                      'INICIO ESQUEMA',
                      esquema.fechaInicioEsquema,
                    ),

                    itemDetalle(
                      Icons.email,
                      'CORREO',
                      esquema.correo,
                    ),

                    itemDetalle(
                      Icons.workspace_premium,
                      'GRADO',
                      esquema.grado,
                    ),

                    itemDetalle(
                      Icons.person,
                      'JEFE ESQUEMA',
                      esquema.responsable,
                    ),

                    // =====================================
                    // TELEFONO RESPONSABLE
                    // =====================================

                    cardTelefono(
                      titulo: 'CELULAR RESPONSABLE',
                      telefono: esquema.celularResponsable,
                      icono: Icons.phone_android,
                      onCall: () {
                        llamarTelefono(
                          esquema.celularResponsable,
                        );
                      },
                      onWhatsapp: () {
                        abrirWhatsApp(
                          esquema.celularResponsable,
                        );
                      },
                    ),

                    const SizedBox(
                      height: 30,
                    ),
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
