import 'package:flutter/material.dart';

import '../models/seguridad_instalacion_model.dart';
import '../services/seguridad_instalacion_service.dart';
import '../widgets/seguridad_instalacion_card.dart';

class SeguridadInstalacionesScreen extends StatefulWidget {
  const SeguridadInstalacionesScreen({super.key});

  @override
  State<SeguridadInstalacionesScreen> createState() =>
      _SeguridadInstalacionesScreenState();
}

class _SeguridadInstalacionesScreenState
    extends State<SeguridadInstalacionesScreen> {
  List<SeguridadInstalacionModel> instalaciones = [];

  List<SeguridadInstalacionModel> filtrados = [];

  bool cargando = true;

  final TextEditingController buscadorController = TextEditingController();

  final Map<String, bool> expandedMap = {};

  @override
  void initState() {
    super.initState();

    cargarInstalaciones();

    buscadorController.addListener(
      filtrarInstalaciones,
    );
  }

  Future<void> cargarInstalaciones() async {
    try {
      final data = await SeguridadInstalacionService.obtenerInstalaciones();

      setState(() {
        instalaciones = data;

        filtrados = data;

        cargando = false;
      });
    } catch (e) {
      setState(() {
        cargando = false;
      });
    }
  }

  void filtrarInstalaciones() {
    final texto = buscadorController.text.toLowerCase();

    setState(() {
      filtrados = instalaciones.where((e) {
        return e.nombre.toLowerCase().contains(texto) ||
            e.grado.toLowerCase().contains(texto) ||
            e.dependencia.toLowerCase().contains(texto);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, List<SeguridadInstalacionModel>> agrupados = {};

    for (var item in filtrados) {
      final dependencia = item.dependenciaInterna;

      if (!agrupados.containsKey(dependencia)) {
        agrupados[dependencia] = [];
      }

      agrupados[dependencia]!.add(item);
    }

    return Scaffold(
      backgroundColor: const Color(0xFF020B1C),
      body: cargando
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : SafeArea(
              child: Column(
                children: [
                  // =====================================
                  // HEADER
                  // =====================================

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.only(
                      top: 20,
                      left: 24,
                      right: 24,
                      bottom: 20,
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
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'SEGURIDAD',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 32,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  const Text(
                                    'INSTALACIONES',
                                    style: TextStyle(
                                      color: Color(0xFF60A5FA),
                                      fontSize: 18,
                                      letterSpacing: 2,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // ICONO

                            Container(
                              width: 76,
                              height: 76,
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
                                    color: Colors.blue.withOpacity(0.3),
                                    blurRadius: 25,
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.apartment,
                                color: Colors.white,
                                size: 38,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 28),

                        // BUSCADOR

                        Container(
                          height: 58,
                          decoration: BoxDecoration(
                            color: const Color(
                              0xFF13233D,
                            ),
                            borderRadius: BorderRadius.circular(
                              20,
                            ),
                            border: Border.all(
                              color: Colors.white10,
                            ),
                          ),
                          child: TextField(
                            controller: buscadorController,
                            style: const TextStyle(
                              color: Colors.white,
                            ),
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              prefixIcon: Icon(
                                Icons.search,
                                color: Colors.white54,
                              ),
                              hintText: 'Buscar funcionario...',
                              hintStyle: TextStyle(
                                color: Colors.white54,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // =====================================
                  // LISTADO
                  // =====================================

                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.all(16),
                      children: agrupados.entries.map(
                        (entry) {
                          final expanded = expandedMap[entry.key] ?? false;

                          return AnimatedContainer(
                            duration: const Duration(
                              milliseconds: 300,
                            ),
                            margin: const EdgeInsets.only(
                              bottom: 18,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                30,
                              ),
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFF071A2F),
                                  Color(0xFF03101F),
                                ],
                              ),
                              border: Border.all(
                                color: Colors.blue.withOpacity(0.15),
                              ),
                            ),
                            child: Column(
                              children: [
                                // =====================================
                                // HEADER DEPENDENCIA
                                // =====================================

                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      expandedMap[entry.key] = !expanded;
                                    });
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.all(
                                      24,
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 70,
                                          height: 70,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              22,
                                            ),
                                            gradient: const LinearGradient(
                                              colors: [
                                                Color(
                                                  0xFF1D4ED8,
                                                ),
                                                Color(
                                                  0xFF0F172A,
                                                ),
                                              ],
                                            ),
                                          ),
                                          child: const Icon(
                                            Icons.security,
                                            color: Colors.white,
                                            size: 34,
                                          ),
                                        ),
                                        const SizedBox(
                                          width: 20,
                                        ),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                entry.key,
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 22,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              const SizedBox(height: 6),
                                              Text(
                                                '${entry.value.length} FUNCIONARIOS',
                                                style: const TextStyle(
                                                  color: Color(
                                                    0xFF60A5FA,
                                                  ),
                                                  letterSpacing: 2,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        AnimatedRotation(
                                          turns: expanded ? 0.5 : 0,
                                          duration: const Duration(
                                            milliseconds: 300,
                                          ),
                                          child: const Icon(
                                            Icons.keyboard_arrow_down,
                                            color: Colors.white,
                                            size: 34,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),

                                // =====================================
                                // CONTENIDO
                                // =====================================

                                AnimatedCrossFade(
                                  firstChild: const SizedBox(),
                                  secondChild: Padding(
                                    padding: const EdgeInsets.only(
                                      left: 16,
                                      right: 16,
                                      bottom: 20,
                                    ),
                                    child: Column(
                                      children: entry.value.map(
                                        (e) {
                                          return SeguridadInstalacionCard(
                                            funcionario: e,
                                          );
                                        },
                                      ).toList(),
                                    ),
                                  ),
                                  crossFadeState: expanded
                                      ? CrossFadeState.showSecond
                                      : CrossFadeState.showFirst,
                                  duration: const Duration(
                                    milliseconds: 300,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ).toList(),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
