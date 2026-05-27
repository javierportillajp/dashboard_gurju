import 'package:flutter/material.dart';

import '../models/esquema_model.dart';
import '../services/esquema_service.dart';
import '../widgets/esquema_card.dart';

class EsquemasScreen extends StatefulWidget {
  const EsquemasScreen({super.key});

  @override
  State<EsquemasScreen> createState() => _EsquemasScreenState();
}

class _EsquemasScreenState extends State<EsquemasScreen> {
  List<EsquemaModel> esquemas = [];

  List<EsquemaModel> filtrados = [];

  bool cargando = true;

  final TextEditingController buscadorController = TextEditingController();

  // =========================================
  // CONTROL DESPLIEGUE
  // =========================================

  final Map<String, bool> expandedMap = {};

  @override
  void initState() {
    super.initState();

    cargarEsquemas();

    buscadorController.addListener(
      filtrarEsquemas,
    );
  }

  @override
  void dispose() {
    buscadorController.dispose();
    super.dispose();
  }

  Future<void> cargarEsquemas() async {
    try {
      final data = await EsquemaService.obtenerEsquemas();

      setState(() {
        esquemas = data;

        filtrados = data;

        cargando = false;
      });
    } catch (e) {
      setState(() {
        cargando = false;
      });
    }
  }

  void filtrarEsquemas() {
    final texto = buscadorController.text.toLowerCase();

    setState(() {
      filtrados = esquemas.where((e) {
        return e.nombreCompleto.toLowerCase().contains(texto);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, List<EsquemaModel>> agrupados = {};

    for (var esquema in filtrados) {
      final dependencia = esquema.dependenciaInterna;

      if (!agrupados.containsKey(
        dependencia,
      )) {
        agrupados[dependencia] = [];
      }

      agrupados[dependencia]!.add(esquema);
    }

    return Scaffold(
      backgroundColor: const Color(
        0xFF020B1C,
      ),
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
                        // =====================================
                        // HEADER SUPERIOR
                        // =====================================

                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // =====================================
                            // TEXTOS
                            // =====================================

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const FittedBox(
                                    fit: BoxFit.scaleDown,
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      'Esquemas de Protección',
                                      maxLines: 1,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 26,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 4,
                                  ),
                                  const Text(
                                    'NIVEL DE RIESGO COMPROBADO •',
                                    style: TextStyle(
                                      color: Color(
                                        0xFF3B82F6,
                                      ),
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(
                              width: 12,
                            ),

                            // =====================================
                            // ICONO
                            // =====================================

                            Container(
                              width: 74,
                              height: 74,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(
                                      0xFF0F172A,
                                    ),
                                    Color(
                                      0xFF2563EB,
                                    ),
                                  ],
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.blue.withOpacity(
                                      0.35,
                                    ),
                                    blurRadius: 22,
                                    spreadRadius: 2,
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.shield,
                                color: Colors.white,
                                size: 34,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(
                          height: 28,
                        ),

                        // =====================================
                        // BUSCADOR
                        // =====================================

                        Container(
                          height: 60,
                          decoration: BoxDecoration(
                            color: const Color(
                              0xFF13233D,
                            ),
                            borderRadius: BorderRadius.circular(
                              22,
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
                              hintText: 'Buscar protegido...',
                              hintStyle: TextStyle(
                                color: Colors.white54,
                              ),
                              contentPadding: EdgeInsets.symmetric(
                                vertical: 18,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // =====================================
                  // LISTA
                  // =====================================

                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.all(
                        16,
                      ),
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
                                32,
                              ),
                              gradient: const LinearGradient(
                                colors: [
                                  Color(
                                    0xFF071A2F,
                                  ),
                                  Color(
                                    0xFF03101F,
                                  ),
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              border: Border.all(
                                color: Colors.blue.withOpacity(
                                  0.18,
                                ),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(
                                    0.35,
                                  ),
                                  blurRadius: 20,
                                  offset: const Offset(
                                    0,
                                    10,
                                  ),
                                ),
                              ],
                            ),
                            child: Column(
                              children: [
                                // =====================================
                                // CABECERA
                                // =====================================

                                GestureDetector(
                                  onTap: () {
                                    setState(
                                      () {
                                        expandedMap[entry.key] = !expanded;
                                      },
                                    );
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
                                            Icons.shield,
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
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 24,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              const SizedBox(
                                                height: 6,
                                              ),
                                              Text(
                                                '${entry.value.length} ESQUEMAS ACTIVOS',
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
                                // DESPLEGABLE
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
                                          return EsquemaCard(
                                            esquema: e,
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
