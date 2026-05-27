import 'dart:async';

import 'package:flutter/material.dart';

import 'detalle_funcionario_screen.dart';

import '../models/funcionario_model.dart';
import '../services/funcionario_service.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late Future<List<FuncionarioModel>> futureFuncionarios;

  String? filtroGrado;

  final TextEditingController buscarController = TextEditingController();

  String textoBusqueda = '';

  Timer? refreshTimer;
  void recargarFuncionarios() {
    setState(() {
      futureFuncionarios = FuncionarioService.obtenerFuncionarios();
    });
  }
  // =====================================
  // REFRESH FUNCIONARIOS
  // =====================================

  void cargarFuncionarios() {
    setState(() {
      futureFuncionarios = FuncionarioService.obtenerFuncionarios();
    });
  }

  @override
  void initState() {
    super.initState();

    // CARGA INICIAL
    cargarFuncionarios();

    // REFRESH CADA 5 MINUTOS
    refreshTimer = Timer.periodic(const Duration(minutes: 5), (timer) {
      cargarFuncionarios();

      print('REFRESH AUTOMÁTICO EJECUTADO');
    });
  }

  @override
  void dispose() {
    refreshTimer?.cancel();

    buscarController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF081120),

      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(95),

        child: AppBar(
          centerTitle: true,

          elevation: 0,

          backgroundColor: const Color(0xFF0F172A),

          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF0F172A), Color(0xFF111827)],

                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          title: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Container(
                padding: const EdgeInsets.all(8),

                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.05),

                  shape: BoxShape.circle,
                ),

                child: const Icon(
                  Icons.shield_outlined,

                  color: Color(0xFF60A5FA),

                  size: 22,
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                'PERSONAL',

                style: TextStyle(
                  fontSize: 13,

                  letterSpacing: 4,

                  fontWeight: FontWeight.w300,
                ),
              ),
            ],
          ),
        ),
      ),

      body: SafeArea(
        child: FutureBuilder<List<FuncionarioModel>>(
          future: futureFuncionarios,

          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(child: Text(snapshot.error.toString()));
            }

            final todosFuncionarios = snapshot.data!;

            final funcionarios = todosFuncionarios.where((f) {
              final coincideGrado =
                  filtroGrado == null ||
                  filtroGrado!.isEmpty ||
                  filtroGrado == 'GR' ||
                  f.grado == filtroGrado;

              final coincideBusqueda =
                  textoBusqueda.isEmpty ||
                  f.nombre.toLowerCase().contains(textoBusqueda.toLowerCase());

              return coincideGrado && coincideBusqueda;
            }).toList();

            final Map<String, List<FuncionarioModel>> agrupados = {};

            for (var funcionario in funcionarios) {
              final dependencia = funcionario.dependenciaInterna;

              if (!agrupados.containsKey(dependencia)) {
                agrupados[dependencia] = [];
              }

              agrupados[dependencia]!.add(funcionario);
            }

            return RefreshIndicator(
              onRefresh: () async {
                cargarFuncionarios();
              },

              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 30),

                children: [
                  // =====================================
                  // FILTROS
                  // =====================================
                  Container(
                    margin: const EdgeInsets.only(bottom: 24),

                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              height: 52,

                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                              ),

                              decoration: BoxDecoration(
                                color: const Color(0xFF172033),

                                borderRadius: BorderRadius.circular(16),

                                border: Border.all(
                                  color: Colors.white.withOpacity(0.05),
                                ),
                              ),

                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  value: filtroGrado,

                                  dropdownColor: const Color(0xFF172033),

                                  iconEnabledColor: Colors.white70,

                                  hint: const Text(
                                    'GR',

                                    style: TextStyle(
                                      color: Colors.white,

                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  items:
                                      [
                                        'GR',
                                        'CR',
                                        'TC',
                                        'MY',
                                        'CT',
                                        'TE',
                                        'ST',
                                        'CM',
                                        'SC',
                                        'IJ',
                                        'IT',
                                        'SI',
                                        'PT',
                                        'PP',
                                      ].map((grado) {
                                        return DropdownMenuItem(
                                          value: grado,

                                          child: Text(
                                            grado,

                                            style: const TextStyle(
                                              color: Colors.white,

                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        );
                                      }).toList(),

                                  onChanged: (value) {
                                    setState(() {
                                      filtroGrado = value;
                                    });
                                  },
                                ),
                              ),
                            ),

                            const SizedBox(width: 12),

                            Expanded(
                              child: Container(
                                height: 52,

                                alignment: Alignment.centerLeft,

                                padding: const EdgeInsets.symmetric(
                                  horizontal: 18,
                                ),

                                decoration: BoxDecoration(
                                  color: const Color(0xFF172033),

                                  borderRadius: BorderRadius.circular(16),

                                  border: Border.all(
                                    color: Colors.white.withOpacity(0.05),
                                  ),
                                ),

                                child: Text(
                                  filtroGrado == 'CR'
                                      ? 'Coronel'
                                      : filtroGrado == 'TC'
                                      ? 'Teniente Coronel'
                                      : filtroGrado == 'MY'
                                      ? 'Mayor'
                                      : filtroGrado == 'CT'
                                      ? 'Capitán'
                                      : filtroGrado == 'TE'
                                      ? 'Teniente'
                                      : filtroGrado == 'ST'
                                      ? 'Subteniente'
                                      : filtroGrado == 'CM'
                                      ? 'Comisario'
                                      : filtroGrado == 'SC'
                                      ? 'Subcomisario'
                                      : filtroGrado == 'IJ'
                                      ? 'Intendente Jefe'
                                      : filtroGrado == 'IT'
                                      ? 'Intendente'
                                      : filtroGrado == 'SI'
                                      ? 'Subintendente'
                                      : filtroGrado == 'PT'
                                      ? 'Patrullero'
                                      : filtroGrado == 'PP'
                                      ? 'Patrullero de Policía'
                                      : 'Integrantes GURJU',

                                  style: const TextStyle(
                                    color: Colors.white70,

                                    fontSize: 14,

                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                height: 52,

                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                ),

                                decoration: BoxDecoration(
                                  color: const Color(0xFF172033),

                                  borderRadius: BorderRadius.circular(16),

                                  border: Border.all(
                                    color: Colors.white.withOpacity(0.05),
                                  ),
                                ),

                                child: TextField(
                                  controller: buscarController,

                                  style: const TextStyle(color: Colors.white),

                                  decoration: const InputDecoration(
                                    border: InputBorder.none,

                                    hintText: 'Buscar funcionario...',

                                    hintStyle: TextStyle(color: Colors.white54),

                                    icon: Icon(
                                      Icons.search,
                                      color: Colors.white54,
                                    ),
                                  ),

                                  onChanged: (value) {
                                    setState(() {
                                      textoBusqueda = value;
                                    });
                                  },
                                ),
                              ),
                            ),

                            const SizedBox(width: 12),

                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  filtroGrado = null;

                                  textoBusqueda = '';

                                  buscarController.clear();
                                });
                              },

                              child: Container(
                                width: 52,
                                height: 52,

                                decoration: BoxDecoration(
                                  color: Colors.red.withOpacity(0.15),

                                  borderRadius: BorderRadius.circular(16),
                                ),

                                child: const Icon(
                                  Icons.close_rounded,

                                  color: Colors.redAccent,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // =====================================
                  // LISTADO
                  // =====================================
                  ...agrupados.entries.map((entry) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 12, bottom: 10),

                          child: Text(
                            entry.key,

                            style: const TextStyle(
                              fontSize: 22,

                              fontWeight: FontWeight.bold,

                              color: Color(0xFF60A5FA),
                            ),
                          ),
                        ),

                        ...entry.value.map((funcionario) {
                          return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,

                                MaterialPageRoute(
                                  builder: (_) => DetalleFuncionarioScreen(
                                    funcionario: funcionario,
                                  ),
                                ),
                              );
                            },

                            child: Container(
                              margin: const EdgeInsets.only(bottom: 18),

                              padding: const EdgeInsets.all(18),

                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFF111827),
                                    Color(0xFF172033),
                                  ],
                                ),

                                borderRadius: BorderRadius.circular(24),

                                border: Border.all(
                                  color: Colors.white.withOpacity(0.05),
                                ),
                              ),

                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        width: 60,
                                        height: 60,

                                        decoration: BoxDecoration(
                                          color: const Color(
                                            0xFF3B82F6,
                                          ).withOpacity(0.15),

                                          shape: BoxShape.circle,
                                        ),

                                        child: const Icon(
                                          Icons.person,

                                          color: Color(0xFF60A5FA),

                                          size: 34,
                                        ),
                                      ),

                                      const SizedBox(width: 14),

                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,

                                          children: [
                                            Text(
                                              funcionario.grado,

                                              style: const TextStyle(
                                                color: Color(0xFF60A5FA),

                                                fontWeight: FontWeight.bold,

                                                fontSize: 15,
                                              ),
                                            ),

                                            const SizedBox(height: 8),

                                            Text(
                                              funcionario.nombre,

                                              style: const TextStyle(
                                                fontWeight: FontWeight.bold,

                                                fontSize: 15,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 18),

                                  Container(
                                    width: double.infinity,

                                    padding: const EdgeInsets.all(14),

                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.03),

                                      borderRadius: BorderRadius.circular(14),
                                    ),

                                    child: Text(
                                      funcionario.cargo,

                                      style: const TextStyle(
                                        fontSize: 12,

                                        color: Colors.white70,
                                      ),
                                    ),
                                  ),

                                  const SizedBox(height: 14),

                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 14,
                                      vertical: 7,
                                    ),

                                    decoration: BoxDecoration(
                                      color: funcionario.estado == 'LABORANDO'
                                          ? Colors.green.withOpacity(0.15)
                                          : Colors.orange.withOpacity(0.15),

                                      borderRadius: BorderRadius.circular(30),
                                    ),

                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,

                                      children: [
                                        Icon(
                                          Icons.circle,

                                          size: 10,

                                          color:
                                              funcionario.estado == 'LABORANDO'
                                              ? Colors.greenAccent
                                              : Colors.orangeAccent,
                                        ),

                                        const SizedBox(width: 8),

                                        Text(
                                          funcionario.estado,

                                          style: TextStyle(
                                            color:
                                                funcionario.estado ==
                                                    'LABORANDO'
                                                ? Colors.greenAccent
                                                : Colors.orangeAccent,

                                            fontWeight: FontWeight.bold,

                                            fontSize: 11,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      ],
                    );
                  }).toList(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
